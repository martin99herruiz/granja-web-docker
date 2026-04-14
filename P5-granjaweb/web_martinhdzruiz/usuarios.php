<?php
session_start();

if (!isset($_SESSION['usuario'])) {
    echo "🔒 Debes iniciar sesión para ver esta página.";
    exit;
}

// Aquí podrías hacer una consulta a la base de datos y mostrar usuarios.
echo "<h1>Listado de usuarios (ficticio)</h1>";
echo "<ul>";
for ($i = 1; $i <= 5; $i++) {
    echo "<li>Usuario $i - usuario$i@example.com</li>";
}
echo "</ul>";
