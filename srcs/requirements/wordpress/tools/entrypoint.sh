#!/bin/bash
set -e

echo "▶ WordPress entrypoint start..."

if [ ! -f /var/www/html/wp-load.php ]; then
    echo "▶ Copying WordPress files..."
    rsync -a /usr/src/wordpress/ /var/www/html/
    chown -R www-data:www-data /var/www/html
    chmod -R 755 /var/www/html
fi

cd /var/www/html

if [ ! -f wp-config.php ]; then
    echo "▶ Generating wp-config.php..."
    wp config create \
        --dbname="${DB_NAME}" \
        --dbuser="${DB_USER}" \
        --dbpass="${DB_PASSWORD}" \
        --dbhost="${DB_HOST}" \
        --allow-root \
        --skip-check
fi

if ! wp core is-installed --allow-root; then
    echo "▶ Installing WordPress..."
    wp core install \
        --url="https://${DOMAIN_NAME}" \
        --title="${SITE_TITLE}" \
        --admin_user="${WP_ADMIN_USER}" \
        --admin_password="${WP_ADMIN_PASSWORD}" \
        --admin_email="${WP_ADMIN_EMAIL}" \
        --skip-email \
        --allow-root
fi

if ! wp user get "${WP_USER}" --allow-root > /dev/null 2>&1; then
    echo "▶ Creating additional user: ${WP_USER}"
    wp user create "${WP_USER}" "${WP_USER_EMAIL}" \
        --user_pass="${WP_USER_PASSWORD}" \
        --role=subscriber \
        --allow-root
fi

echo "▶ Starting php-fpm..."
exec php-fpm -F
