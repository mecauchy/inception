#!/bin/bash
set -e

WP_PATH="/var/www/wordpress"

echo "Attente que MariaDB soit prêt..."
until mysqladmin ping -hmariadb -uroot -p"$SQL_ROOT_PASSWORD" --silent; do
    echo "MariaDB n'est pas encore prêt..."
    sleep 2
done
echo "MariaDB est prêt !"

if [ ! -f "${WP_PATH}/wp-config.php" ]; then
    echo "Installation de WordPress..."
    cd "${WP_PATH}"

    wp config create --allow-root \
        --dbname="$SQL_DATABASE" \
        --dbuser="$SQL_USER" \
        --dbpass="$SQL_PASSWORD" \
        --dbhost="$SQL_HOST:3306" \
        --path="${WP_PATH}"

    wp core install --allow-root \
        --url="$DOMAIN_NAME" \
        --title="$WP_TITLE" \
        --admin_user="$WP_ADMIN_USER" \
        --admin_password="$WP_ADMIN_PASSWORD" \
        --admin_email="$WP_ADMIN_EMAIL" \
        --path="${WP_PATH}"

    if ! wp user get "$WP_USER" --allow-root --path="${WP_PATH}" >/dev/null 2>&1; then
        wp user create "$WP_USER" "$WP_USER_EMAIL" --role=author \
            --user_pass="$WP_USER_PASSWORD" --allow-root --path="${WP_PATH}"
    fi

    echo "WordPress configuré avec succès !"
else
    echo "WordPress déjà configuré, démarrage du service..."
fi

mkdir -p /run/php && chown www-data:www-data /run/php
exec /usr/sbin/php-fpm7.4 -F
