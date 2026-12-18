-- ==============================================================================
-- Migración GIM360: Registro de Máquina de Curl Femoral Tumbado Prono
-- (Active Life Prone Leg Curl Machine - EQ-064), Video Demostrativo GymUTLVTE.mp4
-- y 8 Ejercicios con Animaciones WebP Biomecánicas
-- ==============================================================================

START TRANSACTION;

-- 1. Incorporar la Máquina de Curl Femoral Tumbado Prono (Prone Leg Curl Machine) en `equipo`
INSERT INTO `equipo` (
  `codigo`, `nombre`, `imagen`, `video`, `id_tipo`, `id_marca`, `modelo`,
  `numero_serie`, `descripcion`, `id_ubicacion`, `fecha_adquisicion`,
  `valor_adquisicion`, `id_estado`, `iddisponibilidadequipo`, `activo`, `observaciones`, `fecha_registro`
)
SELECT 'EQ-064',
       'Máquina de Curl Femoral Tumbado Prono (Prone Leg Curl Machine)',
       'prone_leg_curl_machine.webp',
       'https://educaysoft.org/gim360/repositorio/videos/GymUTLVTE.mp4',
       2, 9, 'Active Life Prone Leg Curl Selectorized',
       NULL,
       'Máquina selectorizada comercial de curl femoral tumbado en decúbito prono (Prone Leg Curl Machine) marca Active Life. Incorpora banco ergonómico angulado en V para óptima alineación lumbopélvica, soporte pectoral y de antebrazos con doble maneral frontal de estabilidad, leva ajustable de rango de movimiento (ROM), rodillo tibial/maleolar acolchado y torre carenada de placas de peso para el aislamiento biomecánico de los isquiotibiales.',
       2, '2026-12-16', 1150.00, 1, 1, 1,
       'Máquina comercial Active Life Prone Leg Curl (Gym UTLVTE) con video demostrativo real (GymUTLVTE.mp4) y 8 ejercicios animados en formato WebP.',
       NOW()
WHERE NOT EXISTS (
  SELECT 1 FROM `equipo` WHERE `codigo` = 'EQ-064' OR `imagen` = 'prone_leg_curl_machine.webp'
);

UPDATE `equipo`
SET `nombre` = 'Máquina de Curl Femoral Tumbado Prono (Prone Leg Curl Machine)',
    `imagen` = 'prone_leg_curl_machine.webp',
    `video`  = 'https://educaysoft.org/gim360/repositorio/videos/GymUTLVTE.mp4',
    `id_marca` = 9,
    `modelo` = 'Active Life Prone Leg Curl Selectorized'
WHERE `codigo` = 'EQ-064' OR `imagen` = 'prone_leg_curl_machine.webp';

SET @idequipo_prone = (SELECT `idequipo` FROM `equipo` WHERE `codigo` = 'EQ-064' OR `imagen` = 'prone_leg_curl_machine.webp' LIMIT 1);

-- ==============================================================================
-- 2. Registrar los 8 Ejercicios de la Máquina Prone Leg Curl en `ejercicio`
-- ==============================================================================

-- Ejercicio 1: Demostración Real en Video (GymUTLVTE.mp4)
INSERT INTO `ejercicio` (`nombreespanol`, `nombreingles`, `descripcion`, `urlvideo`, `imagen`, `idtrenmuscular`)
SELECT 'Curl Femoral Tumbado Prono en Máquina (Demostración Real en Video)',
       'Prone Leg Curl Machine (Live Video Demonstration)',
       'Demostración técnica real en gimnasio del ajuste postural, selección de carga y ejecución controlada en la Máquina de Curl Femoral Tumbado Prono (Active Life Prone Leg Curl).

