# Granja web con Docker, Nginx y Apache

Proyecto académico orientado al despliegue de una arquitectura web distribuida mediante contenedores Docker.

## Descripción

Este proyecto implementa una granja web compuesta por varios servicios:

- Servidor Nginx como balanceador de carga
- Servidores Apache como backend
- Aplicación web desarrollada en PHP
- Configuración de HTTPS mediante certificados SSL
- Uso de iptables para control de tráfico

El objetivo es simular una infraestructura real de servicios web escalables.

## Tecnologías utilizadas

- Docker
- Docker Compose
- Nginx
- Apache
- PHP
- iptables
- SSL/TLS

## Estructura del proyecto

- `docker-compose.yml`: definición de servicios
- `P5-martinhdzruiz-nginx/`: configuración del balanceador
- `P5-martinhdzruiz-apache/`: configuración del servidor web
- `P5-martinhdzruiz-certificados/`: certificados SSL
- `web_martinhdzruiz/`: aplicación web en PHP

## Funcionalidades

- Balanceo de carga entre servidores web
- Despliegue de servicios en contenedores
- Configuración de HTTPS
- Gestión del tráfico mediante iptables

## Cómo ejecutar

### Requisitos
- Docker
- Docker Compose

### Ejecución

```bash
docker compose up --build
