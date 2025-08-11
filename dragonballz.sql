-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 11, 2025 at 05:18 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `dragonballz`
--

-- --------------------------------------------------------

--
-- Table structure for table `tarjetas`
--

CREATE TABLE `tarjetas` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `titulo` varchar(150) DEFAULT NULL,
  `descripcion` text DEFAULT NULL,
  `imagen_url` varchar(255) DEFAULT NULL,
  `nivel_poder` int(11) DEFAULT 1000,
  `raza` varchar(50) DEFAULT NULL,
  `planeta_origen` varchar(50) DEFAULT NULL,
  `tecnica_principal` varchar(100) DEFAULT NULL,
  `transformaciones` text DEFAULT NULL,
  `ki_base` int(11) DEFAULT 1000,
  `fuerza` int(11) DEFAULT 50,
  `velocidad` int(11) DEFAULT 50,
  `resistencia` int(11) DEFAULT 50,
  `inteligencia` int(11) DEFAULT 50,
  `rareza` enum('Común','Poco Común','Raro','Épico','Legendario','Mítico') DEFAULT 'Común',
  `serie` enum('Dragon Ball','Dragon Ball Z','Dragon Ball GT','Dragon Ball Super') DEFAULT 'Dragon Ball Z',
  `saga` varchar(50) DEFAULT NULL,
  `estado` enum('Activo','Bloqueado','Especial') DEFAULT 'Activo',
  `fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp(),
  `fecha_actualizacion` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tarjetas`
--

