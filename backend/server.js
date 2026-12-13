import jwt from "jsonwebtoken";
import express from "express"
import mysql from "mysql2"
import cors from "cors";
import bcrypt from 'bcrypt';
import dotenv from "dotenv";
dotenv.config();

const app = express();

const JWT_SECRET = process.env.JWT_SECRET;

if (!JWT_SECRET) {
    throw new Error("JWT_SECRET is required");
}

function requireAuth(req, res, next) {
    const header = req.headers.authorization;

    if (!header || !header.startsWith("Bearer ")) {
        return res.status(401).json({ error: "Unauthorized" });
    }

    try {
        req.user = jwt.verify(header.slice(7), JWT_SECRET, {
            algorithms: ["HS256"]
        });
        next();
    } catch {
        return res.status(401).json({ error: "Invalid or expired token" });
    }
}
const PORT = process.env.PORT || 3000;

app.use(cors({
    origin: (process.env.FRONTEND_URL || "http://localhost:5173").split(",").map(url => url.trim()),
    credentials: true
}));

app.use(express.json());

const db = mysql.createPool({
    host: process.env.DB_HOST,
    port: process.env.DB_PORT,
    user: process.env.DB_USER,
    password: process.env.DB_PASSWORD,
    database: process.env.DB_NAME,
    waitForConnections: true,
    connectionLimit: 5
})

db.getConnection(function(err, connection) {
    if (err) {
        return console.error('Brak połączenia z MySQL: ', err.message);
    }
    connection.release();
    console.log('Połączono z bazą danych');
})


app.get('/api/miasta', function(req, res) {
    const sql = "SELECT * FROM miasta_docelowe";
    db.query(sql, (err, results) => {
        if (err) {
            console.error(err);
            return res.status(500).send('Błąd bazy danych');
        }
        res.json(results);
    });
});

app.post('/api/register', async (req, res) => {
    const { imie, nazwisko, telefon, email, haslo } = req.body;
    if (!imie || !nazwisko || !telefon || !email || !haslo) {
        return res.status(400).json({ error: "Wszystkie pola są wymagane." });
    }

    if (haslo.length < 8) {
        return res.status(400).json({ error: "Hasło musi mieć 8 znaków." });
    }

    const strongPasswordRegex = /^(?=.*[a-z])(?=.*[A-Z])(?=.*\d).{8,}$/;
    if (!strongPasswordRegex.test(haslo)) {
        return res.status(400).json({ error: "Hasło musi miec duże i małe litery." });
    }

    const hashedPassword = await bcrypt.hash(haslo, 10);

    const sql = `
        INSERT INTO klienci (imie, nazwisko, email, telefon, data_dolaczenia, haslo)
        VALUES (?, ?, ?, ?, NOW(), ?)
    `;

    db.query(sql, [imie, nazwisko, email, telefon, hashedPassword], (err) => {
        if (err) {
            console.error("DB insert error:", err);
            return res.status(500).json({ error: "Błąd bazy danych" });
        }
        res.status(200).json({ message: "Użytkownik zarejestrował się pomyślnie" });
    });
});

app.post('/api/login', async (req, res) => {
    const { email, haslo } = req.body;

    if (!email || !haslo) {
        return res.status(400).json({ error: "Wszystkie pola są wymagane." });
    }

    try {
        const [rows] = await db.promise().query("SELECT * FROM klienci WHERE email = ?", [email]);

        if (rows.length === 0) {
            return res.status(401).json({ error: "Nieprawidłowy email lub hasło." });
        }

        const user = rows[0];
        const passwordMatch = user.haslo && await bcrypt.compare(haslo, user.haslo);

        if (!passwordMatch) {
            return res.status(401).json({ error: "Nieprawidłowy email lub hasło." });
        }

        res.json({
            message: "Zalogowano pomyślnie!",
            token: jwt.sign(
                { id: user.id_klienta },
                JWT_SECRET,
                { expiresIn: "2h" }
            ),
            user: {
                id_klienta: user.id_klienta,
                imie: user.imie,
                nazwisko: user.nazwisko,
                email: user.email
            }
        });

    } catch (err) {
        console.error("Błąd logowania:", err);
        res.status(500).json({ error: "Wewnętrzny błąd serwera." });
    }
});

app.get('/api/rezerwacje', requireAuth, async (req, res) => {
    try {
        const [rows] = await db.promise().query(`
            SELECT r.id_rezerwacji, r.liczba_osob,
                   r.suma_calkowita, r.waluta,
                   w.nazwa AS wycieczka,
                   w.data_wyjazdu, w.data_powrotu
            FROM rezerwacje r
            JOIN wycieczki w ON r.id_wycieczki = w.id_wycieczki
            WHERE r.id_klienta = ?
            ORDER BY r.data_rezerwacji DESC
        `, [req.user.id]);

        res.json(rows);
    } catch (err) {
        res.status(500).json({ error: "Database error" });
    }
});

