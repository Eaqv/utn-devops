#!/usr/bin/env bash
set -e

sudo apt-get update -y
sudo apt-get install -y apache2

sudo systemctl enable apache2
sudo systemctl restart apache2

# Publicar tu app
sudo rm -f /var/www/html/index.html
sudo cp /vagrant/index.html /var/www/html/index.html
sudo chown www-data:www-data /var/www/html/index.html