Instrucciones de ejecución:
1. Selecciona una carga adecuada en la torre selectorizada y ajusta el rodillo posterior justo por encima de los talones (sobre el tendón de Aquiles).
2. Recuéstate boca abajo (decúbito prono) apoyando antebrazos, pecho y muslos sobre el banco angulado en V, alineando las rodillas exactamente con el eje de pivote de la leva.
3. Sujeta firmemente los manerales frontales manteniendo la pelvis presionada contra la almohadilla.
4. Flexiona las rodillas elevando el rodillo hacia la cara posterior de los muslos mediante la contracción de los isquiotibiales.
5. Realiza una breve pausa isométrica arriba y desciende el peso de forma controlada sin golpear las placas.',
       'https://educaysoft.org/gim360/repositorio/videos/GymUTLVTE.mp4',
       '01_prone_leg_curl_video_real.webp',
       2
WHERE NOT EXISTS (
  SELECT 1 FROM `ejercicio` WHERE `imagen` = '01_prone_leg_curl_video_real.webp'
);

-- Ejercicio 2: Curl Femoral Tumbado Prono Bilateral
INSERT INTO `ejercicio` (`nombreespanol`, `nombreingles`, `descripcion`, `urlvideo`, `imagen`, `idtrenmuscular`)
SELECT 'Curl Femoral Tumbado Prono Bilateral',
       'Bilateral Prone Leg Curl',
       'Ejercicio fundamental de aislamiento bilateral para el complejo isquiotibial (bíceps femoral, semitendinoso y semimembranoso) con sinergia del gastrocnemio en banco angulado prono.

Instrucciones de ejecución:
1. Acuéstate en decúbito prono sobre el banco en V con las rodillas libres justo en el borde del eje mecánico y el rodillo apoyado en la parte distal posterior de las piernas.
2. Mantén los tobillos en dorsiflexión activa (~90°, puntas hacia las espinillas) y sujeta las empuñaduras delanteras.
3. Flexiona ambas rodillas simultáneamente llevando los talones hacia los glúteos sin despegar la cadera del cojín.
4. Contrae con fuerza los isquiotibiales durante 1 segundo en el punto de máxima flexión.
5. Extiende las rodillas lentamente (2-3 segundos) controlando la fase excéntrica hasta casi la extensión completa.',
       'https://educaysoft.org/gim360/repositorio/videos/GymUTLVTE.mp4',
       '02_curl_femoral_prono_bilateral.webp',
       2
WHERE NOT EXISTS (
  SELECT 1 FROM `ejercicio` WHERE `imagen` = '02_curl_femoral_prono_bilateral.webp'
);

-- Ejercicio 3: Curl Femoral Tumbado Prono Unilateral (A Una Pierna)
INSERT INTO `ejercicio` (`nombreespanol`, `nombreingles`, `descripcion`, `urlvideo`, `imagen`, `idtrenmuscular`)
SELECT 'Curl Femoral Tumbado Prono Unilateral (A Una Pierna)',
       'Single-Leg Prone Leg Curl',
       'Variante unilateral de aislamiento en máquina de curl femoral prono diseñada para corregir desequilibrios de fuerza entre extremidades y optimizar el reclutamiento neuromuscular individual de cada isquiotibial.

Instrucciones de ejecución:
1. Selecciona aproximadamente el 40-50% de tu carga bilateral habitual en la torre de placas.
2. Colócate boca abajo sujetando los manerales y posiciona únicamente el tobillo de la pierna activa debajo del rodillo, dejando la pierna opuesta relajada y extendida fuera o debajo del brazo libre.
3. Flexiona la rodilla activa en todo su rango fisiológico evitando rotar o levantar la pelvis.
4. Mantén 1 segundo de contracción máxima arriba y desciende bajo estricto control excéntrico.
5. Completa las repeticiones prescritas y repite con la pierna contraria.',
       'https://educaysoft.org/gim360/repositorio/videos/GymUTLVTE.mp4',
       '03_curl_femoral_prono_unilateral.webp',
       2
WHERE NOT EXISTS (
  SELECT 1 FROM `ejercicio` WHERE `imagen` = '03_curl_femoral_prono_unilateral.webp'
);

