<?php
// Copia este archivo como conexion.php y pon tus datos reales.
// conexion.php está en .gitignore: NUNCA lo subas al repositorio.
error_reporting(E_ALL);
ini_set('display_errors', 0);          // en producción no mostrar errores al usuario

$servername = 'localhost';             // Servidor MySQL
$username   = 'TU_USUARIO';            // Usuario de MySQL
$password   = 'TU_CONTRASENA';         // Contraseña de MySQL
$database   = 'TU_BASE_DE_DATOS';      // Nombre de la base de datos

// Ruta del archivo de logs
$log_file = __DIR__ . '/conexion.log';

// Función para registrar logs
function log_message($message, $file) {
    error_log(date('[Y-m-d H:i:s] ') . $message . "\n", 3, $file);
}

// Crear la conexión
$conn = new mysqli($servername, $username, $password, $database);

// Verificar la conexión
if ($conn->connect_error) {
    $error_message = 'Error de conexión: ' . $conn->connect_error;
    log_message($error_message, $log_file);
    die(json_encode(array("status" => "error", "message" => "No se pudo conectar a la base de datos")));
}
?>
