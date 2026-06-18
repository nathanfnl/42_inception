FROM alpine:3.22.4

RUN apk update
RUN apk upgrade
RUN apk add --no-cache  mariadb \
                        mariadb-client

COPY conf/mariadb.conf /etc/my.cnf.d/mariadb-server.cnf
COPY tools/create_db.sh /create_db.sh
RUN chmod +x /create_db.sh
CMD ["/create_db.sh"]
