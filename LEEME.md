# ISW-304 Software Libre - Grupo 10 - Actividad 2: Base de Datos

Servidor GNU/Linux (Ubuntu 24.04) en GitHub Codespaces con PostgreSQL 16, pgAdmin 4 y acceso SSH.

## Abrir el servidor
Enlace directo: https://codespaces.new/EnmanuelReynoso23/isw304-grupo10-bd

1. Abrir el enlace con su cuenta de GitHub (con GitHub Student tienen más horas gratis) y pulsar **Create codespace**. La primera vez tarda unos 5 minutos en instalar todo.
2. Si se apagó, se vuelve a abrir desde el mismo botón; los datos se conservan.

## pgAdmin 4
En la pestaña **Ports** del Codespace, abrir el puerto 80 y agregar `/pgadmin4` al final de la dirección.
Entrar con correo `grupo10@uapa.local` y clave `grupo10`.
Para ver la base: **Add New Server**, nombre `Grupo 10`, pestaña Connection: host `localhost`, usuario `grupo10`, clave `grupo10`.

## Conexión SSH (evidencia)
Desde la terminal de cualquier computadora con GitHub CLI:

```bash
gh auth login
gh codespace ssh
```

Ya dentro:

```bash
sudo service postgresql status
PGPASSWORD=grupo10 psql -h localhost -U grupo10 -d proyecto -c "\dt"
```

## Archivos
- `sql/base_de_datos.sql`: script que crea las tablas.
- `docs/`: diagrama E-R y capturas.

## Integrantes
Cada integrante abre su propio Codespace con el enlace de arriba y saca sus capturas.