-- Ejercicio 4: Curl Femoral Tumbado Prono Alternado
INSERT INTO `ejercicio` (`nombreespanol`, `nombreingles`, `descripcion`, `urlvideo`, `imagen`, `idtrenmuscular`)
SELECT 'Curl Femoral Tumbado Prono Alternado',
       'Alternating Prone Leg Curl',
       'Ejecución dinámica alternando pierna derecha e izquierda en cada repetición sobre la máquina de curl femoral prono, manteniendo estabilidad lumbopélvica continua y alto tiempo bajo tensión.

Instrucciones de ejecución:
1. Ajusta una carga moderada y coloca ambos tobillos bajo el rodillo acolchado mientras estabilizas el tronco con los antebrazos y manerales.
2. Flexiona la pierna derecha llevando el rodillo hasta la contracción máxima mientras la pierna izquierda permanece extendida y estable.
3. Desciende la pierna derecha de forma controlada hasta la posición inicial e inmediatamente inicia la flexión con la pierna izquierda.
4. Continúa alternando de forma fluida evitando cualquier balanceo lateral de cadera.',
       'https://educaysoft.org/gim360/repositorio/videos/GymUTLVTE.mp4',
       '04_curl_femoral_prono_alternado.webp',
       2
WHERE NOT EXISTS (
  SELECT 1 FROM `ejercicio` WHERE `imagen` = '04_curl_femoral_prono_alternado.webp'
);

-- Ejercicio 5: Curl Femoral Tumbado Prono en Flexión Plantar (Puntas Extendidas)
INSERT INTO `ejercicio` (`nombreespanol`, `nombreingles`, `descripcion`, `urlvideo`, `imagen`, `idtrenmuscular`)
SELECT 'Curl Femoral Tumbado Prono en Flexión Plantar (Puntas Extendidas)',
       'Plantarflexed Prone Leg Curl (Pointed Toes)',
       'Variante biomecánica avanzada de curl femoral prono con tobillos en flexión plantar. Al mantener las puntas de los pies extendidas, el gastrocnemio entra en insuficiencia activa, reduciendo su contribución como flexor de rodilla y aislando de forma pura los isquiotibiales.

Instrucciones de ejecución:
1. Reduce la carga entre un 15-25% respecto al curl bilateral con dorsiflexión, ya que los gemelos no asistirán en el movimiento.
2. Acuéstate en el banco prono en V, sujeta los manerales y extiende las puntas de ambos pies (flexión plantar sostenida).
3. Conservando las puntas extendidas durante todo el recorrido, flexiona las rodillas concentrando el 100% de la tracción en los isquiotibiales.
4. Sostén brevemente la contracción máxima sin acalambrar la pantorrilla y baja lentamente con control.',
       'https://educaysoft.org/gim360/repositorio/videos/GymUTLVTE.mp4',
       '05_curl_femoral_prono_flexion_plantar.webp',
       2
WHERE NOT EXISTS (
  SELECT 1 FROM `ejercicio` WHERE `imagen` = '05_curl_femoral_prono_flexion_plantar.webp'
);

-- Ejercicio 6: Curl Femoral Tumbado Prono Excéntrico 2/1
INSERT INTO `ejercicio` (`nombreespanol`, `nombreingles`, `descripcion`, `urlvideo`, `imagen`, `idtrenmuscular`)
SELECT 'Curl Femoral Tumbado Prono Excéntrico 2/1',
       '2-Up 1-Down Eccentric Prone Leg Curl',
       'Método especializado de sobrecarga excéntrica (subida bilateral con dos piernas y bajada unilateral con una sola pierna), ampliamente utilizado para hipertrofia miofibrilar, fortalecimiento tendinoso y prevención de lesiones isquiotibiales en velocistas y futbolistas.

