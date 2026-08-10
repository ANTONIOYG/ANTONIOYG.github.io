-- phpMyAdmin SQL Dump
-- version 5.0.2
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 10-09-2020 a las 12:15:09
-- Versión del servidor: 10.4.14-MariaDB
-- Versión de PHP: 7.4.9

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `horashechas`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `dia_semana`
--

CREATE TABLE `dia_semana` (
  `dsemana` int(10) NOT NULL,
  `nombre_dia` varchar(15) COLLATE utf8_spanish_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci;

--
-- Volcado de datos para la tabla `dia_semana`
--

INSERT INTO `dia_semana` (`dsemana`, `nombre_dia`) VALUES
(1, 'LUNES'),
(2, 'MARTES'),
(3, 'MIERCOLES'),
(4, 'JUEVES'),
(5, 'VIERNES'),
(6, 'SABADO'),
(7, 'DOMINGO');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `horas`
--

CREATE TABLE `horas` (
  `fecha` date NOT NULL,
  `provincia` varchar(10) COLLATE utf8_spanish_ci NOT NULL DEFAULT 'MADRID',
  `entrada` time NOT NULL,
  `salida` time NOT NULL,
  `obra` varchar(10) COLLATE utf8_spanish_ci NOT NULL,
  `dsemana` int(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci;

--
-- Volcado de datos para la tabla `horas`
--

INSERT INTO `horas` (`fecha`, `provincia`, `entrada`, `salida`, `obra`, `dsemana`) VALUES
('2020-04-23', 'MADRID', '07:00:00', '15:00:00', 'IRUN', 4),
('2020-04-24', 'MADRID', '07:00:00', '15:00:00', 'IRUN', 5),
('2020-04-25', 'MADRID', '08:00:00', '13:00:00', 'IRUN', 6),
('2020-04-27', 'MADRID', '07:00:00', '15:00:00', 'IRUN', 1),
('2020-04-28', 'MADRID', '07:00:00', '15:00:00', 'IRUN', 2),
('2020-04-29', 'MADRID', '07:00:00', '15:00:00', 'IRUN', 3),
('2020-04-30', 'MADRID', '07:00:00', '15:00:00', 'IRUN', 4),
('2020-05-04', 'MADRID', '07:00:00', '15:00:00', 'IRUN', 1),
('2020-05-05', 'MADRID', '07:00:00', '15:00:00', 'IRUN', 2),
('2020-05-06', 'MADRID', '07:00:00', '15:00:00', 'IRUN', 3),
('2020-05-07', 'MADRID', '07:00:00', '15:00:00', 'IRUN', 4),
('2020-05-08', 'MADRID', '07:00:00', '15:00:00', 'IRUN', 5),
('2020-05-09', 'MADRID', '08:00:00', '14:00:00', 'IRUN', 6),
('2020-05-11', 'MADRID', '07:00:00', '15:00:00', 'IRUN', 1),
('2020-05-12', 'MADRID', '07:00:00', '15:00:00', 'IRUN', 2),
('2020-05-13', 'MADRID', '07:00:00', '15:00:00', 'IRUN', 3),
('2020-05-14', 'MADRID', '07:00:00', '15:00:00', 'IRUN', 4),
('2020-05-15', 'MADRID', '08:00:00', '15:00:00', 'IRUN', 5),
('2020-05-18', 'MADRID', '07:00:00', '15:00:00', 'IRUN', 1),
('2020-05-19', 'MADRID', '07:00:00', '15:00:00', 'IRUN', 2),
('2020-05-20', 'MADRID', '07:00:00', '15:00:00', 'IRUN', 3),
('2020-05-21', 'MADRID', '07:00:00', '21:00:00', 'IRUN', 4),
('2020-05-22', 'MADRID', '07:00:00', '21:00:00', 'IRUN', 5),
('2020-05-25', 'MADRID', '07:00:00', '18:30:00', 'IRUN', 1),
('2020-05-26', 'MADRID', '07:00:00', '18:30:00', 'IRUN', 2),
('2020-05-27', 'MADRID', '07:00:00', '19:00:00', 'IRUN', 3),
('2020-05-28', 'MADRID', '07:00:00', '19:00:00', 'IRUN', 4),
('2020-05-29', 'MADRID', '07:00:00', '15:00:00', 'IRUN', 5),
('2020-06-01', 'MADRID', '07:00:00', '15:00:00', 'IRUN', 1),
('2020-06-02', 'MADRID', '07:00:00', '15:00:00', 'IRUN', 2),
('2020-06-03', 'MADRID', '07:00:00', '15:00:00', 'IRUN', 3),
('2020-06-04', 'MADRID', '07:00:00', '15:00:00', 'IRUN', 4),
('2020-06-05', 'MADRID', '07:00:00', '15:00:00', 'IRUN', 5),
('2020-06-06', 'MADRID', '08:00:00', '14:00:00', 'IRUN', 6),
('2020-06-08', 'MADRID', '07:00:00', '15:00:00', 'IRUN', 1),
('2020-06-09', 'MADRID', '07:00:00', '15:00:00', 'IRUN', 2),
('2020-06-10', 'MADRID', '07:00:00', '15:00:00', 'IRUN', 3),
('2020-06-11', 'MADRID', '07:00:00', '15:00:00', 'IRUN', 4),
('2020-06-12', 'MADRID', '07:00:00', '15:00:00', 'IRUN', 5),
('2020-06-15', 'MADRID', '08:00:00', '19:00:00', 'IRUN', 1),
('2020-06-16', 'MADRID', '08:00:00', '19:00:00', 'IRUN', 2),
('2020-06-18', 'MADRID', '08:00:00', '19:00:00', 'IRUN', 4),
('2020-06-19', 'MADRID', '08:00:00', '18:00:00', 'IRUN', 5),
('2020-06-20', 'MADRID', '08:00:00', '14:00:00', 'IRUN', 6),
('2020-06-22', 'MADRID', '08:00:00', '19:00:00', 'IRUN', 1),
('2020-06-23', 'MADRID', '08:00:00', '19:00:00', 'IRUN', 2),
('2020-06-24', 'MADRID', '08:00:00', '19:00:00', 'IRUN', 3),
('2020-06-25', 'MADRID', '08:00:00', '19:00:00', 'IRUN', 4),
('2020-06-26', 'MADRID', '08:00:00', '18:00:00', 'IRUN', 5),
('2020-06-27', 'MADRID', '08:00:00', '13:00:00', 'IRUN', 6),
('2020-06-29', 'MADRID', '08:00:00', '19:00:00', 'IRUN', 1),
('2020-06-30', 'MADRID', '08:00:00', '19:00:00', 'IRUN', 2),
('2020-07-01', 'MADRID', '08:00:00', '19:00:00', 'IRUN', 3),
('2020-07-02', 'MADRID', '08:00:00', '19:00:00', 'IRUN', 4),
('2020-07-03', 'MADRID', '08:00:00', '18:00:00', 'IRUN', 5),
('2020-07-04', 'MADRID', '08:00:00', '14:00:00', 'IRUN', 6),
('2020-07-06', 'MADRID', '08:00:00', '19:00:00', 'IRUN', 1),
('2020-07-07', 'MADRID', '08:00:00', '19:00:00', 'IRUN', 2),
('2020-07-08', 'MADRID', '08:00:00', '19:00:00', 'IRUN', 3),
('2020-07-09', 'MADRID', '08:00:00', '19:00:00', 'IRUN', 4),
('2020-07-10', 'MADRID', '08:00:00', '18:00:00', 'IRUN', 5),
('2020-07-13', 'MADRID', '08:00:00', '18:00:00', 'IRUN', 1),
('2020-07-14', 'MADRID', '08:00:00', '18:00:00', 'IRUN', 2),
('2020-07-15', 'MADRID', '08:00:00', '18:00:00', 'IRUN', 3),
('2020-07-16', 'MADRID', '08:00:00', '18:00:00', 'IRUN', 4),
('2020-07-17', 'MADRID', '08:00:00', '18:00:00', 'IRUN', 5),
('2020-07-20', 'MADRID', '08:00:00', '18:00:00', 'IRUN', 1),
('2020-07-21', 'MADRID', '08:00:00', '18:00:00', 'IRUN', 2),
('2020-07-22', 'MADRID', '08:00:00', '18:00:00', 'IRUN', 3),
('2020-07-23', 'MADRID', '08:00:00', '18:00:00', 'IRUN', 4),
('2020-07-24', 'MADRID', '08:00:00', '18:00:00', 'IRUN', 5),
('2020-07-25', 'MADRID', '08:00:00', '14:00:00', 'IRUN', 6),
('2020-07-27', 'MADRID', '08:00:00', '18:00:00', 'IRUN', 1),
('2020-07-28', 'MADRID', '08:00:00', '18:00:00', 'IRUN', 2),
('2020-07-29', 'MADRID', '08:00:00', '18:00:00', 'IRUN', 3),
('2020-07-30', 'MADRID', '08:00:00', '18:00:00', 'IRUN', 4),
('2020-07-31', 'MADRID', '08:00:00', '18:00:00', 'IRUN', 5),
('2020-08-01', 'MADRID', '08:00:00', '13:30:00', 'IRUN', 6),
('2020-08-03', 'MADRID', '08:00:00', '18:00:00', 'IRUN', 1),
('2020-08-04', 'MADRID', '08:00:00', '18:00:00', 'IRUN', 2),
('2020-08-05', 'MADRID', '08:00:00', '18:00:00', 'IRUN', 3),
('2020-08-06', 'MADRID', '08:00:00', '18:00:00', 'IRUN', 4),
('2020-08-07', 'MADRID', '08:00:00', '18:00:00', 'IRUN', 5),
('2020-08-08', 'MADRID', '08:00:00', '14:00:00', 'IRUN', 6),
('2020-08-10', 'MADRID', '08:00:00', '18:00:00', 'IRUN', 1),
('2020-08-11', 'MADRID', '08:00:00', '18:00:00', 'IRUN', 2),
('2020-08-12', 'MADRID', '08:00:00', '18:00:00', 'IRUN', 3),
('2020-08-13', 'MADRID', '08:00:00', '18:00:00', 'IRUN', 4),
('2020-08-14', 'MADRID', '08:00:00', '18:00:00', 'IRUN', 5),
('2020-08-17', 'MADRID', '08:00:00', '18:00:00', 'IRUN', 1),
('2020-08-18', 'MADRID', '08:00:00', '18:00:00', 'IRUN', 2),
('2020-08-19', 'MADRID', '08:00:00', '18:00:00', 'IRUN', 3),
('2020-08-20', 'MADRID', '08:00:00', '18:00:00', 'IRUN', 4),
('2020-08-21', 'MADRID', '08:00:00', '18:00:00', 'IRUN', 5),
('2020-08-24', 'MADRID', '08:00:00', '18:00:00', 'IRUN', 1),
('2020-08-25', 'MADRID', '08:00:00', '18:00:00', 'IRUN', 2),
('2020-08-26', 'MADRID', '08:00:00', '18:00:00', 'IRUN', 3),
('2020-08-31', 'MADRID', '08:00:00', '18:00:00', 'IRUN', 1);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `mes`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `mes` (
`fecha` date
,`entrada` time
,`salida` time
,`nombre_dia` varchar(15)
);

-- --------------------------------------------------------

--
-- Estructura para la vista `mes`
--
DROP TABLE IF EXISTS `mes`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `mes`  AS  select `horas`.`fecha` AS `fecha`,`horas`.`entrada` AS `entrada`,`horas`.`salida` AS `salida`,`dia_semana`.`nombre_dia` AS `nombre_dia` from (`horas` join `dia_semana` on(`horas`.`dsemana` = `dia_semana`.`dsemana`)) where `horas`.`fecha` > '2020-07-20' and `horas`.`fecha` < '2020-08-21' order by `horas`.`fecha` ;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `dia_semana`
--
ALTER TABLE `dia_semana`
  ADD PRIMARY KEY (`dsemana`);

--
-- Indices de la tabla `horas`
--
ALTER TABLE `horas`
  ADD PRIMARY KEY (`fecha`),
  ADD KEY `dsemana` (`dsemana`);

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `horas`
--
ALTER TABLE `horas`
  ADD CONSTRAINT `horas_ibfk_1` FOREIGN KEY (`dsemana`) REFERENCES `dia_semana` (`dsemana`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
