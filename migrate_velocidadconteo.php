<?php
/**
 * Script de migración idempotente local / servidor nube (educaysoft.org) para Gim360:
 * Agrega el campo DECIMAL `velocidadconteo` en las tablas `planejerciciopersonalizado`
 * (y sus vistas `planpersonalizado` y `plan_ejercicio_personalizado`) y `ejecucionprograma`.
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

    $sqlFile = file_exists(__DIR__ . '/database_migration_velocidadconteo.sql')
        ? __DIR__ . '/database_migration_velocidadconteo.sql'
        : __DIR__ . '/app/Models/sql/database_migration_velocidadconteo.sql';

    if (!file_exists($sqlFile)) {
        throw new Exception("Archivo SQL no encontrado: {$sqlFile}");
    }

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

    // Verificar columnas creadas
    $checks = [
        'planejerciciopersonalizado',
        'planpersonalizado',
        'plan_ejercicio_personalizado',
        'ejecucionprograma',
    ];
    foreach ($checks as $tbl) {
        $res = $mysqli->query("SHOW COLUMNS FROM `{$tbl}` LIKE 'velocidadconteo'");
        $col = $res ? $res->fetch_assoc() : null;
        if (!$col) {
            throw new Exception("No se encontró la columna velocidadconteo en {$tbl}.");
        }
        out("✔ {$tbl}.velocidadconteo => {$col['Type']} (Null: {$col['Null']}, Default: " . ($col['Default'] ?? 'NULL') . ")", $isCli);
    }

    $mysqli->close();
    out("¡MIGRACIÓN VELOCIDADCONTEO COMPLETADA CON ÉXITO!", $isCli);
} catch (Throwable $e) {
    out("ERROR: " . $e->getMessage(), $isCli);
    if ($isCli) exit(1);
}
