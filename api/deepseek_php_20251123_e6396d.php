<?php
header("Content-Type: application/json");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: GET, POST, PUT, DELETE");
header("Access-Control-Allow-Headers: Content-Type");

// Simulación de API - En producción conectarías con la base de datos real
$response = [
    'success' => true,
    'message' => 'API de Nova Market funcionando',
    'timestamp' => date('Y-m-d H:i:s')
];

echo json_encode($response);
?>