INSERT INTO `tarjetas` (`id`, `nombre`, `titulo`, `descripcion`, `imagen_url`, `nivel_poder`, `raza`, `planeta_origen`, `tecnica_principal`, `transformaciones`, `ki_base`, `fuerza`, `velocidad`, `resistencia`, `inteligencia`, `rareza`, `serie`, `saga`, `estado`, `fecha_creacion`, `fecha_actualizacion`) VALUES
(1, 'Son Goku', '🥋 El Guerrero Saiyajin Legendario', 'El legendario Guerrero Saiyajin criado en la Tierra. Con su corazón puro y determinación inquebrantable, siempre busca superar sus límites y proteger a sus seres queridos.', 'https://via.placeholder.com/300x200/FF6B00/white?text=GOKU+🥋', 9000, 'Saiyajin', 'Vegeta', 'Kamehameha', 'Super Saiyajin, Super Saiyajin 2, Super Saiyajin 3, Super Saiyajin God, Super Saiyajin Blue, Ultra Instinto', 9000, 95, 90, 85, 75, 'Mítico', 'Dragon Ball Z', 'Saga de los Saiyajins', 'Activo', '2025-07-31 16:27:42', '2025-07-31 16:27:42'),
(2, 'Vegeta', '👑 El Príncipe de los Saiyajins', 'El Príncipe de los Saiyajins, orgulloso y poderoso. Su rivalidad con Goku lo ha llevado a alcanzar niveles de poder inimaginables en su búsqueda por ser el más fuerte.', 'https://via.placeholder.com/300x200/001F3F/white?text=VEGETA+👑', 8500, 'Saiyajin', 'Vegeta', 'Big Bang Attack', 'Super Saiyajin, Super Saiyajin 2, Super Saiyajin God, Super Saiyajin Blue, Super Saiyajin Blue Evolution', 8500, 90, 85, 90, 85, 'Mítico', 'Dragon Ball Z', 'Saga de los Saiyajins', 'Activo', '2025-07-31 16:27:42', '2025-07-31 16:27:42'),
(3, 'Son Gohan', '📚 El Guerrero Estudioso', 'Hijo de Goku, mitad Saiyajin y mitad humano. Posee un potencial oculto increíble que se desata cuando sus seres queridos están en peligro.', 'https://via.placeholder.com/300x200/7B68EE/white?text=GOHAN+📚', 7500, 'Saiyajin', 'Tierra', 'Masenko', 'Super Saiyajin, Super Saiyajin 2, Ultimate Gohan', 7500, 85, 80, 75, 95, 'Legendario', 'Dragon Ball Z', 'Saga de Cell', 'Activo', '2025-07-31 16:27:42', '2025-07-31 16:27:42'),
(4, 'Piccolo', '🧘 El Guerrero Namekiano', 'El guerrero Namekiano que pasó de ser enemigo a uno de los protectores más leales de la Tierra. Mentor de Gohan y estratega excepcional.', 'https://via.placeholder.com/300x200/FF1493/white?text=PICCOLO+🧘', 6000, 'Namekiano', 'Namek', 'Special Beam Cannon', 'Gigantificación, Fusión con Nail, Fusión con Kami', 6000, 80, 75, 90, 90, 'Épico', 'Dragon Ball Z', 'Saga de los Saiyajins', 'Activo', '2025-07-31 16:27:42', '2025-07-31 16:27:42'),
(5, 'Krillin', '⚡ El Humano Más Fuerte', 'El humano más fuerte de la Tierra y mejor amigo de Goku. A pesar de no ser Saiyajin, su valentía y técnicas especiales lo convierten en un guerrero formidable.', 'https://via.placeholder.com/300x200/FFD700/white?text=KRILLIN+⚡', 3000, 'Humano', 'Tierra', 'Destructo Disc', 'Ninguna', 3000, 60, 85, 70, 80, 'Raro', 'Dragon Ball Z', 'Saga de Freezer', 'Activo', '2025-07-31 16:27:42', '2025-07-31 16:27:42'),
(6, 'Yamcha', '🐺 El Guerrero del Desierto', 'Ex-bandido del desierto convertido en guerrero Z. Conocido por su técnica del Kamehameha del Lobo y su espíritu luchador inquebrantable.', 'https://via.placeholder.com/300x200/8B4513/white?text=YAMCHA+🐺', 2500, 'Humano', 'Tierra', 'Wolf Fang Fist', 'Ninguna', 2500, 65, 80, 60, 70, 'Poco Común', 'Dragon Ball Z', 'Saga de los Saiyajins', 'Activo', '2025-07-31 16:27:42', '2025-07-31 16:27:42'),
(7, 'Freezer', '❄️ El Emperador del Universo', 'El tirano galáctico que aterrorizó el universo durante décadas. Poderoso y despiadado, responsable de la destrucción del planeta Vegeta.', 'https://via.placeholder.com/300x200/9400D3/white?text=FREEZER+❄️', 12000, 'Frost Demon', 'Desconocido', 'Death Beam', 'Primera Forma, Segunda Forma, Tercera Forma, Forma Final, Golden Freezer', 12000, 95, 90, 85, 95, 'Mítico', 'Dragon Ball Z', 'Saga de Freezer', 'Activo', '2025-07-31 16:27:42', '2025-07-31 16:27:42'),
(8, 'Cell', '🧬 El Androide Perfecto', 'El bio-androide creado por el Dr. Gero que absorbió las células de los guerreros más poderosos. Busca alcanzar la perfección absoluta.', 'https://via.placeholder.com/300x200/32CD32/white?text=CELL+🧬', 10000, 'Bio-Androide', 'Tierra', 'Kamehameha Solar', 'Forma Imperfecta, Forma Semi-Perfecta, Forma Perfecta, Super Perfect Cell', 10000, 90, 85, 88, 90, 'Mítico', 'Dragon Ball Z', 'Saga de Cell', 'Activo', '2025-07-31 16:27:42', '2025-07-31 16:27:42'),
(9, 'Majin Buu', '🍭 El Demonio Rosa', 'Una antigua criatura mágica de poder inmenso. A pesar de su apariencia infantil, posee una fuerza destructiva capaz de eliminar planetas enteros.', 'https://via.placeholder.com/300x200/FF69B4/white?text=BUU+🍭', 11000, 'Majin', 'Desconocido', 'Human Extinction Attack', 'Fat Buu, Evil Buu, Super Buu, Kid Buu', 11000, 92, 70, 95, 60, 'Mítico', 'Dragon Ball Z', 'Saga de Majin Buu', 'Activo', '2025-07-31 16:27:42', '2025-07-31 16:27:42'),
(10, 'Trunks', '⚔️ El Guerrero del Futuro', 'Hijo de Vegeta y Bulma, viene del futuro para advertir sobre los androides. Valiente y determinado a proteger la Tierra.', 'https://via.placeholder.com/300x200/4169E1/white?text=TRUNKS+⚔️', 6500, 'Saiyajin', 'Tierra', 'Burning Attack', 'Super Saiyajin, Super Saiyajin 2, Super Saiyajin Rage', 6500, 85, 90, 80, 85, 'Legendario', 'Dragon Ball Z', 'Saga de los Androides', 'Activo', '2025-07-31 16:27:42', '2025-07-31 16:27:42'),
(11, 'Goten', '🎮 El Joven Saiyajin', 'Hijo menor de Goku, hermano de Gohan. A pesar de su corta edad, posee un talento natural extraordinario para las artes marciales.', 'https://via.placeholder.com/300x200/FFA500/white?text=GOTEN+🎮', 4000, 'Saiyajin', 'Tierra', 'Kamehameha', 'Super Saiyajin', 4000, 70, 85, 65, 75, 'Épico', 'Dragon Ball Z', 'Saga de Majin Buu', 'Activo', '2025-07-31 16:27:42', '2025-07-31 16:27:42'),
(12, 'Gotenks', '🤸 La Fusión Definitiva', 'La fusión entre Goten y Trunks mediante la Danza de la Fusión. Combina el poder de ambos jóvenes Saiyajins con una personalidad traviesa.', 'https://via.placeholder.com/300x200/FF4500/white?text=GOTENKS+🤸', 8000, 'Saiyajin', 'Tierra', 'Super Ghost Kamikaze Attack', 'Super Saiyajin, Super Saiyajin 3', 8000, 88, 95, 75, 70, 'Legendario', 'Dragon Ball Z', 'Saga de Majin Buu', 'Activo', '2025-07-31 16:27:42', '2025-07-31 16:27:42');

