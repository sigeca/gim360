-- ==============================================================================
-- Migración: Tabla pais y clave foránea idpais en direccion (gim360)
-- ==============================================================================

-- 1. Crear tabla pais
CREATE TABLE IF NOT EXISTS `pais` (
  `idpais` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(150) NOT NULL,
  PRIMARY KEY (`idpais`),
  UNIQUE KEY `uk_pais_nombre` (`nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

-- 2. Agregar campo idpais y clave foránea a la tabla direccion
ALTER TABLE `direccion`
  ADD COLUMN `idpais` int(11) DEFAULT NULL AFTER `idpersona`,
  ADD KEY `fk_direccion_pais` (`idpais`),
  ADD CONSTRAINT `fk_direccion_pais` FOREIGN KEY (`idpais`) REFERENCES `pais` (`idpais`) ON DELETE SET NULL ON UPDATE CASCADE;
