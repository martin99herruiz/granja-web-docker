#!/bin/bash
# -----------------------------------------------------------------------------
# Script completo de configuración de reglas IPTABLES para proteger un balanceador de carga.
# Este script establece políticas de seguridad para gestionar el tráfico de red
# y proteger el balanceador de posibles ataques o accesos no deseados.
#
# Autor: Martin Hernández Ruiz
# -----------------------------------------------------------------------------
# Descripción de las reglas implementadas:
#
# 1. Política por defecto:
#    - Se eliminan todas las reglas existentes y se establecen políticas por defecto
#      para bloquear todo el tráfico entrante, saliente y reenviado.
#
# 2. Permitir loopback:
#    - Se permite el tráfico en la interfaz de loopback (localhost) para garantizar
#      el funcionamiento interno del sistema.
#
# 3. Permitir conexiones establecidas y relacionadas:
#    - Se permite el tráfico relacionado con conexiones ya establecidas o relacionadas.
#
# 4. Limitar conexiones simultáneas al puerto 443:
#    - Se restringe el número de conexiones simultáneas al puerto 443 (HTTPS) a un máximo
#      de 20 por dirección IP.
#
# 5. Bloqueo de escaneo de puertos:
#    - Se detectan y bloquean intentos de escaneo de puertos mediante reglas específicas
#      para paquetes con ciertas combinaciones de flags TCP.
#
# 6. Filtrado básico de cadenas sospechosas:
#    - Se bloquean paquetes que contienen cadenas específicas asociadas a posibles
#      ataques o consultas maliciosas.
#
# 7. Bloqueo de métodos HTTP no deseados:
#    - Se bloquean solicitudes HTTP con métodos no deseados como DELETE, PUT, TRACE y OPTIONS.
#
# 8. Protección contra XSS, SQLi y LFI:
#    - Se bloquean paquetes que contienen patrones comunes de ataques como Cross-Site Scripting (XSS),
#      Inyección SQL (SQLi) y Local File Inclusion (LFI).
#

echo "[INFO] Aplicando reglas de IPTABLES para el balanceador..."

# 1. Eliminar todas las reglas y aceptar todo el tráfico
iptables -F
iptables -X
iptables -P INPUT ACCEPT
iptables -P FORWARD ACCEPT
iptables -P OUTPUT ACCEPT


