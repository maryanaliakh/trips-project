-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Хост: localhost:8889
-- Час створення: Січ 11 2026 р., 15:28
-- Версія сервера: 8.0.40
-- Версія PHP: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База даних: `wycieczki_autobusowe`
--

-- --------------------------------------------------------

--
-- Структура таблиці `administratorzy`
--

CREATE TABLE `administratorzy` (
  `id_admina` int NOT NULL,
  `login` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `haslo_hash` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `imie` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `nazwisko` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `email` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп даних таблиці `administratorzy`
--



-- --------------------------------------------------------

--
-- Структура таблиці `autobusy`
--

CREATE TABLE `autobusy` (
  `id_autobusu` int NOT NULL,
  `marka` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `model` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `liczba_miejsc` int DEFAULT NULL,
  `numer_rejestracyjny` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `rok_produkcji` int DEFAULT NULL,
  `klimatyzacja` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп даних таблиці `autobusy`
--

INSERT INTO `autobusy` (`id_autobusu`, `marka`, `model`, `liczba_miejsc`, `numer_rejestracyjny`, `rok_produkcji`, `klimatyzacja`) VALUES
(1, 'Mercedes', 'Tourismo', 50, 'KR 1234A', 2019, 1),
(2, 'Setra', 'S 515 HD', 2021, '56', 0, 1),
(3, 'MAN', 'Lions Coach', 49, 'PO 4321C', 2018, 1),
(4, 'Volvo', '9700', 53, 'GD 8765D', 2020, 1),
(5, 'Scania', 'Irizar i6', 52, 'LU 2468E', 2017, 1),
(6, 'Mercedes', 'Tourismo', 50, 'KR 1234A', 2019, 1),
(7, 'Setra', 'S 515 HD', 2021, '56', 0, 1),
(8, 'MAN', 'Lions Coach', 49, 'PO 4321C', 2018, 1),
(9, 'Volvo', '9700', 53, 'GD 8765D', 2020, 1),
(10, 'Scania', 'Irizar i6', 52, 'LU 2468E', 2017, 1),
(11, 'Mercedes', 'Tourismo', 50, 'KR 1234A', 2019, 1),
(12, 'Setra', 'S 515 HD', 2021, '56', 0, 1),
(13, 'MAN', 'Lions Coach', 49, 'PO 4321C', 2018, 1),
(14, 'Volvo', '9700', 53, 'GD 8765D', 2020, 1),
(15, 'Scania', 'Irizar i6', 52, 'LU 2468E', 2017, 1),
(16, 'Mercedes', 'Tourismo', 50, 'KR 1234A', 2019, 1),
(17, 'Setra', 'S 515 HD', 2021, '56', 0, 1),
(18, 'MAN', 'Lions Coach', 49, 'PO 4321C', 2018, 1),
(19, 'Volvo', '9700', 53, 'GD 8765D', 2020, 1),
(20, 'Scania', 'Irizar i6', 52, 'LU 2468E', 2017, 1),
(21, 'Mercedes', 'Tourismo', 50, 'KR 1234A', 2019, 1),
(22, 'Setra', 'S 515 HD', 2021, '56', 0, 1),
(23, 'MAN', 'Lions Coach', 49, 'PO 4321C', 2018, 1),
(24, 'Volvo', '9700', 53, 'GD 8765D', 2020, 1),
(25, 'Scania', 'Irizar i6', 52, 'LU 2468E', 2017, 1),
(26, 'Mercedes', 'Tourismo', 50, 'KR 1234A', 2019, 1),
(27, 'Setra', 'S 515 HD', 2021, '56', 0, 1),
(28, 'MAN', 'Lions Coach', 49, 'PO 4321C', 2018, 1),
(29, 'Volvo', '9700', 53, 'GD 8765D', 2020, 1),
(30, 'Scania', 'Irizar i6', 52, 'LU 2468E', 2017, 1),
(31, 'Mercedes', 'Tourismo', 50, 'KR 1234A', 2019, 1),
(32, 'Setra', 'S 515 HD', 2021, '56', 0, 1),
(33, 'MAN', 'Lions Coach', 49, 'PO 4321C', 2018, 1),
(34, 'Volvo', '9700', 53, 'GD 8765D', 2020, 1),
(35, 'Scania', 'Irizar i6', 52, 'LU 2468E', 2017, 1),
(36, 'Mercedes', 'Tourismo', 50, 'KR 1234A', 2019, 1),
(37, 'Setra', 'S 515 HD', 2021, '56', 0, 1),
(38, 'MAN', 'Lions Coach', 49, 'PO 4321C', 2018, 1),
(39, 'Volvo', '9700', 53, 'GD 8765D', 2020, 1),
(40, 'Scania', 'Irizar i6', 52, 'LU 2468E', 2017, 1);

-- --------------------------------------------------------

--
-- Структура таблиці `klienci`
--

CREATE TABLE `klienci` (
  `id_klienta` int NOT NULL,
  `imie` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `nazwisko` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `email` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `telefon` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `data_dolaczenia` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `haslo` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп даних таблиці `klienci`
--



-- --------------------------------------------------------

--
-- Структура таблиці `miasta_docelowe`
--

CREATE TABLE `miasta_docelowe` (
  `id_miasta` int NOT NULL,
  `miasto` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `kraj` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `opis` text COLLATE utf8mb4_general_ci,
  `atrakcje` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп даних таблиці `miasta_docelowe`
--

INSERT INTO `miasta_docelowe` (`id_miasta`, `miasto`, `kraj`, `opis`, `atrakcje`) VALUES
(1, 'Praga', 'Czechy', 'Stolica Czech z piękną starówką', 'Most Karola, Zamek Praski'),
(2, 'Wiedeń', 'Austria', 'Kulturalna stolica Europy', 'Opera Wiedeńska, Schönbrunn'),
(3, 'Paryż', 'Francja', 'Stolica miłości', 'Luwr i sesja zdjęciowa'),
(4, 'Normandia', 'Francja', 'Kraina historyczna Francji', ' Skalista wyspa pływow w zatoce Mont Saint-Michel'),
(5, 'Barselona', 'Hiszpania', 'Z widokiem na Morze Śródziemne i słynąca z Gaudiego i innych architektur secesyjnych, Barcelona jest jednym z najmodniejszych miast Europy.', 'Odpoczynek nad morzem'),
(6, 'Lizbona', 'Portugalia', 'Stolica i największe miasto Portugalii', ''),
(7, 'Sintra', 'Portugalia', 'Urocze  górskie miasteczko w Portugalii', ' Pałac Pena '),
(8, 'Cascais', 'Portugalia', 'Piękne miasteczko na wybrzeżu Portugalii', 'Jednodniowa wycieczka'),
(9, 'Luksor', 'Egipt', 'Największy na świecie muzeum na wolnym powietrzu', 'Muzeum Luksorskie, Dolina Królów'),
(10, 'Kair', 'Egipt', ' Stolica i najludniejsze miasto Egiptu', 'Stary Kair,Cytadela Kairska ,Wielkie Muzeum Egipskie'),
(11, 'Giza', 'Egipt', 'Miejsce jednych z najbardziej imponujących budowli starożytności', 'Spacer'),
(12, 'Hurghada', 'Egipt', 'Wspaniała, słoneczna pogoda przez cały rok', 'Odpoczynek nad morzem'),
(13, 'Tenryfa', 'Hiszpania', 'Największa wyspa archipelagu Wysp Kanaryjskich', 'Wakacje na wyspie'),
(14, 'Praga', 'Czechy', 'Stolica Czech z piękną starówką', 'Most Karola, Zamek Praski'),
(15, 'Wiedeń', 'Austria', 'Kulturalna stolica Europy', 'Opera Wiedeńska, Schönbrunn'),
(16, 'Paryż', 'Francja', 'Stolica miłości', 'Luwr i sesja zdjęciowa'),
(17, 'Normandia', 'Francja', 'Kraina historyczna Francji', ' Skalista wyspa pływow w zatoce Mont Saint-Michel'),
(18, 'Barselona', 'Hiszpania', 'Słoneczna stolica', 'Odpoczynek nad morzem'),
(19, 'Lizbona', 'Portugalia', 'Stolica i największe miasto Portugalii', ''),
(20, 'Sintra', 'Portugalia', 'Urocze  górskie miasteczko w Portugalii', ' Pałac Pena '),
(21, 'Cascais', 'Portugalia', 'Piękne miasteczko na wybrzeżu Portugalii', 'Jednodniowa wycieczka'),
(22, 'Luksor', 'Egipt', 'Największy na świecie muzeum na wolnym powietrzu', 'Muzeum Luksorskie, Dolina Królów'),
(23, 'Kair', 'Egipt', ' Stolica i najludniejsze miasto Egiptu', 'Stary Kair,Cytadela Kairska ,Wielkie Muzeum Egipskie'),
(24, 'Giza', 'Egipt', 'Miejsce jednych z najbardziej imponujących budowli starożytności', 'Spacer'),
(25, 'Hurghada', 'Egipt', 'Wspaniała, słoneczna pogoda przez cały rok', 'Odpoczynek nad morzem'),
(26, 'Tenryfa', 'Hiszpania', 'Największa wyspa archipelagu Wysp Kanaryjskich', 'Wakacje na wyspie'),
(27, 'Praga', 'Czechy', 'Stolica Czech z piękną starówką', 'Most Karola, Zamek Praski'),
(28, 'Wiedeń', 'Austria', 'Kulturalna stolica Europy', 'Opera Wiedeńska, Schönbrunn'),
(29, 'Paryż', 'Francja', 'Stolica miłości', 'Luwr i sesja zdjęciowa'),
(30, 'Normandia', 'Francja', 'Kraina historyczna Francji', ' Skalista wyspa pływow w zatoce Mont Saint-Michel'),
(31, 'Barselona', 'Hiszpania', 'Słoneczna stolica', 'Odpoczynek nad morzem'),
(32, 'Lizbona', 'Portugalia', 'Stolica i największe miasto Portugalii', ''),
(33, 'Sintra', 'Portugalia', 'Urocze  górskie miasteczko w Portugalii', ' Pałac Pena '),
(34, 'Cascais', 'Portugalia', 'Piękne miasteczko na wybrzeżu Portugalii', 'Jednodniowa wycieczka'),
(35, 'Luksor', 'Egipt', 'Największy na świecie muzeum na wolnym powietrzu', 'Muzeum Luksorskie, Dolina Królów'),
(36, 'Kair', 'Egipt', ' Stolica i najludniejsze miasto Egiptu', 'Stary Kair,Cytadela Kairska ,Wielkie Muzeum Egipskie'),
(37, 'Giza', 'Egipt', 'Miejsce jednych z najbardziej imponujących budowli starożytności', 'Spacer'),
(38, 'Hurghada', 'Egipt', 'Wspaniała, słoneczna pogoda przez cały rok', 'Odpoczynek nad morzem'),
(39, 'Tenryfa', 'Hiszpania', 'Największa wyspa archipelagu Wysp Kanaryjskich', 'Wakacje na wyspie'),
(40, 'Praga', 'Czechy', 'Stolica Czech z piękną starówką', 'Most Karola, Zamek Praski'),
(41, 'Wiedeń', 'Austria', 'Kulturalna stolica Europy', 'Opera Wiedeńska, Schönbrunn'),
(42, 'Paryż', 'Francja', 'Stolica miłości', 'Luwr i sesja zdjęciowa'),
(43, 'Normandia', 'Francja', 'Kraina historyczna Francji', ' Skalista wyspa pływow w zatoce Mont Saint-Michel'),
(44, 'Barselona', 'Hiszpania', 'Słoneczna stolica', 'Odpoczynek nad morzem'),
(45, 'Lizbona', 'Portugalia', 'Stolica i największe miasto Portugalii', ''),
(46, 'Sintra', 'Portugalia', 'Urocze  górskie miasteczko w Portugalii', ' Pałac Pena '),
(47, 'Cascais', 'Portugalia', 'Piękne miasteczko na wybrzeżu Portugalii', 'Jednodniowa wycieczka'),
(48, 'Luksor', 'Egipt', 'Największy na świecie muzeum na wolnym powietrzu', 'Muzeum Luksorskie, Dolina Królów'),
(49, 'Kair', 'Egipt', ' Stolica i najludniejsze miasto Egiptu', 'Stary Kair,Cytadela Kairska ,Wielkie Muzeum Egipskie'),
(50, 'Giza', 'Egipt', 'Miejsce jednych z najbardziej imponujących budowli starożytności', 'Spacer'),
(51, 'Hurghada', 'Egipt', 'Wspaniała, słoneczna pogoda przez cały rok', 'Odpoczynek nad morzem'),
(52, 'Tenryfa', 'Hiszpania', 'Największa wyspa archipelagu Wysp Kanaryjskich', 'Wakacje na wyspie'),
(53, 'Praga', 'Czechy', 'Stolica Czech z piękną starówką', 'Most Karola, Zamek Praski'),
(54, 'Wiedeń', 'Austria', 'Kulturalna stolica Europy', 'Opera Wiedeńska, Schönbrunn'),
(55, 'Paryż', 'Francja', 'Stolica miłości', 'Luwr i sesja zdjęciowa'),
(56, 'Normandia', 'Francja', 'Kraina historyczna Francji', ' Skalista wyspa pływow w zatoce Mont Saint-Michel'),
(57, 'Barselona', 'Hiszpania', 'Słoneczna stolica', 'Odpoczynek nad morzem'),
(58, 'Lizbona', 'Portugalia', 'Stolica i największe miasto Portugalii', ''),
(59, 'Sintra', 'Portugalia', 'Urocze  górskie miasteczko w Portugalii', ' Pałac Pena '),
(60, 'Cascais', 'Portugalia', 'Piękne miasteczko na wybrzeżu Portugalii', 'Jednodniowa wycieczka'),
(61, 'Luksor', 'Egipt', 'Największy na świecie muzeum na wolnym powietrzu', 'Muzeum Luksorskie, Dolina Królów'),
(62, 'Kair', 'Egipt', ' Stolica i najludniejsze miasto Egiptu', 'Stary Kair,Cytadela Kairska ,Wielkie Muzeum Egipskie'),
(63, 'Giza', 'Egipt', 'Miejsce jednych z najbardziej imponujących budowli starożytności', 'Spacer'),
(64, 'Hurghada', 'Egipt', 'Wspaniała, słoneczna pogoda przez cały rok', 'Odpoczynek nad morzem'),
(65, 'Tenryfa', 'Hiszpania', 'Największa wyspa archipelagu Wysp Kanaryjskich', 'Wakacje na wyspie'),
(66, 'Praga', 'Czechy', 'Stolica Czech z piękną starówką', 'Most Karola, Zamek Praski'),
(67, 'Wiedeń', 'Austria', 'Kulturalna stolica Europy', 'Opera Wiedeńska, Schönbrunn'),
(68, 'Paryż', 'Francja', 'Stolica miłości', 'Luwr i sesja zdjęciowa'),
(69, 'Normandia', 'Francja', 'Kraina historyczna Francji', ' Skalista wyspa pływow w zatoce Mont Saint-Michel'),
(70, 'Barselona', 'Hiszpania', 'Słoneczna stolica', 'Odpoczynek nad morzem'),
(71, 'Lizbona', 'Portugalia', 'Stolica i największe miasto Portugalii', ''),
(72, 'Sintra', 'Portugalia', 'Urocze  górskie miasteczko w Portugalii', ' Pałac Pena '),
(73, 'Cascais', 'Portugalia', 'Piękne miasteczko na wybrzeżu Portugalii', 'Jednodniowa wycieczka'),
(74, 'Luksor', 'Egipt', 'Największy na świecie muzeum na wolnym powietrzu', 'Muzeum Luksorskie, Dolina Królów'),
(75, 'Kair', 'Egipt', ' Stolica i najludniejsze miasto Egiptu', 'Stary Kair,Cytadela Kairska ,Wielkie Muzeum Egipskie'),
(76, 'Giza', 'Egipt', 'Miejsce jednych z najbardziej imponujących budowli starożytności', 'Spacer'),
(77, 'Hurghada', 'Egipt', 'Wspaniała, słoneczna pogoda przez cały rok', 'Odpoczynek nad morzem'),
(78, 'Tenryfa', 'Hiszpania', 'Największa wyspa archipelagu Wysp Kanaryjskich', 'Wakacje na wyspie'),
(79, 'Praga', 'Czechy', 'Stolica Czech z piękną starówką', 'Most Karola, Zamek Praski'),
(80, 'Wiedeń', 'Austria', 'Kulturalna stolica Europy', 'Opera Wiedeńska, Schönbrunn'),
(81, 'Paryż', 'Francja', 'Stolica miłości', 'Luwr i sesja zdjęciowa'),
(82, 'Normandia', 'Francja', 'Kraina historyczna Francji', ' Skalista wyspa pływow w zatoce Mont Saint-Michel'),
(83, 'Barselona', 'Hiszpania', 'Słoneczna stolica', 'Odpoczynek nad morzem'),
(84, 'Lizbona', 'Portugalia', 'Stolica i największe miasto Portugalii', ''),
(85, 'Sintra', 'Portugalia', 'Urocze  górskie miasteczko w Portugalii', ' Pałac Pena '),
(86, 'Cascais', 'Portugalia', 'Piękne miasteczko na wybrzeżu Portugalii', 'Jednodniowa wycieczka'),
(87, 'Luksor', 'Egipt', 'Największy na świecie muzeum na wolnym powietrzu', 'Muzeum Luksorskie, Dolina Królów'),
(88, 'Kair', 'Egipt', ' Stolica i najludniejsze miasto Egiptu', 'Stary Kair,Cytadela Kairska ,Wielkie Muzeum Egipskie'),
(89, 'Giza', 'Egipt', 'Miejsce jednych z najbardziej imponujących budowli starożytności', 'Spacer'),
(90, 'Hurghada', 'Egipt', 'Wspaniała, słoneczna pogoda przez cały rok', 'Odpoczynek nad morzem'),
(91, 'Tenryfa', 'Hiszpania', 'Największa wyspa archipelagu Wysp Kanaryjskich', 'Wakacje na wyspie'),
(92, 'Praga', 'Czechy', 'Stolica Czech z piękną starówką', 'Most Karola, Zamek Praski'),
(93, 'Wiedeń', 'Austria', 'Kulturalna stolica Europy', 'Opera Wiedeńska, Schönbrunn'),
(94, 'Paryż', 'Francja', 'Stolica miłości', 'Luwr i sesja zdjęciowa'),
(95, 'Normandia', 'Francja', 'Kraina historyczna Francji', ' Skalista wyspa pływow w zatoce Mont Saint-Michel'),
(96, 'Barselona', 'Hiszpania', 'Słoneczna stolica', 'Odpoczynek nad morzem'),
(97, 'Lizbona', 'Portugalia', 'Stolica i największe miasto Portugalii', ''),
(98, 'Sintra', 'Portugalia', 'Urocze  górskie miasteczko w Portugalii', ' Pałac Pena '),
(99, 'Cascais', 'Portugalia', 'Piękne miasteczko na wybrzeżu Portugalii', 'Jednodniowa wycieczka'),
(100, 'Luksor', 'Egipt', 'Największy na świecie muzeum na wolnym powietrzu', 'Muzeum Luksorskie, Dolina Królów'),
(101, 'Kair', 'Egipt', ' Stolica i najludniejsze miasto Egiptu', 'Stary Kair,Cytadela Kairska ,Wielkie Muzeum Egipskie'),
(102, 'Giza', 'Egipt', 'Miejsce jednych z najbardziej imponujących budowli starożytności', 'Spacer'),
(103, 'Hurghada', 'Egipt', 'Wspaniała, słoneczna pogoda przez cały rok', 'Odpoczynek nad morzem'),
(104, 'Tenryfa', 'Hiszpania', 'Największa wyspa archipelagu Wysp Kanaryjskich', 'Wakacje na wyspie'),
(105, 'Praga', 'Czechy', 'Stolica Czech z piękną starówką', 'Most Karola, Zamek Praski'),
(106, 'Wiedeń', 'Austria', 'Kulturalna stolica Europy', 'Opera Wiedeńska, Schönbrunn'),
(107, 'Paryż', 'Francja', 'Stolica miłości', 'Luwr i sesja zdjęciowa'),
(108, 'Normandia', 'Francja', 'Kraina historyczna Francji', ' Skalista wyspa pływow w zatoce Mont Saint-Michel'),
(109, 'Barselona', 'Hiszpania', 'Słoneczna stolica', 'Odpoczynek nad morzem'),
(111, 'Sintra', 'Portugalia', 'Urocze  górskie miasteczko w Portugalii', ' Pałac Pena '),
(112, 'Cascais', 'Portugalia', 'Piękne miasteczko na wybrzeżu Portugalii', 'Jednodniowa wycieczka'),
(113, 'Luksor', 'Egipt', 'Największy na świecie muzeum na wolnym powietrzu', 'Muzeum Luksorskie, Dolina Królów'),
(114, 'Kair', 'Egipt', ' Stolica i najludniejsze miasto Egiptu', 'Stary Kair,Cytadela Kairska ,Wielkie Muzeum Egipskie'),
(115, 'Giza', 'Egipt', 'Miejsce jednych z najbardziej imponujących budowli starożytności', 'Spacer'),
(116, 'Hurghada', 'Egipt', 'Wspaniała, słoneczna pogoda przez cały rok', 'Odpoczynek nad morzem'),
(117, 'Tenryfa', 'Hiszpania', 'Największa wyspa archipelagu Wysp Kanaryjskich', 'Wakacje na wyspie'),
(118, 'Inverness', 'Hichlands', 'Tygiel dziedzictwa i kultury, najbardziej wysunięte na północ miasto Wielkiej Brytanii.', 'Muzeum i Galeria Sztuki'),
(119, 'Cambridge', 'Anglia Wschodnia', 'Miasto Cambridge jest kolebką historii, architektury i innowacji.', 'Muzeum i galeria Sztuki, poznaj Rynek, wstrząśnij na kursie mistrzowskim ginu');

-- --------------------------------------------------------

--
-- Структура таблиці `miasta_wyjazdu`
--

CREATE TABLE `miasta_wyjazdu` (
  `id_miasta_wyjazdu` int NOT NULL,
  `miasto` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `wojewodztwo` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `adres_zbiorki` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп даних таблиці `miasta_wyjazdu`
--

INSERT INTO `miasta_wyjazdu` (`id_miasta_wyjazdu`, `miasto`, `wojewodztwo`, `adres_zbiorki`) VALUES
(1, 'Warszawa', 'mazowieckie', 'Dworzec Zachodni, Aleje Jerozolimskie 144'),
(2, 'Kraków', 'małopolskie', 'Parking pod Tauron Areną'),
(3, 'Poznań', 'wielkopoloskie', 'Dworzec autobusowy w Poznaniu, ul. Stanisława Matyi 2'),
(4, 'Gdańsk', 'pomorskie', 'Dworzec Autobusowy w Gdańsku ul. 3 Maja'),
(5, 'Wrocław', 'dolnośląskie', 'Dworzec Wrocław, ulica Sucha '),
(6, 'Warszawa', 'mazowieckie', 'Dworzec Zachodni, Aleje Jerozolimskie 144'),
(7, 'Kraków', 'małopolskie', 'Parking pod Tauron Areną'),
(8, 'Poznań', 'wielkopoloskie', 'Dworzec autobusowy w Poznaniu, ul. Stanisława Matyi 2'),
(9, 'Gdańsk', 'pomorskie', 'Dworzec Autobusowy w Gdańsku ul. 3 Maja'),
(10, 'Wrocław', 'dolnośląskie', 'Dworzec Wrocław, ulica Sucha '),
(11, 'Warszawa', 'mazowieckie', 'Dworzec Zachodni, Aleje Jerozolimskie 144'),
(12, 'Kraków', 'małopolskie', 'Parking pod Tauron Areną'),
(13, 'Poznań', 'wielkopoloskie', 'Dworzec autobusowy w Poznaniu, ul. Stanisława Matyi 2'),
(14, 'Gdańsk', 'pomorskie', 'Dworzec Autobusowy w Gdańsku ul. 3 Maja'),
(15, 'Wrocław', 'dolnośląskie', 'Dworzec Wrocław, ulica Sucha '),
(16, 'Warszawa', 'mazowieckie', 'Dworzec Zachodni, Aleje Jerozolimskie 144'),
(17, 'Kraków', 'małopolskie', 'Parking pod Tauron Areną'),
(18, 'Poznań', 'wielkopoloskie', 'Dworzec autobusowy w Poznaniu, ul. Stanisława Matyi 2'),
(19, 'Gdańsk', 'pomorskie', 'Dworzec Autobusowy w Gdańsku ul. 3 Maja'),
(20, 'Wrocław', 'dolnośląskie', 'Dworzec Wrocław, ulica Sucha '),
(21, 'Warszawa', 'mazowieckie', 'Dworzec Zachodni, Aleje Jerozolimskie 144'),
(22, 'Kraków', 'małopolskie', 'Parking pod Tauron Areną'),
(23, 'Poznań', 'wielkopoloskie', 'Dworzec autobusowy w Poznaniu, ul. Stanisława Matyi 2'),
(24, 'Gdańsk', 'pomorskie', 'Dworzec Autobusowy w Gdańsku ul. 3 Maja'),
(25, 'Wrocław', 'dolnośląskie', 'Dworzec Wrocław, ulica Sucha '),
(26, 'Warszawa', 'mazowieckie', 'Dworzec Zachodni, Aleje Jerozolimskie 144'),
(27, 'Kraków', 'małopolskie', 'Parking pod Tauron Areną'),
(28, 'Poznań', 'wielkopoloskie', 'Dworzec autobusowy w Poznaniu, ul. Stanisława Matyi 2'),
(29, 'Gdańsk', 'pomorskie', 'Dworzec Autobusowy w Gdańsku ul. 3 Maja'),
(30, 'Wrocław', 'dolnośląskie', 'Dworzec Wrocław, ulica Sucha '),
(31, 'Warszawa', 'mazowieckie', 'Dworzec Zachodni, Aleje Jerozolimskie 144'),
(32, 'Kraków', 'małopolskie', 'Parking pod Tauron Areną'),
(33, 'Poznań', 'wielkopoloskie', 'Dworzec autobusowy w Poznaniu, ul. Stanisława Matyi 2'),
(34, 'Gdańsk', 'pomorskie', 'Dworzec Autobusowy w Gdańsku ul. 3 Maja'),
(35, 'Wrocław', 'dolnośląskie', 'Dworzec Wrocław, ulica Sucha '),
(36, 'Warszawa', 'mazowieckie', 'Dworzec Zachodni, Aleje Jerozolimskie 144'),
(37, 'Kraków', 'małopolskie', 'Parking pod Tauron Areną'),
(38, 'Poznań', 'wielkopoloskie', 'Dworzec autobusowy w Poznaniu, ul. Stanisława Matyi 2'),
(39, 'Gdańsk', 'pomorskie', 'Dworzec Autobusowy w Gdańsku ul. 3 Maja'),
(40, 'Wrocław', 'dolnośląskie', 'Dworzec Wrocław, ulica Sucha ');

-- --------------------------------------------------------

--
-- Структура таблиці `przewodnicy`
--

CREATE TABLE `przewodnicy` (
  `id_przewodnika` int NOT NULL,
  `imie` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `nazwisko` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `jezyki` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `telefon` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `email` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `doswiadczenie_lat` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп даних таблиці `przewodnicy`
--



-- --------------------------------------------------------

--
-- Структура таблиці `rezerwacje`
--

CREATE TABLE `rezerwacje` (
  `id_rezerwacji` int NOT NULL,
  `id_klienta` int DEFAULT NULL,
  `id_wycieczki` int DEFAULT NULL,
  `kraj` text COLLATE utf8mb4_general_ci,
  `kod` text COLLATE utf8mb4_general_ci,
  `miasto` text COLLATE utf8mb4_general_ci,
  `adres` text COLLATE utf8mb4_general_ci,
  `liczba_osob` int DEFAULT '1',
  `data_rezerwacji` datetime DEFAULT CURRENT_TIMESTAMP,
  `waluta` varchar(10) COLLATE utf8mb4_general_ci DEFAULT 'EUR',
  `suma_calkowita` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп даних таблиці `rezerwacje`
--



-- --------------------------------------------------------

--
-- Структура таблиці `wycieczki`
--

CREATE TABLE `wycieczki` (
  `id_wycieczki` int NOT NULL,
  `nazwa` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `opis` text COLLATE utf8mb4_general_ci,
  `data_wyjazdu` date DEFAULT NULL,
  `data_powrotu` date DEFAULT NULL,
  `liczba_dni` int DEFAULT NULL,
  `liczba_miejsc` int DEFAULT '50',
  `cena` decimal(10,2) DEFAULT NULL,
  `waluta` varchar(10) COLLATE utf8mb4_general_ci DEFAULT 'PLN',
  `id_miasta_wyjazdu` int DEFAULT NULL,
  `dystans_km` int DEFAULT NULL,
  `id_autobusu` int DEFAULT NULL,
  `id_przewodnika` int DEFAULT NULL,
  `photo` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп даних таблиці `wycieczki`
--

INSERT INTO `wycieczki` (`id_wycieczki`, `nazwa`, `opis`, `data_wyjazdu`, `data_powrotu`, `liczba_dni`, `liczba_miejsc`, `cena`, `waluta`, `id_miasta_wyjazdu`, `dystans_km`, `id_autobusu`, `id_przewodnika`, `photo`) VALUES
(1, 'Weekendowa Praga + Wiedeń', 'Intensywna i kulturalna wycieczka do dwóch europejskich stolic.', '2027-07-04', '2027-07-07', 4, 50, 860.00, 'EUR', 1, 1400, 3, 2, NULL),
(2, '4 dni w Paryżu', 'Wycieczka po stolice miłości i sesja zdjęciowa', '2027-10-15', '2027-10-18', 5, 50, 1150.00, 'EUR', 3, 1287, 1, 1, NULL),
(3, 'Weekend w Paryż + Normandia', 'Wycieczka po Paryżu i Normandii', '2027-09-13', '2027-09-17', 5, 50, 1300.00, 'EUR', 5, 1600, 5, 4, NULL),
(4, 'Barselona Sea Vibe ', 'Odpoczynek nad morzem w Barselonie', '2027-09-08', '2027-09-13', 6, 50, 1370.00, 'EUR', 2, 2248, 2, 1, NULL),
(5, 'Weekendowa Portugalia', 'Wycieczka po miastach Portugalii', '2027-10-14', '2027-10-18', 5, 50, 950.00, 'EUR', 1, 3186, 4, 3, NULL),
(6, 'Tydzień w Egipcie', 'Ogpoczynek w Egipcie ', '2027-11-10', '2027-11-16', 7, 50, 1400.00, 'EUR', 2, 2744, 3, 3, NULL),
(7, 'Teneryfa BIG TRIP', 'Weekend na wyspie w Hiszpanii', '2027-12-21', '2027-12-26', 6, 50, 1500.00, 'EUR', 1, 4802, 5, 2, NULL),
(8, 'Weekendowa Praga + Wiedeń', 'Intensywna i kulturalna wycieczka do dwóch europejskich stolic.', '2027-08-04', '2027-08-07', 4, 50, 860.00, 'EUR', 1, 1400, 3, 2, NULL),
(9, '4 dni w Paryżu', 'Wycieczka po stolice miłości i sesja zdjęciowa', '2027-08-12', '2027-08-16', 5, 50, 1150.00, 'EUR', 3, 1287, 1, 1, NULL),
(10, 'Weekend w Paryż + Normandia', 'Wycieczka po Paryżu i Normandii', '2027-10-13', '2027-10-17', 5, 50, 1300.00, 'EUR', 5, 1600, 5, 4, NULL),
(11, 'Barselona Sea Vibe ', 'Odpoczynek nad morzem w Barselonie', '2027-08-08', '2027-08-13', 6, 50, 1370.00, 'EUR', 2, 2248, 2, 1, NULL),
(12, 'Weekendowa Portugalia', 'Wycieczka po miastach Portugalii', '2027-05-14', '2027-05-18', 5, 50, 950.00, 'EUR', 1, 3186, 4, 3, NULL),
(13, 'Tydzień w Egipcie', 'Ogpoczynek w Egipcie ', '2027-01-20', '2027-01-26', 7, 50, 1400.00, 'EUR', 2, 2744, 3, 3, NULL),
(14, 'Teneryfa BIG TRIP', 'Weekend na wyspie w Hiszpanii', '2027-07-14', '2027-07-19', 6, 50, 1500.00, 'EUR', 1, 4802, 5, 2, NULL),
(15, 'Do Invernessu na 5 dni', 'Od starożytnych legend po sztukę nowoczesną, zabytki i wakacje pełne przygód, Inverness jest znane jako „Stolica Highlands”. Tygiel dziedzictwa i kultury, najbardziej wysunięte na północ miasto Wielkiej Brytanii jest domem dla licznych muzeów i gorzelni i stanowi doskonałą bazę wypadową do zwiedzania Highlands. Mając Loch Ness u progu, spróbuj polować na potwory w jego mętnych wodach lub poszukaj sportów ekstremalnych w otaczających górach. Epicka trasa turystyczna North Coast 500 również zaczyna się i kończy tutaj, dzięki czemu Inverness jest bramą do wszystkiego, co ma do zaoferowania północna Szkocja.', '2027-07-04', '2027-07-07', 4, 50, 1500.00, 'EUR', 1, 2100, 3, 2, NULL),
(16, '4 dni w Paryżu', 'Wycieczka po stolice miłości i sesja zdjęciowa', '2027-11-20', '2027-11-24', 5, 50, 1150.00, 'EUR', 3, 1287, 1, 1, NULL),
(17, 'Weekend w Paryż + Normandia', 'Wycieczka po Paryżu i Normandii', '2027-09-13', '2027-09-17', 5, 50, 1300.00, 'EUR', 5, 1600, 5, 4, NULL),
(18, 'Cambridge historia w sercu', 'Stwórz trwałe wspomnienia, zwiedzając to idylliczne miasto. Zanurz się w gwarze i zamieszaniu jego ciągle zmieniających się straganów targowych, kup smaczne międzynarodowe jedzenie uliczne i wejdź na kościół St Mary’s, aby podziwiać panoramę miasta i okolicę.', '2027-09-08', '2027-09-13', 6, 50, 1370.00, 'EUR', 2, 2248, 2, 1, NULL),
(19, 'Weekendowa Portugalia', 'Wycieczka po miastach Portugalii', '2027-06-10', '2027-06-14', 5, 50, 950.00, 'EUR', 1, 3186, 4, 3, NULL),
(20, 'Tydzień w Egipcie', 'Ogpoczynek w Egipcie ', '2027-02-13', '2027-02-19', 7, 50, 1400.00, 'EUR', 2, 2744, 3, 3, NULL),
(21, 'Teneryfa BIG TRIP', 'Weekend na wyspie w Hiszpanii', '2027-06-21', '2027-06-26', 6, 50, 1500.00, 'EUR', 1, 4802, 5, 2, NULL),
(22, 'Weekendowa Praga + Wiedeń', 'Intensywna i kulturalna wycieczka do dwóch europejskich stolic.', '2027-07-10', '2027-07-13', 4, 50, 860.00, 'EUR', 1, 1400, 3, 2, NULL),
(23, '4 dni w Paryżu', 'Wycieczka po stolice miłości i sesja zdjęciowa', '2027-09-04', '2027-09-08', 5, 50, 1150.00, 'EUR', 3, 1287, 1, 1, NULL),
(24, 'Weekend w Paryż + Normandia', 'Wycieczka po Paryżu i Normandii', '2027-04-13', '2027-04-17', 5, 50, 1300.00, 'EUR', 5, 1600, 5, 4, NULL),
(25, 'Barselona Sea Vibe ', 'Odpoczynek nad morzem w Barselonie', '2027-08-01', '2027-08-06', 6, 50, 1370.00, 'EUR', 2, 2248, 2, 1, NULL),
(26, 'Weekendowa Portugalia', 'Wycieczka po miastach Portugalii', '2027-10-14', '2027-10-18', 5, 50, 950.00, 'EUR', 1, 3186, 4, 3, NULL),
(27, 'Tydzień w Egipcie', 'Ogpoczynek w Egipcie ', '2027-11-10', '2027-11-16', 7, 50, 1400.00, 'EUR', 2, 2744, 3, 3, NULL),
(28, 'Teneryfa BIG TRIP', 'Weekend na wyspie w Hiszpanii', '2027-12-21', '2027-12-26', 6, 50, 1500.00, 'EUR', 1, 4802, 5, 2, NULL),
(29, 'Weekendowa Praga + Wiedeń', 'Intensywna i kulturalna wycieczka do dwóch europejskich stolic.', '2027-07-04', '2027-07-07', 4, 50, 860.00, 'EUR', 1, 1400, 3, 2, NULL),
(30, '4 dni w Paryżu', 'Wycieczka po stolice miłości i sesja zdjęciowa', '2027-08-20', '2027-09-24', 5, 50, 1150.00, 'EUR', 3, 1287, 1, 1, NULL),
(31, 'Weekend w Paryż + Normandia', 'Wycieczka po Paryżu i Normandii', '2027-09-13', '2027-09-17', 5, 50, 1300.00, 'EUR', 5, 1600, 5, 4, NULL),
(32, 'Barselona Sea Vibe ', 'Odpoczynek nad morzem w Barselonie', '2027-09-08', '2027-09-13', 6, 50, 1370.00, 'EUR', 2, 2248, 2, 1, NULL),
(33, 'Weekendowa Portugalia', 'Wycieczka po miastach Portugalii', '2027-10-14', '2027-10-18', 5, 50, 950.00, 'EUR', 1, 3186, 4, 3, NULL),
(34, 'Tydzień w Egipcie', 'Ogpoczynek w Egipcie ', '2027-11-10', '2027-11-16', 7, 50, 1400.00, 'EUR', 2, 2744, 3, 3, NULL),
(35, 'Teneryfa BIG TRIP', 'Weekend na wyspie w Hiszpanii', '2027-12-21', '2027-12-26', 6, 50, 1500.00, 'EUR', 1, 4802, 5, 2, NULL),
(36, 'Weekendowa Praga + Wiedeń', 'Intensywna i kulturalna wycieczka do dwóch europejskich stolic.', '2027-07-04', '2027-07-07', 4, 50, 860.00, 'EUR', 1, 1400, 3, 2, NULL),
(37, '4 dni w Paryżu', 'Wycieczka po stolice miłości i sesja zdjęciowa', '2027-06-20', '2027-06-24', 5, 50, 1150.00, 'EUR', 3, 1287, 1, 1, NULL),
(38, 'Weekend w Paryż + Normandia', 'Wycieczka po Paryżu i Normandii', '2027-09-13', '2027-09-17', 5, 50, 1300.00, 'EUR', 5, 1600, 5, 4, NULL),
(39, 'Barselona Sea Vibe ', 'Odpoczynek nad morzem w Barselonie', '2027-09-08', '2027-09-13', 6, 50, 1370.00, 'EUR', 2, 2248, 2, 1, NULL),
(40, 'Weekendowa Portugalia', 'Wycieczka po miastach Portugalii', '2027-10-14', '2027-10-18', 5, 50, 950.00, 'EUR', 1, 3186, 4, 3, NULL),
(41, 'Tydzień w Egipcie', 'Ogpoczynek w Egipcie ', '2027-11-10', '2027-11-16', 7, 50, 1400.00, 'EUR', 2, 2744, 3, 3, NULL),
(42, 'Teneryfa BIG TRIP', 'Weekend na wyspie w Hiszpanii', '2027-12-21', '2027-12-26', 6, 50, 1500.00, 'EUR', 1, 4802, 5, 2, NULL),
(43, 'Weekendowa Praga + Wiedeń', 'Intensywna i kulturalna wycieczka do dwóch europejskich stolic.', '2027-07-04', '2027-07-07', 4, 50, 860.00, 'EUR', 1, 1400, 3, 2, NULL),
(44, '4 dni w Paryżu', 'Wycieczka po stolice miłości i sesja zdjęciowa', '2027-06-07', '2027-06-11', 5, 50, 1150.00, 'EUR', 3, 1287, 1, 1, NULL),
(45, 'Weekend w Paryż + Normandia', 'Wycieczka po Paryżu i Normandii', '2027-09-13', '2027-09-17', 5, 50, 1300.00, 'EUR', 5, 1600, 5, 4, NULL),
(46, 'Barselona Sea Vibe ', 'Odpoczynek nad morzem w Barselonie', '2027-09-08', '2027-09-13', 6, 50, 1370.00, 'EUR', 2, 2248, 2, 1, NULL),
(47, 'Weekendowa Portugalia', 'Wycieczka po miastach Portugalii', '2027-10-14', '2027-10-18', 5, 50, 950.00, 'EUR', 1, 3186, 4, 3, NULL),
(48, 'Tydzień w Egipcie', 'Ogpoczynek w Egipcie ', '2027-11-10', '2027-11-16', 7, 50, 1400.00, 'EUR', 2, 2744, 3, 3, NULL),
(49, 'Teneryfa BIG TRIP', 'Weekend na wyspie w Hiszpanii', '2027-12-21', '2027-12-26', 6, 50, 1500.00, 'EUR', 1, 4802, 5, 2, NULL),
(50, 'Weekendowa Praga + Wiedeń', 'Intensywna i kulturalna wycieczka do dwóch europejskich stolic.', '2027-07-04', '2027-07-07', 4, 50, 860.00, 'EUR', 1, 1400, 3, 2, NULL),
(51, '4 dni w Paryżu', 'Wycieczka po stolice miłości i sesja zdjęciowa', '2027-09-07', '2027-09-11', 5, 50, 1150.00, 'EUR', 3, 1287, 1, 1, NULL),
(52, 'Weekend w Paryż + Normandia', 'Wycieczka po Paryżu i Normandii', '2027-09-13', '2027-09-17', 5, 50, 1300.00, 'EUR', 5, 1600, 5, 4, NULL),
(53, 'Barselona Sea Vibe ', 'Odpoczynek nad morzem w Barselonie', '2027-09-08', '2027-09-13', 6, 50, 1370.00, 'EUR', 2, 2248, 2, 1, NULL),
(54, 'Weekendowa Portugalia', 'Wycieczka po miastach Portugalii', '2027-10-14', '2027-10-18', 5, 50, 950.00, 'EUR', 1, 3186, 4, 3, NULL),
(55, 'Tydzień w Egipcie', 'Ogpoczynek w Egipcie ', '2027-11-10', '2027-11-16', 7, 50, 1400.00, 'EUR', 2, 2744, 3, 3, NULL),
(56, 'Teneryfa BIG TRIP', 'Weekend na wyspie w Hiszpanii', '2027-12-21', '2027-12-26', 6, 50, 1500.00, 'EUR', 1, 4802, 5, 2, NULL),
(57, 'Inveress', 'A melting pot of heritage and culture, Britain’s most northerly city makes a great base for exploring the Highlands.', '2027-08-12', '2027-08-17', 5, 50, 1100.00, 'PLN', 39, 2100, 21, 5, NULL);

-- --------------------------------------------------------

--
-- Структура таблиці `wycieczki_miasta`
--

CREATE TABLE `wycieczki_miasta` (
  `id_wycieczki` int NOT NULL,
  `id_miasta` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп даних таблиці `wycieczki_miasta`
--

INSERT INTO `wycieczki_miasta` (`id_wycieczki`, `id_miasta`) VALUES
(1, 1),
(1, 2),
(2, 3),
(3, 3),
(3, 4),
(4, 5),
(5, 6),
(5, 7),
(5, 8),
(6, 9),
(6, 10),
(6, 11),
(6, 12),
(7, 13);

--
-- Індекси збережених таблиць
--

--
-- Індекси таблиці `administratorzy`
--
ALTER TABLE `administratorzy`
  ADD PRIMARY KEY (`id_admina`),
  ADD UNIQUE KEY `login` (`login`);

--
-- Індекси таблиці `autobusy`
--
ALTER TABLE `autobusy`
  ADD PRIMARY KEY (`id_autobusu`);

--
-- Індекси таблиці `klienci`
--
ALTER TABLE `klienci`
  ADD PRIMARY KEY (`id_klienta`);

--
-- Індекси таблиці `miasta_docelowe`
--
ALTER TABLE `miasta_docelowe`
  ADD PRIMARY KEY (`id_miasta`);

--
-- Індекси таблиці `miasta_wyjazdu`
--
ALTER TABLE `miasta_wyjazdu`
  ADD PRIMARY KEY (`id_miasta_wyjazdu`);

--
-- Індекси таблиці `przewodnicy`
--
ALTER TABLE `przewodnicy`
  ADD PRIMARY KEY (`id_przewodnika`);

--
-- Індекси таблиці `rezerwacje`
--
ALTER TABLE `rezerwacje`
  ADD PRIMARY KEY (`id_rezerwacji`),
  ADD KEY `id_klienta` (`id_klienta`),
  ADD KEY `id_wycieczki` (`id_wycieczki`);

--
-- Індекси таблиці `wycieczki`
--
ALTER TABLE `wycieczki`
  ADD PRIMARY KEY (`id_wycieczki`),
  ADD KEY `id_autobusu` (`id_autobusu`),
  ADD KEY `id_przewodnika` (`id_przewodnika`),
  ADD KEY `id_miasta_wyjazdu` (`id_miasta_wyjazdu`);

--
-- Індекси таблиці `wycieczki_miasta`
--
ALTER TABLE `wycieczki_miasta`
  ADD PRIMARY KEY (`id_wycieczki`,`id_miasta`),
  ADD KEY `id_miasta` (`id_miasta`);

--
-- AUTO_INCREMENT для збережених таблиць
--

--
-- AUTO_INCREMENT для таблиці `administratorzy`
--
ALTER TABLE `administratorzy`
  MODIFY `id_admina` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT для таблиці `autobusy`
--
ALTER TABLE `autobusy`
  MODIFY `id_autobusu` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT для таблиці `klienci`
--
ALTER TABLE `klienci`
  MODIFY `id_klienta` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT для таблиці `miasta_docelowe`
--
ALTER TABLE `miasta_docelowe`
  MODIFY `id_miasta` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=120;

--
-- AUTO_INCREMENT для таблиці `miasta_wyjazdu`
--
ALTER TABLE `miasta_wyjazdu`
  MODIFY `id_miasta_wyjazdu` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT для таблиці `przewodnicy`
--
ALTER TABLE `przewodnicy`
  MODIFY `id_przewodnika` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT для таблиці `rezerwacje`
--
ALTER TABLE `rezerwacje`
  MODIFY `id_rezerwacji` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT для таблиці `wycieczki`
--
ALTER TABLE `wycieczki`
  MODIFY `id_wycieczki` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=59;

--
-- Обмеження зовнішнього ключа збережених таблиць
--

--
-- Обмеження зовнішнього ключа таблиці `rezerwacje`
--

INSERT INTO przewodnicy
(id_przewodnika, imie, nazwisko, jezyki, telefon, email, doswiadczenie_lat)
VALUES
(1, 'Guide', 'Demo 1', 'polski, angielski', NULL, 'guide1@example.com', 5),
(2, 'Guide', 'Demo 2', 'polski, angielski', NULL, 'guide2@example.com', 5),
(3, 'Guide', 'Demo 3', 'polski, angielski', NULL, 'guide3@example.com', 5),
(4, 'Guide', 'Demo 4', 'polski, angielski', NULL, 'guide4@example.com', 5),
(5, 'Guide', 'Demo 5', 'polski, angielski', NULL, 'guide5@example.com', 5),
(6, 'Guide', 'Demo 6', 'polski, angielski', NULL, 'guide6@example.com', 5),
(7, 'Guide', 'Demo 7', 'polski, angielski', NULL, 'guide7@example.com', 5),
(8, 'Guide', 'Demo 8', 'polski, angielski', NULL, 'guide8@example.com', 5),
(9, 'Guide', 'Demo 9', 'polski, angielski', NULL, 'guide9@example.com', 5),
(10, 'Guide', 'Demo 10', 'polski, angielski', NULL, 'guide10@example.com', 5),
(11, 'Guide', 'Demo 11', 'polski, angielski', NULL, 'guide11@example.com', 5),
(12, 'Guide', 'Demo 12', 'polski, angielski', NULL, 'guide12@example.com', 5),
(13, 'Guide', 'Demo 13', 'polski, angielski', NULL, 'guide13@example.com', 5),
(14, 'Guide', 'Demo 14', 'polski, angielski', NULL, 'guide14@example.com', 5),
(15, 'Guide', 'Demo 15', 'polski, angielski', NULL, 'guide15@example.com', 5),
(16, 'Guide', 'Demo 16', 'polski, angielski', NULL, 'guide16@example.com', 5),
(17, 'Guide', 'Demo 17', 'polski, angielski', NULL, 'guide17@example.com', 5),
(18, 'Guide', 'Demo 18', 'polski, angielski', NULL, 'guide18@example.com', 5),
(19, 'Guide', 'Demo 19', 'polski, angielski', NULL, 'guide19@example.com', 5),
(20, 'Guide', 'Demo 20', 'polski, angielski', NULL, 'guide20@example.com', 5),
(21, 'Guide', 'Demo 21', 'polski, angielski', NULL, 'guide21@example.com', 5),
(22, 'Guide', 'Demo 22', 'polski, angielski', NULL, 'guide22@example.com', 5),
(23, 'Guide', 'Demo 23', 'polski, angielski', NULL, 'guide23@example.com', 5),
(24, 'Guide', 'Demo 24', 'polski, angielski', NULL, 'guide24@example.com', 5),
(25, 'Guide', 'Demo 25', 'polski, angielski', NULL, 'guide25@example.com', 5),
(26, 'Guide', 'Demo 26', 'polski, angielski', NULL, 'guide26@example.com', 5),
(27, 'Guide', 'Demo 27', 'polski, angielski', NULL, 'guide27@example.com', 5),
(28, 'Guide', 'Demo 28', 'polski, angielski', NULL, 'guide28@example.com', 5),
(29, 'Guide', 'Demo 29', 'polski, angielski', NULL, 'guide29@example.com', 5),
(30, 'Guide', 'Demo 30', 'polski, angielski', NULL, 'guide30@example.com', 5),
(31, 'Guide', 'Demo 31', 'polski, angielski', NULL, 'guide31@example.com', 5),
(32, 'Guide', 'Demo 32', 'polski, angielski', NULL, 'guide32@example.com', 5);

ALTER TABLE `rezerwacje`
  ADD CONSTRAINT `rezerwacje_ibfk_1` FOREIGN KEY (`id_klienta`) REFERENCES `klienci` (`id_klienta`),
  ADD CONSTRAINT `rezerwacje_ibfk_2` FOREIGN KEY (`id_wycieczki`) REFERENCES `wycieczki` (`id_wycieczki`);

--
-- Обмеження зовнішнього ключа таблиці `wycieczki`
--
ALTER TABLE `wycieczki`
  ADD CONSTRAINT `wycieczki_ibfk_1` FOREIGN KEY (`id_autobusu`) REFERENCES `autobusy` (`id_autobusu`),
  ADD CONSTRAINT `wycieczki_ibfk_2` FOREIGN KEY (`id_przewodnika`) REFERENCES `przewodnicy` (`id_przewodnika`),
  ADD CONSTRAINT `wycieczki_ibfk_3` FOREIGN KEY (`id_miasta_wyjazdu`) REFERENCES `miasta_wyjazdu` (`id_miasta_wyjazdu`);

--
-- Обмеження зовнішнього ключа таблиці `wycieczki_miasta`
--
ALTER TABLE `wycieczki_miasta`
  ADD CONSTRAINT `wycieczki_miasta_ibfk_1` FOREIGN KEY (`id_wycieczki`) REFERENCES `wycieczki` (`id_wycieczki`),
  ADD CONSTRAINT `wycieczki_miasta_ibfk_2` FOREIGN KEY (`id_miasta`) REFERENCES `miasta_docelowe` (`id_miasta`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
