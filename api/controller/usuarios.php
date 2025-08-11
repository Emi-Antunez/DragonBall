<?php
require_once __DIR__ . '/../model/usuario.php';
session_start();

function Login($username, $password) {
    $user = buscarUsuarioPorUsername($username);
    if ($user && password_verify($password, $user['password'])) {
        $_SESSION['user_id'] = $user['id'];
        $_SESSION['username'] = $user['username'];
        echo json_encode([
            "success" => true,
            "message" => "🚀 ¡Bienvenido al Torneo!",
            "user" => [
                "id" => $user['id'],
                "username" => $user['username']
            ]
        ]);
    } else {
        echo json_encode([
            "success" => false,
            "error" => "Usuario o contraseña incorrectos"
        ]);
    }
}

function Logout() {
    session_start();
    session_unset();
    session_destroy();
    echo json_encode([
        "success" => true,
        "message" => "Sesión cerrada correctamente"
    ]);
}

// Puedes agregar más funciones como register, verificar, perfil, etc.
?>