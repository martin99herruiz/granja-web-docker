<?php
session_start();
echo "<h1>Listado de salas</h1>";
for ($i = 1; $i <= 10; $i++) {
    echo "<div>Sala #$i - Capacidad: " . (10 + $i) . "</div>";
}
?>
