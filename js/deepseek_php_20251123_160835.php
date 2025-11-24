<?php
header("Content-Type: application/json");
header("Access-Control-Allow-Origin: *");

$response = [
    'success' => true,
    'message' => 'Sistema de usuarios funcionando',
    'timestamp' => date('Y-m-d H:i:s')
];

echo json_encode($response);
?>