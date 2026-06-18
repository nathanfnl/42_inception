#!/bin/sh

FTP_PASSWORD=$(cat /run/secrets/ftp_password)

if ! id "$FTP_USER" > /dev/null 2>&1; then
	adduser -h /var/www/wordpress -s /bin/sh -D $FTP_USER
fi

echo "$FTP_USER:$FTP_PASSWORD" | chpasswd

mkdir -p /var/run/vsftpd/empty
chown root:root /var/run/vsftpd/empty
chmod 755 /var/run/vsftpd/empty

exec vsftpd /etc/vsftpd/vsftpd.conf
