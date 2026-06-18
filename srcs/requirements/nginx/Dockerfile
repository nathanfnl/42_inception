FROM alpine:3.22.4

RUN apk update
RUN apk upgrade
RUN apk add --no-cache  nginx \
                        vim \
                        curl \
                        openssl

RUN mkdir -p /etc/nginx/ssl
RUN openssl req -x509 -nodes -out /etc/nginx/ssl/inception.crt -keyout /etc/nginx/ssl/inception.key -subj="/C=FR/ST=IDF/L=Paris/O=42/OU=42/CN=${USER}.42.fr/UID=${USER}"

RUN mkdir -p /var/run/nginx
COPY conf/nginx.conf /etc/nginx/nginx.conf

RUN mkdir /var/www/html
RUN chmod 755 /var/www/html
RUN chown -R nginx:nginx /var/www/html

CMD [ "nginx", "-g", "daemon off;" ]