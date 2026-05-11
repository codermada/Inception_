#!/bin/bash

exec php-fpm8.2 -F &

curl -o /tmp/latest.tar.gz https://wordpress.org/latest.tar.gz

tar -xvzf /tmp/latest.tar.gz -C /tmp

mv /tmp/wordpress/* /var/www/html/

rm -rf /tmp/latest.tar.gz /tmp/wordpress

chown -R www-data:www-data /var/www/html

cat > /var/www/html/wp-config.php <<EOF
<?php
// ** MySQL settings ** //
define( 'DB_NAME', '${DB_NAME}' );
define( 'DB_USER', '${DB_USER}' );
define( 'DB_PASSWORD', '${DB_PASSWORD}' );
define( 'DB_HOST', '${DB_HOST}' );
define( 'WP_REDIS_HOST', 'redis' );

// ** Authentication Unique Keys and Salts. You can generate these at: https://api.wordpress.org/secret-key/1.1/salt/ ** //
define( 'AUTH_KEY',         '$(openssl rand -base64 32)' );
define( 'SECURE_AUTH_KEY',  '$(openssl rand -base64 32)' );
define( 'LOGGED_IN_KEY',    '$(openssl rand -base64 32)' );
define( 'NONCE_KEY',        '$(openssl rand -base64 32)' );
define( 'AUTH_SALT',        '$(openssl rand -base64 32)' );
define( 'SECURE_AUTH_SALT', '$(openssl rand -base64 32)' );
define( 'LOGGED_IN_SALT',   '$(openssl rand -base64 32)' );
define( 'NONCE_SALT',       '$(openssl rand -base64 32)' );

// ** Database Table prefix ** //
\$table_prefix = 'wp_';

// ** Debugging mode ** //
define( 'WP_DEBUG', false );

/* That's all, stop editing! Happy publishing. */
define( 'ABSPATH', __DIR__ . '/' );
require_once( ABSPATH . 'wp-settings.php' );
EOF

wait