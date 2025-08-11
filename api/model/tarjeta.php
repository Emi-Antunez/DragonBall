<?php

require_once __DIR__ . '/../conexion.php';

function obtenerTodasLasTarjetas() {
    global $conn;
    $result = $conn->query("SELECT * FROM tarjetas");
    $tarjetas = [];
    while ($row = $result->fetch_assoc()) {
        $tarjetas[] = $row;
    }
    return $tarjetas;
}

function obtenerTarjetasPorUsuario($user_id) {
    global $conn;
    $stmt = $conn->prepare("SELECT t.* FROM tarjetas t INNER JOIN usuario_tarjeta ut ON t.id = ut.tarjeta_id WHERE ut.usuario_id = ?");
    $stmt->bind_param("i", $user_id);
    $stmt->execute();
    $result = $stmt->get_result();
    $tarjetas = [];
    while ($row = $result->fetch_assoc()) {
        $tarjetas[] = $row;
    }
    return $tarjetas;
}
?>