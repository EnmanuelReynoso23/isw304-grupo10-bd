#!/usr/bin/env bash
# Instala PostgreSQL y pgAdmin 4 (web), todo software libre, y crea la base del proyecto.
set -euo pipefail
export DEBIAN_FRONTEND=noninteractive
sudo apt-get update
sudo apt-get install -y postgresql postgresql-contrib curl ca-certificates gnupg
# pgAdmin 4 desde su repositorio oficial
curl -fsS https://www.pgadmin.org/static/packages_pgadmin_org.pub | sudo gpg --dearmor --yes -o /usr/share/keyrings/packages-pgadmin-org.gpg
echo "deb [signed-by=/usr/share/keyrings/packages-pgadmin-org.gpg] https://ftp.postgresql.org/pub/pgadmin/pgadmin4/apt/$(lsb_release -cs) pgadmin4 main" | sudo tee /etc/apt/sources.list.d/pgadmin4.list >/dev/null
sudo apt-get update
sudo apt-get install -y pgadmin4-web
sudo PGADMIN_SETUP_EMAIL=grupo10@uapa.local PGADMIN_SETUP_PASSWORD=grupo10 /usr/pgadmin4/bin/setup-web.sh --yes
sudo a2enmod wsgi >/dev/null
sudo a2enconf pgadmin4 >/dev/null
bash .devcontainer/arrancar.sh
sudo runuser -u postgres -- psql -v ON_ERROR_STOP=1 <<'SQL'
DO $$ BEGIN
  IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 'grupo10') THEN
    CREATE ROLE grupo10 LOGIN SUPERUSER PASSWORD 'grupo10';
  END IF;
END $$;
SQL
sudo runuser -u postgres -- psql -tc "SELECT 1 FROM pg_database WHERE datname='proyecto'" | grep -q 1 || sudo runuser -u postgres -- createdb -O grupo10 proyecto
if [ -s sql/base_de_datos.sql ]; then PGPASSWORD=grupo10 psql -h localhost -U grupo10 -d proyecto -f sql/base_de_datos.sql; fi
echo "Listo: PostgreSQL y pgAdmin 4 instalados."
