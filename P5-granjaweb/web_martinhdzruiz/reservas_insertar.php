<?php
session_start();

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $sala = $_POST['sala_id'] ?? '';
    $motivo = $_POST['motivo'] ?? '';
    $hora = $_POST['hora_inicio'] . " - " . $_POST['hora_fin'];

    echo "Reserva registrada para la sala $sala ($hora): $motivo";
} else {
    echo "Acceso no permitido.";
}
?>
