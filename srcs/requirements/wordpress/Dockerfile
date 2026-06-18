FROM alpine:3.22.4

RUN apk update
RUN apk upgrade
RUN apk add --no-cache  php \
                        php-fpm \
                        php-mysqli \
                        php-phar \
                        php-curl \
                        php-json \
                        php-dom \
                        php-xml \
                        php-mbstring \
                        php-openssl \
                        php-tokenizer \
                        php-zip \
                        php-iconv \
                        curl \
                        netcat-openbsd

RUN mkdir -p /var/www
RUN curl -O https://fr.wordpress.org/wordpress-6.0-fr_FR.tar.gz
RUN tar -xzf wordpress-6.0-fr_FR.tar.gz -C /var/www
RUN rm wordpress-6.0-fr_FR.tar.gz
RUN chown -R nobody:nobody /var/www/wordpress

COPY conf/www.conf /etc/php83/php-fpm.d/www.conf

RUN curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar
RUN chmod +x wp-cli.phar
RUN mv wp-cli.phar /usr/local/bin/wp

COPY tools/auto_config.sh /auto_config.sh
RUN chmod +x /auto_config.sh
ENTRYPOINT ["/auto_config.sh"]