Instrucciones de ejecución:
1. Selecciona una carga equivalente al 60-70% de tu peso bilateral habitual.
2. Eleva el rodillo enérgicamente pero con control utilizando AMBAS piernas hasta alcanzar la flexión máxima de rodilla.
3. En la posición superior, retira suavemente una pierna del rodillo dejando toda la carga sostenida por la pierna de trabajo.
4. Desciende el rodillo con esa única pierna durante 4 a 5 segundos resistiendo la bajada hasta la extensión casi completa.
5. Vuelve a colocar ambos pies para la siguiente subida bilateral y alterna o completa las repeticiones por lado.',
       'https://educaysoft.org/gim360/repositorio/videos/GymUTLVTE.mp4',
       '06_curl_femoral_prono_excentrico_2_1.webp',
       2
WHERE NOT EXISTS (
  SELECT 1 FROM `ejercicio` WHERE `imagen` = '06_curl_femoral_prono_excentrico_2_1.webp'
);

-- Ejercicio 7: Curl Femoral Tumbado Prono con Puntas hacia Afuera (Énfasis Bíceps Femoral)
INSERT INTO `ejercicio` (`nombreespanol`, `nombreingles`, `descripcion`, `urlvideo`, `imagen`, `idtrenmuscular`)
SELECT 'Curl Femoral Tumbado Prono con Puntas hacia Afuera (Énfasis Bíceps Femoral)',
       'Toes-Out Prone Leg Curl (Lateral Hamstring Emphasis)',
       'Variante bilateral con ligera rotación tibial externa (puntas de los pies orientadas ~20-30° hacia afuera) que alinea la línea de tracción con la porción lateral de los isquiotibiales, enfatizando las cabezas larga y corta del bíceps femoral.

Instrucciones de ejecución:
1. Acuéstate en posición prona sobre el banco angulado y apoya el tendón de Aquiles bajo el rodillo.
2. Realiza una rotación externa suave desde la tibia orientando las puntas de ambos pies unos 25° hacia afuera (talones ligeramente más juntos que las puntas) sin forzar la articulación de la rodilla.
3. Ejecuta la flexión completa manteniendo la orientación externa de los pies y la pelvis fija sobre el acolchado.
4. Pausa en la contracción máxima sintiendo la tensión en la cara externa posterior del muslo y retorna lentamente.',
       'https://educaysoft.org/gim360/repositorio/videos/GymUTLVTE.mp4',
       '07_curl_femoral_prono_puntas_afuera.webp',
       2
WHERE NOT EXISTS (
  SELECT 1 FROM `ejercicio` WHERE `imagen` = '07_curl_femoral_prono_puntas_afuera.webp'
);

-- Ejercicio 8: Curl Femoral Tumbado Prono con Puntas hacia Adentro (Énfasis Isquiotibial Medial)
INSERT INTO `ejercicio` (`nombreespanol`, `nombreingles`, `descripcion`, `urlvideo`, `imagen`, `idtrenmuscular`)
SELECT 'Curl Femoral Tumbado Prono con Puntas hacia Adentro (Énfasis Isquiotibial Medial)',
       'Toes-In Prone Leg Curl (Medial Hamstring Emphasis)',
       'Variante bilateral con ligera rotación tibial interna (puntas de los pies orientadas ~20-30° hacia adentro) que favorece la activación preferencial de la masa isquiotibial medial (semitendinoso y semimembranoso).

Instrucciones de ejecución:
1. Acuéstate boca abajo sobre la máquina Prone Leg Curl alineando las rodillas con el eje de giro.
2. Orienta suavemente las puntas de ambos pies unos 25° hacia adentro (rotación interna tibial moderada y cómoda).
3. Flexiona las rodillas elevando el rodillo hacia los glúteos sin elevar la cadera ni arquear la región lumbar.
4. Sostén 1 segundo la contracción máxima focalizando la cara interna posterior del muslo y desciende de manera controlada.',
       'https://educaysoft.org/gim360/repositorio/videos/GymUTLVTE.mp4',
       '08_curl_femoral_prono_puntas_adentro.webp',
       2
WHERE NOT EXISTS (
  SELECT 1 FROM `ejercicio` WHERE `imagen` = '08_curl_femoral_prono_puntas_adentro.webp'
);

