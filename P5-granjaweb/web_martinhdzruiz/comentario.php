<?php
session_start();

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    http_response_code(405); // Method Not Allowed
    echo "🚫 Esta página solo acepta POST.";
    exit;
}

if (!isset($_SESSION['usuario'])) {
    http_response_code(403); // Forbidden
    echo "🔒 Debes iniciar sesión para comentar.";
    exit;
}

// Validación básica
$sala_id = $_POST['sala_id'] ?? null;
$comentario = $_POST['comentario'] ?? '';

if (!$sala_id || trim($comentario) === '') {
    http_response_code(400); // Bad Request
    echo "❗ Falta sala_id o comentario.";
    exit;
}

// Aquí normalmente guardarías en la base de datos
echo "✅ Comentario recibido para sala $sala_id: " . htmlspecialchars($comentario);
