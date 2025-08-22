#!/bin/bash 

chown -R mysql:mysql /var/lib/mysql
mysql_install_db --user=mysql --ldata=/var/lib/mysql
mysqld_safe &
until mysqladmin ping --silent 
    do 
        echo "Waiting for MariaDB..."
        sleep 0.5
done 
mysql -e "CREATE DATABASE IF NOT EXISTS $MYSQL_DB;"
mysql -e "CREATE USER IF NOT EXISTS '$MYSQL_ROOT'@'%' IDENTIFIED BY '$MYSQL_ROOT_PASS';" 
mysql -e "GRANT ALL PRIVILEGES ON *.* TO '$MYSQL_ROOT'@'%' WITH GRANT OPTION;" 
mysql -e "CREATE USER IF NOT EXISTS '$MYSQL_USER'@'%' IDENTIFIED BY '$MYSQL_PASSWORD';" 
mysql -e "GRANT ALL PRIVILEGES ON $MYSQL_DB.* TO '$MYSQL_USER'@'%';" 
mysql -e "FLUSH PRIVILEGES;" 
mysqladmin shutdown
exec mysqld_safe
