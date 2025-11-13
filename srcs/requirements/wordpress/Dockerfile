FROM debian:bullseye

RUN apt-get update && apt-get upgrade -y

# Installer PHP 7.4 et ses modules
RUN apt-get install -y php7.4 php7.4-fpm php7.4-mysql mariadb-client curl wget \
    && rm -rf /var/lib/apt/lists/*

# Installer WP-CLI
RUN curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar \
    && chmod +x wp-cli.phar && mv wp-cli.phar /usr/local/bin/wp

# Télécharger WordPress
#RUN wget https://fr.wordpress.org/wordpress-6.0-fr_FR.tar.gz -P /tmp \
#    && tar -xzf /tmp/wordpress-6.0-fr_FR.tar.gz -C /tmp \
#    && mkdir -p /var/www/wordpress \
#    && mv /tmp/wordpress/* /var/www/wordpress/ \
#    && rm -rf /tmp/wordpress /tmp/wordpress-6.0-fr_FR.tar.gz \
#    && chown -R www-data:www-data /var/www/wordpress
RUN wget https://fr.wordpress.org/wordpress-6.8-fr_FR.tar.gz -P /var/www

RUN cd /var/www && tar -xvzf wordpress-6.8-fr_FR.tar.gz && rm wordpress-6.8-fr_FR.tar.gz

RUN chown -R root:root /var/www/wordpress

# Copier la configuration PHP correcte pour PHP 7.4
COPY ./conf/www.conf /etc/php/7.4/fpm/pool.d/www.conf

# Copier le script d'initialisation
COPY ./tools/script.sh /
RUN chmod +x /script.sh

RUN mkdir -p /run/php && chown www-data:www-data /run/php

EXPOSE 9000

CMD ["/script.sh"]
