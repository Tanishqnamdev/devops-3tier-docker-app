#!/bin/sh

echo "Waiting for MySQL..."

while ! mysqladmin ping -h"$DB_HOST" --silent; do
  sleep 2
done

echo "MySQL is up!"
exec "$@"