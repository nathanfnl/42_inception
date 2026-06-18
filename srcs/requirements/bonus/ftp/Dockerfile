FROM alpine:3.22.4

RUN apk update && apk upgrade
RUN apk add --no-cache vsftpd

COPY conf/vsftpd.conf etc/vsftpd/vsftpd.conf
COPY tools/setup_ftp.sh /setup_ftp.sh
RUN chmod +x /setup_ftp.sh

EXPOSE 21

CMD ["/setup_ftp.sh"]
