<?php

require_once __DIR__ . '/../model/tarjeta.php';
session_start();

function obtenerTodasTarjetas() {
    $tarjetas = obtenerTodasLasTarjetas();
    echo json_encode([
        "success" => true,
        "tarjetas" => $tarjetas
    ]);
}

function obtenerMisTarjetas() {
    if (!isset($_SESSION['user_id'])) {
        echo json_encode([
            "success" => false,
            "error" => "🔒 Usted debe iniciar sesión para ver las tarjetas"
        ]);
        return;
    }
    $tarjetas = obtenerTarjetasPorUsuario($_SESSION['user_id']);
    echo json_encode([
        "success" => true,
        "tarjetas" => $tarjetas
    ]);
}
?>