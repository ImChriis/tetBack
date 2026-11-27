-- Líneas de investigación en cuatro niveles, como en el documento oficial de la UJGH:
--   línea matriz → ámbito → línea potencial → línea operativa.
-- El ámbito es opcional en la potencial: varias matrices no tienen ámbito ("-" en el documento).
-- Los trabajos se clasifican con líneas operativas (tet_lineas.linea_id), la más específica.
-- Reemplaza lineas_investigacion (nombre_linea / eje_tematico), que estaba vacía.
-- Además: tet.publicado. Solo los trabajos publicados se ven en el sitio público.
USE `trabajo_especial_titulacion`;

CREATE TABLE IF NOT EXISTS `lineas_matrices` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(150) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `lineas_ambitos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `matriz_id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `fk_ambito_matriz` FOREIGN KEY (`matriz_id`) REFERENCES `lineas_matrices` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `lineas_potenciales` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `matriz_id` int(11) NOT NULL,
  `ambito_id` int(11) DEFAULT NULL,
  `nombre` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `fk_potencial_matriz` FOREIGN KEY (`matriz_id`) REFERENCES `lineas_matrices` (`id`) ON UPDATE CASCADE,
  CONSTRAINT `fk_potencial_ambito` FOREIGN KEY (`ambito_id`) REFERENCES `lineas_ambitos` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `lineas_operativas` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `potencial_id` int(11) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `fk_operativa_potencial` FOREIGN KEY (`potencial_id`) REFERENCES `lineas_potenciales` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- tet_lineas pasa a apuntar a las líneas operativas; una línea en uso no se puede borrar
DELETE FROM `tet_lineas`;
ALTER TABLE `tet_lineas` DROP FOREIGN KEY `fk_tetlineas_linea`;
ALTER TABLE `tet_lineas`
  ADD CONSTRAINT `fk_tetlineas_linea` FOREIGN KEY (`linea_id`) REFERENCES `lineas_operativas` (`id`) ON UPDATE CASCADE;
DROP TABLE IF EXISTS `lineas_investigacion`;

-- Nadie queda publicado: un trabajo se publica desde el panel cuando tiene toda la información y los dos PDF
ALTER TABLE `tet` ADD COLUMN IF NOT EXISTS `publicado` tinyint(1) NOT NULL DEFAULT 0 AFTER `id_carrera`;
