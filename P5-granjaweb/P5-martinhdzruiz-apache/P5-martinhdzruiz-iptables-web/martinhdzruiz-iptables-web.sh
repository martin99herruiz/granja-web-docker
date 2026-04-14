#!/bin/bash
# Configuración de reglas de IPTABLES para el firewall - Práctica 4 SWAP
#
# Dirección IP del balanceador configurada en docker-compose
BALANCEADOR_IP="192.168.10.50"

# 1) Limpiar reglas existentes
iptables -F  # Elimina todas las reglas actuales
iptables -X  # Borra todas las cadenas personalizadas

# 2) Establecer política por defecto: bloquear todo el tráfico
iptables -P INPUT ACCEPT    # Bloquear tráfico entrante
iptables -P FORWARD ACCEPT  # Bloquear tráfico reenviado
iptables -P OUTPUT ACCEPT   # Bloquear tráfico saliente

