#!/bin/bash

# Configuramos el script para que se muestren los comandos
# y finalice cuando hay un error en la ejecución
set -ex

# Importamos las variables de entorno
source .env

# Eliminamos cualquier clon previo en /tmp si existiera
rm -rf /tmp/iaw-practica-lamp

# Clonamos el repositorio de la aplicación en /tmp
git clone https://github.com/josejuansanchez/iaw-practica-lamp.git /tmp/iaw-practica-lamp

# Limpiamos el directorio /var/www/html y copiamos el código fuente de la aplicación
rm -rf /var/www/html/*
cp -r /tmp/iaw-practica-lamp/src/* /var/www/html/

# Configuramos los parámetros de conexión a MySQL en el archivo config.php de la aplicación
sed -i "s/database_name_here/$DB_NAME/" /var/www/html/config.php
sed -i "s/username_here/$DB_USER/" /var/www/html/config.php
sed -i "s/password_here/$DB_PASSWORD/" /var/www/html/config.php

# Creamos la base de datos y el usuario en MySQL
mysql -u root <<< "DROP DATABASE IF EXISTS $DB_NAME;"
mysql -u root <<< "CREATE DATABASE $DB_NAME;"
mysql -u root <<< "DROP USER IF EXISTS '$DB_USER'@'%';"
mysql -u root <<< "CREATE USER '$DB_USER'@'%' IDENTIFIED BY '$DB_PASSWORD';"
mysql -u root <<< "GRANT ALL PRIVILEGES ON $DB_NAME.* TO '$DB_USER'@'%';"
mysql -u root <<< "FLUSH PRIVILEGES;"

# Importamos el script SQL de la base de datos
mysql -u root $DB_NAME < /tmp/iaw-practica-lamp/db/database.sql

# Modificamos el propietario y grupo de /var/www/html
chown -R www-data:www-data /var/www/html