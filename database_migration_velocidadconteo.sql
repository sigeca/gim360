-- ==============================================================================
-- Migración: Incorporar campo velocidadconteo (DECIMAL) en:
--   1) planejerciciopersonalizado (y vistas planpersonalizado / plan_ejercicio_personalizado)
--   2) ejecucionprograma
-- Guarda la velocidad de conteo en segundos (ej. 1.0, 1.5, 2.0, 2.5, 3.0, 3.5, 4.0)
-- con la que se ejecuta o se ha ejecutado cada ejercicio.
-- ==============================================================================

-- 1. Agregar columna velocidadconteo a planejerciciopersonalizado
ALTER TABLE `planejerciciopersonalizado`
  ADD COLUMN IF NOT EXISTS `velocidadconteo` DECIMAL(4,2) DEFAULT 1.00 COMMENT 'Velocidad de conteo en segundos (1.0, 1.5, 2.0, 2.5, 3.0, 3.5, 4.0)' AFTER `peso`;

-- 2. Actualizar vista planpersonalizado para incluir velocidadconteo
CREATE OR REPLACE VIEW `planpersonalizado` AS
SELECT
  `idplanpersonalizado`,
  `idplanejerciciomodelo`,
  `nombre`,
  `idejercicio`,
  `diassemanas`,
  `repeticiones`,
  `series`,
  `tiempodescanso`,
  `peso`,
  `velocidadconteo`,
  `fechainicio`,
  `duracionsemana`
FROM `planejerciciopersonalizado`;

-- 3. Actualizar vista plan_ejercicio_personalizado para incluir velocidadconteo
CREATE OR REPLACE VIEW `plan_ejercicio_personalizado` AS
SELECT
  `idplanpersonalizado`,
  `idplanejerciciomodelo`,
  `nombre`,
  `idejercicio`,
  `diassemanas`,
  `repeticiones`,
  `series`,
  `tiempodescanso`,
  `peso`,
  `velocidadconteo`,
  `fechainicio`,
  `duracionsemana`
FROM `planejerciciopersonalizado`;

-- 4. Agregar columna velocidadconteo a ejecucionprograma
ALTER TABLE `ejecucionprograma`
  ADD COLUMN IF NOT EXISTS `velocidadconteo` DECIMAL(4,2) DEFAULT NULL COMMENT 'Velocidad de conteo en segundos ejecutada (1.0, 1.5, 2.0, 2.5, 3.0, 3.5, 4.0)' AFTER `peso`;
