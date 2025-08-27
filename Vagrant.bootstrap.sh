#!/usr/bin/env bash
set -e

# Instalar Nginx
sudo apt-get update -y
sudo apt-get install -y nginx

# Configurar Nginx para servir DESDE /vagrant (tu carpeta del proyecto con tu index.html)
sudo bash -c 'cat > /etc/nginx/sites-available/default' <<'EOF'
server {
    listen 80 default_server;
    listen [::]:80 default_server;
    server_name _;
    root /vagrant;
    index index.html index.htm;
    location / {
        try_files $uri $uri/ =404;
    }
}
EOF

# Probar y levantar
sudo nginx -t
sudo systemctl enable nginx
sudo systemctl restart nginx
