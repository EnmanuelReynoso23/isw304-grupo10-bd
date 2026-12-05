# ISW-304 Software Libre - Grupo 10 - Actividad 2: Base de Datos

Servidor GNU/Linux (Ubuntu 24.04) en GitHub Codespaces con MariaDB, phpMyAdmin y acceso SSH.

## Abrir el servidor
1. En GitHub: botón **Code > Codespaces > Create codespace on main**. La primera vez tarda unos 5 minutos en instalar todo.
2. Si se apagó, se vuelve a abrir desde el mismo botón; los datos se conservan.

## phpMyAdmin
En la pestaña **Ports** del Codespace, abrir el puerto 80 y agregar `/phpmyadmin` al final de la dirección.
Usuario `grupo10`, clave `grupo10`.

## Conexión SSH (evidencia)
Desde la terminal de cualquier computadora con GitHub CLI:

```bash
gh auth login
gh codespace ssh
```

Ya dentro: `mariadb -u grupo10 -pgrupo10 -e "SHOW TABLES" proyecto`

## Archivos
- `sql/base_de_datos.sql`: script que crea las tablas.
- `docs/`: diagrama E-R y capturas.

## Integrantes
Los 8 del Grupo 10 entran como colaboradores del repositorio.
