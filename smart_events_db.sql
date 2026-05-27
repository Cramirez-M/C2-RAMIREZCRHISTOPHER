-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 27-05-2026 a las 16:30:02
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `smart_events_db`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `evento`
--

CREATE TABLE `evento` (
  `id` int(11) NOT NULL,
  `titulo` varchar(100) NOT NULL,
  `fecha` varchar(50) NOT NULL,
  `hora` varchar(50) NOT NULL,
  `lugar` varchar(100) NOT NULL,
  `imagenUrl` varchar(255) NOT NULL,
  `valor` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `evento`
--

INSERT INTO `evento` (`id`, `titulo`, `fecha`, `hora`, `lugar`, `imagenUrl`, `valor`) VALUES
(1, 'Feria de Ciencias', '2026-05-29', '12:00:00', 'Plaza Civica', 'https://usm.cl/wp-content/uploads/2025/08/Feria-de-las-ciencias-y-tecnologia-1.jpg', 0),
(2, 'Campeonato de balón mano', '2026-05-21', '16:00:00', 'Gimnasio', 'https://usm.cl/wp-content/uploads/2024/10/Balonmano-2.jpg', 1000),
(3, 'Taller de Hacking ', '2026-06-02', '18:00:00', 'Edificio U', 'https://cdn.masmovil.es/embed/33c7add7632225edcb5759dd8a19c49391f21741698038/ciberseguridad.jpg?imagick=1&size=1000', 0),
(4, 'Feria de Empleo', '2026-06-15', '13:45', 'Casino', 'https://portal.inacap.cl/documents/47032/1697562/1200-feria-laboral.jpg/9e80e757-bd51-d58c-c5c9-e917f5bfa28e?version=1.0&t=1760558831663', 1000),
(5, 'Taller de Entrenamiento de Gatos', '2026-06-12', '14:30', 'Patio principal', 'https://lacasitadelosanimales.com/blog/wp-content/uploads/2021/11/adiestramiento-gatos-02.jpg', 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `inscrito`
--

CREATE TABLE `inscrito` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `eventoId` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `inscrito`
--

INSERT INTO `inscrito` (`id`, `nombre`, `eventoId`) VALUES
(1, 'Cristopher Ramirez', 2),
(2, 'Javiera Seguel', 1),
(5, 'Cristopher Ramirez', 5),
(6, 'Javiera Seguel', 5),
(7, 'hola', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `_prisma_migrations`
--

CREATE TABLE `_prisma_migrations` (
  `id` varchar(36) NOT NULL,
  `checksum` varchar(64) NOT NULL,
  `finished_at` datetime(3) DEFAULT NULL,
  `migration_name` varchar(255) NOT NULL,
  `logs` text DEFAULT NULL,
  `rolled_back_at` datetime(3) DEFAULT NULL,
  `started_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `applied_steps_count` int(10) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `_prisma_migrations`
--

INSERT INTO `_prisma_migrations` (`id`, `checksum`, `finished_at`, `migration_name`, `logs`, `rolled_back_at`, `started_at`, `applied_steps_count`) VALUES
('5dc2e1f5-2b98-45e4-89da-bac3e61f3926', '2e9e6acc7a5b68210bf4c8f8b7af2e0eb881a8387618dff296fe46d3ba63a616', '2026-05-24 23:04:50.915', '20260524230450_init', NULL, NULL, '2026-05-24 23:04:50.802', 1);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `evento`
--
ALTER TABLE `evento`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `inscrito`
--
ALTER TABLE `inscrito`
  ADD PRIMARY KEY (`id`),
  ADD KEY `Inscrito_eventoId_idx` (`eventoId`);

--
-- Indices de la tabla `_prisma_migrations`
--
ALTER TABLE `_prisma_migrations`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `evento`
--
ALTER TABLE `evento`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `inscrito`
--
ALTER TABLE `inscrito`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `inscrito`
--
ALTER TABLE `inscrito`
  ADD CONSTRAINT `Inscrito_eventoId_fkey` FOREIGN KEY (`eventoId`) REFERENCES `evento` (`id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
