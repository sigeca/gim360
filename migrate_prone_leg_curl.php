<?php
/**
 * Script de migración idempotente local / servidor nube (educaysoft.org) para Gim360:
 * Incorpora Máquina de Curl Femoral Tumbado Prono (Prone Leg Curl Machine - EQ-064),
 * video demostrativo GymUTLVTE.mp4 y 8 ejercicios con animaciones WebP y músculos.
 */

$envFiles = [
    __DIR__ . '/.env',
    dirname(__DIR__) . '/.env',
    dirname(__DIR__, 2) . '/.env',
];

$envFile = null;
foreach ($envFiles as $ef) {
    if (file_exists($ef)) {
        $envFile = $ef;
        break;
    }
}

$dbHost = 'localhost';
$dbUser = 'root';
$dbPass = 'PIWIIB1234';
$dbName = 'gim360';
$dbPort = 3306;

if ($envFile && file_exists($envFile)) {
    $lines = file($envFile, FILE_IGNORE_NEW_LINES | FILE_SKIP_EMPTY_LINES);
    foreach ($lines as $line) {
        $line = trim($line);
        if (strpos($line, '#') === 0) continue;
        if (preg_match('/^database\.default\.hostname\s*=\s*(.+)$/i', $line, $m)) $dbHost = trim($m[1], " '\"");
        if (preg_match('/^database\.default\.database\s*=\s*(.+)$/i', $line, $m)) $dbName = trim($m[1], " '\"");
        if (preg_match('/^database\.default\.username\s*=\s*(.+)$/i', $line, $m)) $dbUser = trim($m[1], " '\"");
        if (preg_match('/^database\.default\.password\s*=\s*(.+)$/i', $line, $m)) $dbPass = trim($m[1], " '\"");
        if (preg_match('/^database\.default\.port\s*=\s*(.+)$/i', $line, $m)) $dbPort = (int)trim($m[1], " '\"");
    }
}

$isCli = (php_sapi_name() === 'cli');
function out($msg, $isCli) {
    echo $isCli ? strip_tags($msg) . PHP_EOL : $msg . '<br>';
}

try {
    out("==> Conectando a MySQL en {$dbHost}:{$dbPort} [BD: {$dbName}]...", $isCli);
    $mysqli = new mysqli($dbHost, $dbUser, $dbPass, $dbName, $dbPort);
    if ($mysqli->connect_error) {
        throw new Exception("Error de conexión: " . $mysqli->connect_error);
    }
    $mysqli->set_charset("utf8mb4");

    $sqlFile = file_exists(__DIR__ . '/database_migration_prone_leg_curl.sql')
        ? __DIR__ . '/database_migration_prone_leg_curl.sql'
        : dirname(__DIR__) . '/database_migration_prone_leg_curl.sql';

    $sql = file_get_contents($sqlFile);
    if (!$mysqli->multi_query($sql)) {
        throw new Exception("Error SQL inicial: " . $mysqli->error);
    }
    do {
        if ($res = $mysqli->store_result()) {
            $res->free();
        }
        if ($mysqli->errno) {
            throw new Exception("Error durante sentencia SQL: " . $mysqli->error);
        }
    } while ($mysqli->more_results() && $mysqli->next_result());

    $resEq = $mysqli->query("SELECT idequipo, codigo, nombre, imagen, video, modelo FROM equipo WHERE codigo = 'EQ-064'");
    $eq = $resEq ? $resEq->fetch_assoc() : null;
    if (!$eq) {
        throw new Exception("No se encontró el registro EQ-064 tras la migración.");
    }
    out("✔ Máquina registrada: #{$eq['idequipo']} [{$eq['codigo']}] {$eq['nombre']}", $isCli);
    out("  Imagen: {$eq['imagen']} | Video: {$eq['video']}", $isCli);

    $idEq = (int)$eq['idequipo'];
    $resEj = $mysqli->query("
        SELECT e.idejercicio, e.nombreespanol, e.nombreingles, e.imagen
        FROM ejercicioequipo ee
        JOIN ejercicio e ON e.idejercicio = ee.idejercicio
        WHERE ee.idequipo = {$idEq}
        ORDER BY e.idejercicio ASC
    ");
    out("✔ Ejercicios vinculados (" . ($resEj ? $resEj->num_rows : 0) . "):", $isCli);
    while ($resEj && ($row = $resEj->fetch_assoc())) {
        out("  - #{$row['idejercicio']}: {$row['nombreespanol']} / {$row['nombreingles']} [{$row['imagen']}]", $isCli);
    }

    $mysqli->close();
    out("¡MIGRACIÓN PRONE LEG CURL (EQ-064) COMPLETADA CON ÉXITO!", $isCli);
} catch (Throwable $e) {
    out("ERROR: " . $e->getMessage(), $isCli);
    if ($isCli) exit(1);
}
