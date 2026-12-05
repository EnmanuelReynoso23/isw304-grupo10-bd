#!/usr/bin/env bash
# Instala MariaDB, Apache y phpMyAdmin (todo software libre) y crea la base del proyecto.
set -euo pipefail
export DEBIAN_FRONTEND=noninteractive
sudo apt-get update
sudo apt-get install -y mariadb-server apache2 php libapache2-mod-php php-mysql
echo "phpmyadmin phpmyadmin/dbconfig-install boolean false" | sudo debconf-set-selections
echo "phpmyadmin phpmyadmin/reconfigure-webserver multiselect apache2" | sudo debconf-set-selections
sudo apt-get install -y phpmyadmin
sudo ln -sf /etc/phpmyadmin/apache.conf /etc/apache2/conf-enabled/phpmyadmin.conf
bash .devcontainer/arrancar.sh
sudo mariadb -e "CREATE USER IF NOT EXISTS 'grupo10'@'%' IDENTIFIED BY 'grupo10'; GRANT ALL PRIVILEGES ON *.* TO 'grupo10'@'%'; FLUSH PRIVILEGES;"
if [ -f sql/base_de_datos.sql ]; then sudo mariadb < sql/base_de_datos.sql; fi
echo "Listo: MariaDB, Apache y phpMyAdmin instalados."