-- Obtener IDs dinámicos de los 8 ejercicios (compatible con auto_increment local y educaysoft.org)
SET @id_plc_1 = (SELECT `idejercicio` FROM `ejercicio` WHERE `imagen` = '01_prone_leg_curl_video_real.webp' LIMIT 1);
SET @id_plc_2 = (SELECT `idejercicio` FROM `ejercicio` WHERE `imagen` = '02_curl_femoral_prono_bilateral.webp' LIMIT 1);
SET @id_plc_3 = (SELECT `idejercicio` FROM `ejercicio` WHERE `imagen` = '03_curl_femoral_prono_unilateral.webp' LIMIT 1);
SET @id_plc_4 = (SELECT `idejercicio` FROM `ejercicio` WHERE `imagen` = '04_curl_femoral_prono_alternado.webp' LIMIT 1);
SET @id_plc_5 = (SELECT `idejercicio` FROM `ejercicio` WHERE `imagen` = '05_curl_femoral_prono_flexion_plantar.webp' LIMIT 1);
SET @id_plc_6 = (SELECT `idejercicio` FROM `ejercicio` WHERE `imagen` = '06_curl_femoral_prono_excentrico_2_1.webp' LIMIT 1);
SET @id_plc_7 = (SELECT `idejercicio` FROM `ejercicio` WHERE `imagen` = '07_curl_femoral_prono_puntas_afuera.webp' LIMIT 1);
SET @id_plc_8 = (SELECT `idejercicio` FROM `ejercicio` WHERE `imagen` = '08_curl_femoral_prono_puntas_adentro.webp' LIMIT 1);

-- ==============================================================================
-- 3. Vincular los 8 Ejercicios a la Máquina EQ-064 en `ejercicioequipo`
-- ==============================================================================
INSERT INTO `ejercicioequipo` (`idejercicio`, `idequipo`)
SELECT @id_plc_1, @idequipo_prone WHERE @id_plc_1 IS NOT NULL AND @idequipo_prone IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `ejercicioequipo` WHERE `idejercicio` = @id_plc_1 AND `idequipo` = @idequipo_prone);

INSERT INTO `ejercicioequipo` (`idejercicio`, `idequipo`)
SELECT @id_plc_2, @idequipo_prone WHERE @id_plc_2 IS NOT NULL AND @idequipo_prone IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `ejercicioequipo` WHERE `idejercicio` = @id_plc_2 AND `idequipo` = @idequipo_prone);

INSERT INTO `ejercicioequipo` (`idejercicio`, `idequipo`)
SELECT @id_plc_3, @idequipo_prone WHERE @id_plc_3 IS NOT NULL AND @idequipo_prone IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `ejercicioequipo` WHERE `idejercicio` = @id_plc_3 AND `idequipo` = @idequipo_prone);

INSERT INTO `ejercicioequipo` (`idejercicio`, `idequipo`)
SELECT @id_plc_4, @idequipo_prone WHERE @id_plc_4 IS NOT NULL AND @idequipo_prone IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `ejercicioequipo` WHERE `idejercicio` = @id_plc_4 AND `idequipo` = @idequipo_prone);

INSERT INTO `ejercicioequipo` (`idejercicio`, `idequipo`)
SELECT @id_plc_5, @idequipo_prone WHERE @id_plc_5 IS NOT NULL AND @idequipo_prone IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `ejercicioequipo` WHERE `idejercicio` = @id_plc_5 AND `idequipo` = @idequipo_prone);

INSERT INTO `ejercicioequipo` (`idejercicio`, `idequipo`)
SELECT @id_plc_6, @idequipo_prone WHERE @id_plc_6 IS NOT NULL AND @idequipo_prone IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `ejercicioequipo` WHERE `idejercicio` = @id_plc_6 AND `idequipo` = @idequipo_prone);

INSERT INTO `ejercicioequipo` (`idejercicio`, `idequipo`)
SELECT @id_plc_7, @idequipo_prone WHERE @id_plc_7 IS NOT NULL AND @idequipo_prone IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `ejercicioequipo` WHERE `idejercicio` = @id_plc_7 AND `idequipo` = @idequipo_prone);

