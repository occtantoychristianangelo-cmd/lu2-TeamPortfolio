#!/bin/sh
set -e

# Railway mounts volumes as root; let Apache's www-data user save media uploads.
mkdir -p /var/www/html/wp-content/uploads
chown www-data:www-data /var/www/html/wp-content/uploads

# Normalize Apache's MPM modules at startup, before the WordPress image starts Apache.
a2dismod mpm_event 2>/dev/null || true
a2dismod mpm_worker 2>/dev/null || true
a2enmod mpm_prefork

exec /usr/local/bin/docker-entrypoint.sh "$@"
