FROM debian:bookworm


RUN apt-get update && apt-get install -y \
    wget \
    curl \
    unzip \
    mariadb-client \
    php-redis \
    php8.2-fpm \
    php8.2-mysql \
    php8.2-xml \
    php8.2-curl \
    php8.2-gd \
    php8.2-mbstring \
    php8.2-zip \
    php8.2-intl \
    php-cli \
    php-mbstring \
    php-xml \
    php-curl \
    less \
    git \
    && rm -rf /var/lib/apt/lists/*

RUN cp /etc/php/8.2/fpm/pool.d/www.conf /etc/php/8.2/fpm/pool.d/www.conf.bak

RUN sed -i 's|^listen = /run/php/php8.2-fpm.sock|listen = 0.0.0.0:9000|' /etc/php/8.2/fpm/pool.d/www.conf

RUN curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar \
    && chmod +x wp-cli.phar \
    && mv wp-cli.phar /usr/local/bin/wp

EXPOSE 9000

COPY ./tools/script.sh /script.sh

ENTRYPOINT ["./script.sh"]

