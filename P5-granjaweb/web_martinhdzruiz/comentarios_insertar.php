<?php
session_start();

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $sala_id = $_POST['sala_id'] ?? '';
    $comentario = $_POST['comentario'] ?? '';

    echo "Comentario para sala $sala_id recibido: $comentario";
} else {
    echo "Solo se permiten comentarios por POST.";
}
?>