INSERT INTO `ejercicioequipo` (`idejercicio`, `idequipo`)
SELECT @id_plc_8, @idequipo_prone WHERE @id_plc_8 IS NOT NULL AND @idequipo_prone IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `ejercicioequipo` WHERE `idejercicio` = @id_plc_8 AND `idequipo` = @idequipo_prone);

-- ==============================================================================
-- 4. Vincular Músculos al Equipo EQ-064 en `equipomusculo`
-- 18: Isquiotibiales, 15: Gastrocnemio (Gemelos), 16: Glúteo Mayor,
-- 24: Sóleo, 2: Aductores, 11: Erector Espinal
-- ==============================================================================
INSERT INTO `equipomusculo` (`idequipo`, `idmusculo`)
SELECT @idequipo_prone, 18 WHERE @idequipo_prone IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `equipomusculo` WHERE `idequipo` = @idequipo_prone AND `idmusculo` = 18);

INSERT INTO `equipomusculo` (`idequipo`, `idmusculo`)
SELECT @idequipo_prone, 15 WHERE @idequipo_prone IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `equipomusculo` WHERE `idequipo` = @idequipo_prone AND `idmusculo` = 15);

INSERT INTO `equipomusculo` (`idequipo`, `idmusculo`)
SELECT @idequipo_prone, 16 WHERE @idequipo_prone IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `equipomusculo` WHERE `idequipo` = @idequipo_prone AND `idmusculo` = 16);

INSERT INTO `equipomusculo` (`idequipo`, `idmusculo`)
SELECT @idequipo_prone, 24 WHERE @idequipo_prone IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `equipomusculo` WHERE `idequipo` = @idequipo_prone AND `idmusculo` = 24);

INSERT INTO `equipomusculo` (`idequipo`, `idmusculo`)
SELECT @idequipo_prone, 2 WHERE @idequipo_prone IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `equipomusculo` WHERE `idequipo` = @idequipo_prone AND `idmusculo` = 2);

INSERT INTO `equipomusculo` (`idequipo`, `idmusculo`)
SELECT @idequipo_prone, 11 WHERE @idequipo_prone IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `equipomusculo` WHERE `idequipo` = @idequipo_prone AND `idmusculo` = 11);

-- ==============================================================================
-- 5. Vincular Músculos a cada uno de los 8 Ejercicios en `musculoejercicio`
-- ==============================================================================

-- Ejercicio 1 (Demostración Real): Isquiotibiales (18), Gastrocnemio (15), Glúteo Mayor (16), Sóleo (24)
INSERT INTO `musculoejercicio` (`idejercicio`, `idmusculo`)
SELECT @id_plc_1, 18 WHERE @id_plc_1 IS NOT NULL AND NOT EXISTS (SELECT 1 FROM `musculoejercicio` WHERE `idejercicio` = @id_plc_1 AND `idmusculo` = 18);
INSERT INTO `musculoejercicio` (`idejercicio`, `idmusculo`)
SELECT @id_plc_1, 15 WHERE @id_plc_1 IS NOT NULL AND NOT EXISTS (SELECT 1 FROM `musculoejercicio` WHERE `idejercicio` = @id_plc_1 AND `idmusculo` = 15);
INSERT INTO `musculoejercicio` (`idejercicio`, `idmusculo`)
SELECT @id_plc_1, 16 WHERE @id_plc_1 IS NOT NULL AND NOT EXISTS (SELECT 1 FROM `musculoejercicio` WHERE `idejercicio` = @id_plc_1 AND `idmusculo` = 16);
INSERT INTO `musculoejercicio` (`idejercicio`, `idmusculo`)
SELECT @id_plc_1, 24 WHERE @id_plc_1 IS NOT NULL AND NOT EXISTS (SELECT 1 FROM `musculoejercicio` WHERE `idejercicio` = @id_plc_1 AND `idmusculo` = 24);

