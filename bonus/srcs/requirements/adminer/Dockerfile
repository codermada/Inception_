
FROM debian:bookworm

RUN apt-get update && \
    apt-get install -y nginx openssl wget php-cli php-fpm php-mysqli php-pdo-mysql php-mysql && \
    rm -rf /var/lib/apt/lists/*

RUN mkdir -p /etc/ssl/certs /etc/ssl/private && \
    openssl req -x509 -nodes -newkey rsa:2048 -keyout /etc/ssl/private/nginx-selfsigned.key -out /etc/ssl/certs/nginx-selfsigned.crt -days 365 -subj "/C=US/ST=State/L=City/O=Company/CN=localhost"

EXPOSE 444

RUN wget "https://www.adminer.org/latest.php" -O /var/www/html/adminer.php

RUN sed -i 's|^listen = /run/php/php8.2-fpm.sock|listen = 0.0.0.0:9000|' /etc/php/8.2/fpm/pool.d/www.conf

COPY ./conf/nginx.conf /etc/nginx/nginx.conf

CMD service php8.2-fpm start && nginx -g 'daemon off;'