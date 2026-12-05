#!/usr/bin/env bash
# Arranca los servicios cada vez que se abre el Codespace.
sudo service postgresql start || true
sudo service apache2 restart || true
