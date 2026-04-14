<?php
session_start();

// Si viene por POST, intentamos "iniciar sesión"
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $usuario = $_POST['usuario'] ?? '';
    $clave = $_POST['clave'] ?? '';

    // Simulación: cualquier usuario/clave son aceptados
    if (!empty($usuario) && !empty($clave)) {
        $_SESSION['usuario'] = $usuario;
        echo "<h1>Bienvenido, $usuario</h1>";
        echo "<a href='logout.php'>Cerrar sesión</a>";
    } else {
        echo "Credenciales inválidas";
    }

// Si es GET, mostramos un formulario HTML simulado (para que Locust pueda parsear CSRF si lo necesitas)
} else {
    echo <<<HTML
    <form method='POST'>
        <input type='text' name='usuario' placeholder='Usuario'><br>
        <input type='password' name='clave' placeholder='Clave'><br>
        <input type='hidden' name='csrf_token' value='dummy'>
        <input type='submit' value='Iniciar sesión'>
    </form>
    HTML;
}
?>
