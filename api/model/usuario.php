<?php

require_once __DIR__ . '/../conexion.php';

function buscarUsuarioPorUsername($username) {
    global $conn;
    $stmt = $conn->prepare("SELECT id, username, password FROM usuarios WHERE username = ?");
    $stmt->bind_param("s", $username);
    $stmt->execute();
    $result = $stmt->get_result();
    return $result->fetch_assoc();
}

// Puedes agregar más funciones como crearUsuario, obtenerPerfil,