#!/usr/bin/env bash
# Arranca los servicios cada vez que se abre el Codespace.
sudo service mariadb start || true
sudo service apache2 start || true
