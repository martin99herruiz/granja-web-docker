#!/bin/bash

# Directorio base
BASE_DIR="P3-martinhdzruiz-certificados"

# Subdirectorios
ROOT_CA_DIR="$BASE_DIR/rootCA"
SUB_CA_DIR="$BASE_DIR/subCA"
SERVER_DIR="$BASE_DIR/server"

# Crear subdirectorios si no existen
mkdir -p "$ROOT_CA_DIR" "$SUB_CA_DIR" "$SERVER_DIR"

# DN sin acentos
DN_CA="/C=ES/ST=Granada/L=Granada/O=SWAP/CN=MartinHernandezRuiz"
DN_SUBCA="/C=ES/ST=Granada/L=Granada/O=SWAP/CN=MartinHernandezRuiz SubCA"
DN_SERVER="/C=ES/ST=Granada/L=Granada/O=SWAP/CN=MartinHernandezRuiz WebServer"

echo "=== Paso 1: Crear la CA raíz ==="
openssl genrsa -out "$ROOT_CA_DIR/rootCA.key" 4096
openssl req -x509 -new -nodes -key "$ROOT_CA_DIR/rootCA.key" \
    -sha256 -days 3650 -out "$ROOT_CA_DIR/rootCA.pem" \
    -subj "$DN_CA"

echo "=== Paso 2: Crear la CA intermedia (subCA) con extensiones ==="
openssl genrsa -out "$SUB_CA_DIR/subCA.key" 4096
openssl req -new -key "$SUB_CA_DIR/subCA.key" -out "$SUB_CA_DIR/subCA.csr" \
    -subj "$DN_SUBCA"

openssl x509 -req -in "$SUB_CA_DIR/subCA.csr" \
    -CA "$ROOT_CA_DIR/rootCA.pem" -CAkey "$ROOT_CA_DIR/rootCA.key" \
    -CAcreateserial -out "$SUB_CA_DIR/subCA.pem" -days 1825 -sha256 \
    -extfile subca_ext.cnf

echo "=== Paso 3: Crear certificado del servidor firmado por la subCA ==="
openssl genrsa -out "$SERVER_DIR/server.key" 2048
openssl req -new -key "$SERVER_DIR/server.key" -out "$SERVER_DIR/server.csr" \
    -subj "$DN_SERVER"
openssl x509 -req -in "$SERVER_DIR/server.csr" \
    -CA "$SUB_CA_DIR/subCA.pem" -CAkey "$SUB_CA_DIR/subCA.key" \
    -CAcreateserial -out "$SERVER_DIR/server.crt" -days 825 -sha256

echo "=== Paso 4: Verificar cadena de confianza ==="
cat "$SUB_CA_DIR/subCA.pem" "$ROOT_CA_DIR/rootCA.pem" > "$BASE_DIR/full_chain.pem"
openssl verify -CAfile "$BASE_DIR/full_chain.pem" "$SERVER_DIR/server.crt"

echo "✅ Certificados corregidos y validados correctamente."
