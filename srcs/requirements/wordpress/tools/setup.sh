#!/bin/bash

chmod -R 755 /var/www/html
chown -R www-data:www-data /var/www/html
until mysqladmin ping -h mariadb -u "$MYSQL_USER" -p"$MYSQL_PASSWORD" --silent
do
    echo "waiting form mariadb......"
    sleep 0.5
done

if [ ! -f /var/www/html/wp-config.php ];
then
    wp core download --allow-root

    wp config create --dbhost=mariadb:3306\
        --dbname="$MYSQL_DB"\
        --dbuser="$MYSQL_USER"\
        --dbpass="$MYSQL_PASSWORD"\
        --allow-root
               
    wp core install --url="$DOMAIN_NAME"\
        --title="inception"\
        --admin_user="$WP_ADMIN"\
        --admin_password="$WP_ADMIN_PASS"\
        --admin_email="$WP_ADMIN_EMAIL"\
        --allow-root
    wp user create "$WP_USER" "$WP_USER_EMAIL"\
        --role="$WP_USER_ROLE"\
        --user_pass="$WP_PASS"\
        --allow-root
fi
sed -i 's@/run/php/php8.2-fpm.sock@9000@' /etc/php/8.2/fpm/pool.d/www.conf
mkdir -p /run/php
php-fpm8.2 -F