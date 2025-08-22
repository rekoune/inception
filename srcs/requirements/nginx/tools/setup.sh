#!/bin/bash

mkdir -p /etc/nginx/ssl
if [ ! -f /etc/nginx/ssl/nginx.crt ] || [ ! -f /etc/nginx/ssl/nginx.key ]; then
    echo "Generating SSL certificate for $DOMAIN_NAME..."
    openssl req -x509 -nodes -days 365 -out /etc/nginx/ssl/nginx.crt \
        -keyout /etc/nginx/ssl/nginx.key \
        -subj "/C=MO/ST=Tetuan/L=Martil/O=1337MED/CN=$DOMAIN_NAME"
else
    echo "SSL certificate already exists, skipping generation."
fi
exec nginx -g "daemon off;"