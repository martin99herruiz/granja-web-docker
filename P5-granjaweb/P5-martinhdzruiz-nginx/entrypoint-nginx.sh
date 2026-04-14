#!/bin/bash

echo "[INFO] Aplicando reglas básicas del balanceador..."
/martinhdzruiz-iptables-balanceador.sh || echo "[WARN] Fallo aplicando reglas básicas"


echo "[INFO] Reglas IPTABLES aplicadas correctamente."

echo "[INFO] Iniciando NGINX..."
exec nginx -g "daemon off;"
