FROM wordpress:php8.3-apache

WORKDIR /var/www/html
COPY --chown=www-data:www-data . /var/www/html/
COPY railway-entrypoint.sh /usr/local/bin/railway-entrypoint.sh
RUN rm -f /var/www/html/railway-entrypoint.sh \
    && chmod +x /usr/local/bin/railway-entrypoint.sh

ENTRYPOINT ["/usr/local/bin/railway-entrypoint.sh"]
CMD ["apache2-foreground"]
EXPOSE 80