app.get('/api/wycieczki/by-name-and-date', (req, res) => {
    const { name, date } = req.query;

    if (!name || !date) {
        return res.status(400).json({ error: "Wymagane parametry 'name' i 'date'." });
    }

    const sql = `
        SELECT w.id_wycieczki, w.nazwa, w.opis, w.data_wyjazdu, w.data_powrotu, w.cena, w.waluta,
               m.id_miasta, m.miasto, m.kraj
        FROM wycieczki w
        LEFT JOIN wycieczki_miasta wm ON w.id_wycieczki = wm.id_wycieczki
        LEFT JOIN miasta_docelowe m ON wm.id_miasta = m.id_miasta
        WHERE LOWER(w.nazwa) LIKE LOWER(?) AND w.data_wyjazdu = ?
        ORDER BY w.id_wycieczki
    `;

    const namePattern = `%${name}%`;

    db.query(sql, [namePattern, date], (err, results) => {
        if (err) {
            console.error("Błąd przy wyszukiwaniu wycieczek:", err);
            return res.status(500).json({ error: "Błąd serwera" });
        }

        if (results.length === 0) {
            return res.status(404).json({ message: "Nie znaleziono wycieczek." });
        }

        const wycieczkiMap = new Map();

        results.forEach(row => {
            if (!wycieczkiMap.has(row.id_wycieczki)) {
                wycieczkiMap.set(row.id_wycieczki, {
                    id_wycieczki: row.id_wycieczki,
                    nazwa: row.nazwa,
                    opis: row.opis,
                    data_wyjazdu: row.data_wyjazdu,
                    data_powrotu: row.data_powrotu,
                    cena: row.cena,
                    waluta: row.waluta,
                    miasta: []
                });
            }

            if (row.id_miasta) {
                wycieczkiMap.get(row.id_wycieczki).miasta.push({
                    id_miasta: row.id_miasta,
                    miasto: row.miasto,
                    kraj: row.kraj
                });
            }
        });

        res.json(Array.from(wycieczkiMap.values()));
    });
});

app.get('/api/wycieczki', (req, res) => {
    const search = req.query.query || '';
    const dateInput = req.query.date;

    if (!search.trim()) return res.json({ bestMatch: null, others: [] });

    let sql = `
        SELECT *,
               CASE
                   WHEN ? IS NOT NULL THEN ABS(DATEDIFF(data_wyjazdu, ?))
                   ELSE NULL
                   END AS date_diff
        FROM wycieczki
        WHERE LOWER(nazwa) LIKE LOWER(?) OR LOWER(opis) LIKE LOWER(?)
    `;

    if (dateInput) {
        sql += ` ORDER BY date_diff ASC, data_wyjazdu ASC`;
    } else {
        sql += ` ORDER BY data_wyjazdu ASC`;
    }

    const like = `%${search.toLowerCase()}%`;
    const params = dateInput ? [dateInput, dateInput, like, like] : [null, null, like, like];

    db.query(sql, params, (err, results) => {
        if (err) {
            console.error("Błąd wyszukiwania:", err);
            return res.status(500).json({ error: "Błąd serwera" });
        }

        const bestMatch = results[0] || null;
        const others = results.slice(1);

        res.json({ bestMatch, others });
    });
});

app.get('/api/autobusy/:id', (req, res) => {
    const sql = 'SELECT * FROM autobusy WHERE id_autobusu = ?';
    db.query(sql, [req.params.id], (err, result) => {
        if (err) return res.status(500).json({ error: 'Błąd serwera przy pobieraniu autobusu.' });
        if (result.length === 0) return res.status(404).json({ error: 'Nie znaleziono autobusu.' });
        res.json(result[0]);
    });
});

app.get('/api/przewodnicy/:id', (req, res) => {
    const sql = 'SELECT * FROM przewodnicy WHERE id_przewodnika = ?';
    db.query(sql, [req.params.id], (err, result) => {
        if (err) return res.status(500).json({ error: 'Błąd serwera przy pobieraniu przewodnika.' });
        if (result.length === 0) return res.status(404).json({ error: 'Nie znaleziono przewodnika.' });
        res.json(result[0]);
    });
});

