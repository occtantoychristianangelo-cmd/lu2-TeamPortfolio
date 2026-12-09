FROM wordpress:php8.3-apache

# PHP's Apache module requires prefork; Apache can load only one MPM at a time.
RUN a2dismod mpm_event || true
RUN a2dismod mpm_worker || true
RUN a2enmod mpm_prefork

WORKDIR /var/www/html
COPY --chown=www-data:www-data . /var/www/html/
COPY railway-entrypoint.sh /usr/local/bin/railway-entrypoint.sh
RUN rm -f /var/www/html/railway-entrypoint.sh \
    && chmod +x /usr/local/bin/railway-entrypoint.sh

ENTRYPOINT ["/usr/local/bin/railway-entrypoint.sh"]
CMD ["apache2-foreground"]
EXPOSE 80