-- --------------------------------------------------------

--
-- Table structure for table `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `nombre_completo` varchar(100) DEFAULT NULL,
  `nivel_poder` int(11) DEFAULT 1000,
  `raza` enum('Saiyajin','Humano','Namekiano','Androide','Majin','Otro') DEFAULT 'Humano',
  `planeta_origen` varchar(50) DEFAULT 'Tierra',
  `tecnica_especial` varchar(100) DEFAULT NULL,
  `transformacion` varchar(50) DEFAULT NULL,
  `ki_actual` int(11) DEFAULT 1000,
  `ki_maximo` int(11) DEFAULT 5000,
  `estado` enum('Activo','Entrenando','Descansando','En Batalla') DEFAULT 'Activo',
  `experiencia` int(11) DEFAULT 0,
  `victorias` int(11) DEFAULT 0,
  `derrotas` int(11) DEFAULT 0,
  `fecha_registro` timestamp NOT NULL DEFAULT current_timestamp(),
  `ultima_conexion` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `usuarios`
--

INSERT INTO `usuarios` (`id`, `username`, `password`, `email`, `nombre_completo`, `nivel_poder`, `raza`, `planeta_origen`, `tecnica_especial`, `transformacion`, `ki_actual`, `ki_maximo`, `estado`, `experiencia`, `victorias`, `derrotas`, `fecha_registro`, `ultima_conexion`) VALUES
(1, 'goku', '$2y$10$Yz8Yne7S8u5nKV71RUTrG.iORZJrUnuBHHNbCD2IMovN5bDFk2tWe', 'goku@dragonball.com', 'Son Goku', 9000, 'Saiyajin', 'Vegeta (criado en Tierra)', 'Kamehameha', 'Super Saiyajin Blue', 1000, 50000, 'Activo', 0, 25, 5, '2025-07-31 16:27:42', '2025-08-07 16:35:01'),
(2, 'vegeta', '$2y$10$yKo4Tom2LIyH6zREtvahDuOdc196PiPw.dkBpCHTXJaRMUd/hbJcC', 'vegeta@saiyajin.com', 'Vegeta', 8500, 'Saiyajin', 'Vegeta', 'Big Bang Attack', 'Super Saiyajin Blue Evolution', 1000, 48000, 'Activo', 0, 22, 8, '2025-07-31 16:27:42', '2025-08-07 16:36:21'),
(3, 'gohan', '$2y$10$jam3D3r1pNTpr6BwJGcSo.B8fQ0kW2h7ndAD8UEW/tyMSE49l318C', 'gohan@dragonball.com', 'Son Gohan', 7500, 'Saiyajin', 'Tierra', 'Masenko', 'Ultimate Gohan', 1000, 40000, 'Activo', 0, 15, 3, '2025-07-31 16:27:42', '2025-08-07 16:36:31'),
(4, 'piccolo', '$2y$10$Ji.o7OD15jBmjCf1WpZ/r..qDrZT9MK4j7rgeWeKmTcWwTn5ntEo.', 'piccolo@namek.com', 'Piccolo', 6000, 'Namekiano', 'Namek', 'Special Beam Cannon', 'Gigantificación', 1000, 25000, 'Activo', 0, 18, 7, '2025-07-31 16:27:42', '2025-08-07 16:37:10'),
(5, 'krillin', '$2y$10$xKteINkmwVH7lotLD4SXLeW4U8daMqIXFxMR5ndqyNFjab1FSGT3C', 'krillin@dragonball.com', 'Krillin', 3000, 'Humano', 'Tierra', 'Destructo Disc', 'Ninguna', 1000, 15000, 'Activo', 0, 12, 10, '2025-07-31 16:27:42', '2025-08-07 16:37:39'),
(6, 'yamcha', '$2y$10$/Sl8fyRGfqlGEOOLW7Q.fe8k6UDirRtgZz2CkXR7BrLIYllrhN2MW', 'yamcha@dragonball.com', 'Yamcha', 2500, 'Humano', 'Tierra', 'Wolf Fang Fist', 'Ninguna', 1000, 12000, 'Activo', 0, 8, 15, '2025-07-31 16:27:42', '2025-08-07 16:38:08');

-- --------------------------------------------------------

--
-- Table structure for table `usuario_tarjetas`
--

CREATE TABLE `usuario_tarjetas` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `tarjeta_id` int(11) NOT NULL,
  `fecha_obtencion` timestamp NOT NULL DEFAULT current_timestamp(),
  `nivel_carta` int(11) DEFAULT 1,
  `experiencia_carta` int(11) DEFAULT 0,
  `favorita` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `usuario_tarjetas`
--

INSERT INTO `usuario_tarjetas` (`id`, `usuario_id`, `tarjeta_id`, `fecha_obtencion`, `nivel_carta`, `experiencia_carta`, `favorita`) VALUES
(1, 1, 1, '2025-07-31 16:27:42', 5, 1000, 1),
(2, 1, 2, '2025-07-31 16:27:42', 3, 500, 0),
(3, 1, 3, '2025-07-31 16:27:42', 4, 750, 0),
(4, 1, 4, '2025-07-31 16:27:42', 2, 200, 0),
(5, 2, 2, '2025-07-31 16:27:42', 5, 1200, 1),
(6, 2, 1, '2025-07-31 16:27:42', 4, 800, 0),
(7, 2, 10, '2025-07-31 16:27:42', 3, 600, 0),
(8, 2, 7, '2025-07-31 16:27:42', 2, 300, 0),
(9, 3, 3, '2025-07-31 16:27:42', 5, 900, 1),
(10, 3, 1, '2025-07-31 16:27:42', 3, 400, 0),
(11, 3, 4, '2025-07-31 16:27:42', 4, 700, 0),
(12, 3, 8, '2025-07-31 16:27:42', 2, 250, 0);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tarjetas`
--
ALTER TABLE `tarjetas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_tarjetas_nombre` (`nombre`),
  ADD KEY `idx_tarjetas_rareza` (`rareza`),
  ADD KEY `idx_tarjetas_nivel_poder` (`nivel_poder`);

--
-- Indexes for table `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_usuarios_username` (`username`),
  ADD KEY `idx_usuarios_email` (`email`),
  ADD KEY `idx_usuarios_nivel_poder` (`nivel_poder`);

--
-- Indexes for table `usuario_tarjetas`
--
ALTER TABLE `usuario_tarjetas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_user_card` (`usuario_id`,`tarjeta_id`),
  ADD KEY `idx_usuario_tarjetas_usuario` (`usuario_id`),
  ADD KEY `idx_usuario_tarjetas_tarjeta` (`tarjeta_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tarjetas`
--
ALTER TABLE `tarjetas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `usuario_tarjetas`
--
ALTER TABLE `usuario_tarjetas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `usuario_tarjetas`
--
ALTER TABLE `usuario_tarjetas`
  ADD CONSTRAINT `usuario_tarjetas_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `usuario_tarjetas_ibfk_2` FOREIGN KEY (`tarjeta_id`) REFERENCES `tarjetas` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
