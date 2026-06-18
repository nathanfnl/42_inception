FROM alpine:3.22.4

RUN apk update && apk upgrade
RUN apk add --no-cache php php-pdo php-pdo_mysql php-session curl

RUN mkdir -p /var/www
RUN curl -L -o /var/www/adminer.php https://github.com/vrana/adminer/releases/download/v4.17.1/adminer-4.17.1-en.php

EXPOSE 8080

CMD ["php", "-S", "0.0.0.0:8080", "-t", "/var/www"]
