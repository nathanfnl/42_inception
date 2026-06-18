#!/bin/sh

SQL_PASSWORD=$(cat /run/secrets/db_password)
WP_USER_PASSWORD=$(cat /run/secrets/wp_user_password)
WP_ADMIN_PASSWORD=$(cat /run/secrets/wp_admin_password)
SQL_PASSWORD=$(cat /run/secrets/db_password)

sleep 20

if [ ! -e "/var/www/wordpress/wp-config.php" ]; then
    wp config create \
        --allow-root \
        --dbname=$SQL_DATABASE \
        --dbuser=$SQL_USER \
        --dbpass=$SQL_PASSWORD \
        --dbhost=mariadb:3306 \
        --path='/var/www/wordpress'

    wp core install \
        --allow-root \
        --url=$DOMAIN_NAME \
        --title=$WP_TITLE \
        --admin_user=$WP_ADMIN \
        --admin_password=$WP_ADMIN_PASSWORD \
        --admin_email=$WP_ADMIN_EMAIL \
        --skip-email \
        --path='/var/www/wordpress'

    wp user create \
        --allow-root \
        $WP_USER $WP_USER_EMAIL \
        --user_pass=$WP_USER_PASSWORD \
        --path='/var/www/wordpress'

    wp plugin install redis-cache --activate --allow-root --path='/var/www/wordpress'
    wp config set WP_REDIS_HOST redis --allow-root --path='/var/www/wordpress'
    wp config set WP_REDIS_PORT 6379 --allow-root --path='/var/www/wordpress'
    wp redis enable --allow-root --path='/var/www/wordpress'

fi

exec php-fpm83 -F