-- Ejercicio 2 (Bilateral): Isquiotibiales (18), Gastrocnemio (15), Glúteo Mayor (16)
INSERT INTO `musculoejercicio` (`idejercicio`, `idmusculo`)
SELECT @id_plc_2, 18 WHERE @id_plc_2 IS NOT NULL AND NOT EXISTS (SELECT 1 FROM `musculoejercicio` WHERE `idejercicio` = @id_plc_2 AND `idmusculo` = 18);
INSERT INTO `musculoejercicio` (`idejercicio`, `idmusculo`)
SELECT @id_plc_2, 15 WHERE @id_plc_2 IS NOT NULL AND NOT EXISTS (SELECT 1 FROM `musculoejercicio` WHERE `idejercicio` = @id_plc_2 AND `idmusculo` = 15);
INSERT INTO `musculoejercicio` (`idejercicio`, `idmusculo`)
SELECT @id_plc_2, 16 WHERE @id_plc_2 IS NOT NULL AND NOT EXISTS (SELECT 1 FROM `musculoejercicio` WHERE `idejercicio` = @id_plc_2 AND `idmusculo` = 16);

-- Ejercicio 3 (Unilateral): Isquiotibiales (18), Gastrocnemio (15), Glúteo Mayor (16)
INSERT INTO `musculoejercicio` (`idejercicio`, `idmusculo`)
SELECT @id_plc_3, 18 WHERE @id_plc_3 IS NOT NULL AND NOT EXISTS (SELECT 1 FROM `musculoejercicio` WHERE `idejercicio` = @id_plc_3 AND `idmusculo` = 18);
INSERT INTO `musculoejercicio` (`idejercicio`, `idmusculo`)
SELECT @id_plc_3, 15 WHERE @id_plc_3 IS NOT NULL AND NOT EXISTS (SELECT 1 FROM `musculoejercicio` WHERE `idejercicio` = @id_plc_3 AND `idmusculo` = 15);
INSERT INTO `musculoejercicio` (`idejercicio`, `idmusculo`)
SELECT @id_plc_3, 16 WHERE @id_plc_3 IS NOT NULL AND NOT EXISTS (SELECT 1 FROM `musculoejercicio` WHERE `idejercicio` = @id_plc_3 AND `idmusculo` = 16);

-- Ejercicio 4 (Alternado): Isquiotibiales (18), Gastrocnemio (15), Glúteo Mayor (16), Erector Espinal (11)
INSERT INTO `musculoejercicio` (`idejercicio`, `idmusculo`)
SELECT @id_plc_4, 18 WHERE @id_plc_4 IS NOT NULL AND NOT EXISTS (SELECT 1 FROM `musculoejercicio` WHERE `idejercicio` = @id_plc_4 AND `idmusculo` = 18);
INSERT INTO `musculoejercicio` (`idejercicio`, `idmusculo`)
SELECT @id_plc_4, 15 WHERE @id_plc_4 IS NOT NULL AND NOT EXISTS (SELECT 1 FROM `musculoejercicio` WHERE `idejercicio` = @id_plc_4 AND `idmusculo` = 15);
INSERT INTO `musculoejercicio` (`idejercicio`, `idmusculo`)
SELECT @id_plc_4, 16 WHERE @id_plc_4 IS NOT NULL AND NOT EXISTS (SELECT 1 FROM `musculoejercicio` WHERE `idejercicio` = @id_plc_4 AND `idmusculo` = 16);
INSERT INTO `musculoejercicio` (`idejercicio`, `idmusculo`)
SELECT @id_plc_4, 11 WHERE @id_plc_4 IS NOT NULL AND NOT EXISTS (SELECT 1 FROM `musculoejercicio` WHERE `idejercicio` = @id_plc_4 AND `idmusculo` = 11);

