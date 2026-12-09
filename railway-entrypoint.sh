#!/bin/sh
set -e

# Railway mounts volumes as root; let Apache's www-data user save media uploads.
mkdir -p /var/www/html/wp-content/uploads
chown www-data:www-data /var/www/html/wp-content/uploads

exec /usr/local/bin/docker-entrypoint.sh "$@"
