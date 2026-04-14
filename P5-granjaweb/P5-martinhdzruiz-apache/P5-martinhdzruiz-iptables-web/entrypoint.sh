#!/bin/bash

echo "[INFO] Cambiando a iptables-legacy..."
update-alternatives --set iptables /usr/sbin/iptables-legacy

echo "[INFO] Ejecutando reglas IPTABLES..."
bash /martinhdzruiz-iptables-web.sh || echo "[WARN] Error al ejecutar reglas IPTABLES"
# Para balanceador usar: /martinhdzruiz-iptables-balanceador.sh

echo "[INFO] Iniciando el servicio del contenedor..."
exec "$@"
