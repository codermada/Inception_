FROM debian:bookworm

RUN apt-get update && apt-get install -y \
    wget \
    curl \
    unzip \
    mariadb-client \
    less \
    git \
    cron \
    wget \
    curl \
    unzip \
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
    && rm -rf /var/lib/apt/lists/*

RUN curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar \
    && chmod +x wp-cli.phar \
    && mv wp-cli.phar /usr/local/bin/wp

RUN mkdir -p /wordpress
WORKDIR /wordpress

RUN echo "*/5 * * * * root wp post create \
    --post_title='Auto Post \$(date +\%F-\%T)' \
    --post_content='This is an automated post created on \$(date +\%F-\%T).' \
    --post_status=publish \
    --path=/wordpress \
    --allow-root >> /var/log/cron.log 2>&1" \
    > /etc/cron.d/wp-cli-auto-post \
    && chmod 0644 /etc/cron.d/wp-cli-auto-post

RUN crontab /etc/cron.d/wp-cli-auto-post

CMD ["cron", "-f"]