-- Ejercicio 5 (Flexión Plantar): Isquiotibiales (18), Glúteo Mayor (16)
INSERT INTO `musculoejercicio` (`idejercicio`, `idmusculo`)
SELECT @id_plc_5, 18 WHERE @id_plc_5 IS NOT NULL AND NOT EXISTS (SELECT 1 FROM `musculoejercicio` WHERE `idejercicio` = @id_plc_5 AND `idmusculo` = 18);
INSERT INTO `musculoejercicio` (`idejercicio`, `idmusculo`)
SELECT @id_plc_5, 16 WHERE @id_plc_5 IS NOT NULL AND NOT EXISTS (SELECT 1 FROM `musculoejercicio` WHERE `idejercicio` = @id_plc_5 AND `idmusculo` = 16);

-- Ejercicio 6 (Excéntrico 2/1): Isquiotibiales (18), Gastrocnemio (15), Glúteo Mayor (16), Sóleo (24)
INSERT INTO `musculoejercicio` (`idejercicio`, `idmusculo`)
SELECT @id_plc_6, 18 WHERE @id_plc_6 IS NOT NULL AND NOT EXISTS (SELECT 1 FROM `musculoejercicio` WHERE `idejercicio` = @id_plc_6 AND `idmusculo` = 18);
INSERT INTO `musculoejercicio` (`idejercicio`, `idmusculo`)
SELECT @id_plc_6, 15 WHERE @id_plc_6 IS NOT NULL AND NOT EXISTS (SELECT 1 FROM `musculoejercicio` WHERE `idejercicio` = @id_plc_6 AND `idmusculo` = 15);
INSERT INTO `musculoejercicio` (`idejercicio`, `idmusculo`)
SELECT @id_plc_6, 16 WHERE @id_plc_6 IS NOT NULL AND NOT EXISTS (SELECT 1 FROM `musculoejercicio` WHERE `idejercicio` = @id_plc_6 AND `idmusculo` = 16);
INSERT INTO `musculoejercicio` (`idejercicio`, `idmusculo`)
SELECT @id_plc_6, 24 WHERE @id_plc_6 IS NOT NULL AND NOT EXISTS (SELECT 1 FROM `musculoejercicio` WHERE `idejercicio` = @id_plc_6 AND `idmusculo` = 24);

-- Ejercicio 7 (Puntas Afuera - Bíceps Femoral): Isquiotibiales (18), Gastrocnemio (15)
INSERT INTO `musculoejercicio` (`idejercicio`, `idmusculo`)
SELECT @id_plc_7, 18 WHERE @id_plc_7 IS NOT NULL AND NOT EXISTS (SELECT 1 FROM `musculoejercicio` WHERE `idejercicio` = @id_plc_7 AND `idmusculo` = 18);
INSERT INTO `musculoejercicio` (`idejercicio`, `idmusculo`)
SELECT @id_plc_7, 15 WHERE @id_plc_7 IS NOT NULL AND NOT EXISTS (SELECT 1 FROM `musculoejercicio` WHERE `idejercicio` = @id_plc_7 AND `idmusculo` = 15);

-- Ejercicio 8 (Puntas Adentro - Semitendinoso/Semimembranoso): Isquiotibiales (18), Gastrocnemio (15), Aductores (2)
INSERT INTO `musculoejercicio` (`idejercicio`, `idmusculo`)
SELECT @id_plc_8, 18 WHERE @id_plc_8 IS NOT NULL AND NOT EXISTS (SELECT 1 FROM `musculoejercicio` WHERE `idejercicio` = @id_plc_8 AND `idmusculo` = 18);
INSERT INTO `musculoejercicio` (`idejercicio`, `idmusculo`)
SELECT @id_plc_8, 15 WHERE @id_plc_8 IS NOT NULL AND NOT EXISTS (SELECT 1 FROM `musculoejercicio` WHERE `idejercicio` = @id_plc_8 AND `idmusculo` = 15);
INSERT INTO `musculoejercicio` (`idejercicio`, `idmusculo`)
SELECT @id_plc_8, 2 WHERE @id_plc_8 IS NOT NULL AND NOT EXISTS (SELECT 1 FROM `musculoejercicio` WHERE `idejercicio` = @id_plc_8 AND `idmusculo` = 2);

COMMIT;