app.get('/api/miasta-wyjazdu/:id', (req, res) => {
    const sql = 'SELECT * FROM miasta_wyjazdu WHERE id_miasta_wyjazdu = ?';
    db.query(sql, [req.params.id], (err, result) => {
        if (err) return res.status(500).json({ error: 'Błąd serwera przy pobieraniu miasta wyjazdu.' });
        if (result.length === 0) return res.status(404).json({ error: 'Nie znaleziono miasta wyjazdu.' });
        res.json(result[0]);
    });
});

app.get('/api/wycieczki/:id', (req, res) => {
    const { id } = req.params;

    const sql = 'SELECT * FROM wycieczki WHERE id_wycieczki = ?';
    db.query(sql, [id], (err, result) => {
        if (err) {
            console.error("Błąd przy pobieraniu wycieczki:", err);
            return res.status(500).json({ error: "Błąd serwera" });
        }

        if (result.length === 0) {
            return res.status(404).json({ error: "Nie znaleziono wycieczki" });
        }

        res.json(result[0]);
    });
});

app.post('/api/rezerwacjaPodrozy', requireAuth, async (req, res) => {
    const tripId = Number(req.body.id_wycieczki);
    const people = Number(req.body.liczba_osob);

    if (!Number.isSafeInteger(tripId) || tripId < 1 ||
        !Number.isInteger(people) || people < 1 || people > 10) {
        return res.status(400).json({ message: "Invalid booking data" });
    }

    try {
        const [trips] = await db.promise().query(
            "SELECT cena, waluta, liczba_miejsc FROM wycieczki WHERE id_wycieczki = ?",
            [tripId]
        );

        if (!trips.length) {
            return res.status(404).json({ message: "Trip not found" });
        }

        const trip = trips[0];

        if (people > trip.liczba_miejsc) {
            return res.status(400).json({ message: "Not enough seats" });
        }

        await db.promise().query(`
            INSERT INTO rezerwacje
            (id_klienta, id_wycieczki, liczba_osob,
             waluta, suma_calkowita, data_rezerwacji)
            VALUES (?, ?, ?, ?, ?, NOW())
        `, [
            req.user.id,
            tripId,
            people,
            trip.waluta,
            (Number(trip.cena) * people).toFixed(2)
        ]);

        res.status(201).json({ message: "Demo reservation created" });
    } catch (err) {
        res.status(500).json({ message: "Booking error" });
    }
});

app.get('/api/miastazwycieczkami', function(req, res) {
    const sql = `
        SELECT DISTINCT m.id_miasta, m.miasto, m.kraj
        FROM miasta_docelowe m
        JOIN wycieczki_miasta wm ON m.id_miasta = wm.id_miasta
        JOIN wycieczki w ON wm.id_wycieczki = w.id_wycieczki
    `;
    db.query(sql, (err, results) => {
        if (err) {
            console.error("Błąd zapytania:", err);
            return res.status(500).send('Błąd serwera');
        }
        res.json(results);
    });
});


app.get('/api/wycieczki/by-date/:date', (req, res) => {
    const date = req.params.date;

    const sql = `
        SELECT w.id_wycieczki, w.nazwa, w.opis, w.data_wyjazdu, w.data_powrotu, w.cena, w.waluta,
               m.id_miasta, m.miasto, m.kraj
        FROM wycieczki w
        LEFT JOIN wycieczki_miasta wm ON w.id_wycieczki = wm.id_wycieczki
        LEFT JOIN miasta_docelowe m ON wm.id_miasta = m.id_miasta
        WHERE w.data_wyjazdu = ?
        ORDER BY w.id_wycieczki;
    `;

    db.query(sql, [date], (err, results) => {
        if (err) {
            console.error(err);
            return res.status(500).json({ error: "Błąd serwera" });
        }

        if (results.length === 0) {
            return res.status(404).json({ message: "Nie znaleziono wycieczek na podaną datę." });
        }

        const wycieczkiMap = new Map();

        results.forEach(row => {
            if (!wycieczkiMap.has(row.id_wycieczki)) {
                wycieczkiMap.set(row.id_wycieczki, {
                    id_wycieczki: row.id_wycieczki,
                    nazwa: row.nazwa,
                    opis: row.opis,
                    data_wyjazdu: row.data_wyjazdu,
                    data_powrotu: row.data_powrotu,
                    cena: row.cena,
                    waluta: row.waluta,
                    miasta: []
                });
            }
            if (row.id_miasta) {
                wycieczkiMap.get(row.id_wycieczki).miasta.push({
                    id_miasta: row.id_miasta,
                    miasto: row.miasto,
                    kraj: row.kraj
                });
            }
        });

        res.json(Array.from(wycieczkiMap.values()));
    });
});


app.listen(PORT, "0.0.0.0", () => {
    console.log("Serwer działa na porcie", PORT);
});
