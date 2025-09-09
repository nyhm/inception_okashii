#!/bin/bash
set -e

: "${DB_NAME:?Environment variable DB_NAME not set}"
: "${DB_USER:?Environment variable DB_USER not set}"
: "${DB_PASSWORD:?Environment variable DB_PASSWORD not set}"

echo "▶ Starting MariaDB preparation..."

mkdir -p /run/mysqld
chown mysql:mysql /run/mysqld

if [ ! -d "/var/lib/mysql/mysql" ] || [ -z "$(ls -A /var/lib/mysql/ 2>/dev/null)" ]; then
    echo "▶ Initializing MariaDB data directory..."
    mariadb-install-db --user=mysql --datadir=/var/lib/mysql > /dev/null

    echo "▶ Starting temporary MariaDB (socket only)..."
    mysqld --user=mysql --socket=/run/mysqld/mysqld.sock &
    pid=$!

    echo "▶ Waiting for MariaDB to be ready..."
    for i in {30..0}; do
        if mysqladmin ping --socket=/run/mysqld/mysqld.sock --silent &> /dev/null; then
            break
        fi
        echo "⏳ Waiting... ($i)"
        sleep 1
    done

    if [ "$i" = 0 ]; then
        echo "❌ MariaDB failed to start."
        kill "$pid"
        exit 1
    fi

    echo "▶ Creating database and user..."
    mysql -uroot --socket=/run/mysqld/mysqld.sock <<-EOSQL
        FLUSH PRIVILEGES;
        CREATE DATABASE IF NOT EXISTS \`${DB_NAME}\`;
        CREATE USER IF NOT EXISTS '${DB_USER}'@'%' IDENTIFIED BY '${DB_PASSWORD}';
        GRANT ALL PRIVILEGES ON \`${DB_NAME}\`.* TO '${DB_USER}'@'%';
        FLUSH PRIVILEGES;
EOSQL

    echo "▶ Importing init.sql..."
    if [ -f /init.sql ]; then
        mysql -uroot --socket=/run/mysqld/mysqld.sock "${DB_NAME}" < /init.sql || echo "⚠️ init.sql import failed or is empty"
    else
        echo "⚠️ /init.sql not found, skipping import"
    fi

    echo "▶ Shutting down temporary MariaDB..."
    mysqladmin -uroot --socket=/run/mysqld/mysqld.sock shutdown
fi

echo "▶ Starting MariaDB server..."
exec mysqld --user=mysql
