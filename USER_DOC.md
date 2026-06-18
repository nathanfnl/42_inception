# Inception - User documentation

## Services

The services provided by this project are:

| Service | Description | URL |
|---|---|---|
| WordPress | Dynamic website | https://nfenollo.42.fr |
| MariaDB | Database storing website data | Internal only |
| Redis | Cache layer for WordPress | Internal only |
| Hugo | Static website | https://nfenollo.42.fr/static/ |
| FTP | File transfer server | ftp://nfenollo.42.fr (port 21) |
| Adminer | Database management interface | https://adminer.nfenollo.42.fr |
| Portainer | Docker container management | https://portainer.nfenollo.42.fr |

## Start and Stop the project

To start the project run `make` once everything is set up as described in the README.md.
To stop the containers run `make down`, or `make clean` to stop the containers and remove all data.

## Access the website and administration panels

| Panel | URL | Credentials |
|---|---|---|
| WordPress site | https://nfenollo.42.fr | — |
| WordPress admin | https://nfenollo.42.fr/wp-admin | WP_ADMIN / wp_admin_password.txt |
| Adminer | https://adminer.nfenollo.42.fr/adminer.php | SQL_USER / db_password.txt — server: mariadb |
| Portainer | https://portainer.nfenollo.42.fr | Defined on first login |
| FTP | ftp://nfenollo.42.fr | FTP_USER / ftp_password.txt |

> **Note:** The SSL certificate is self-signed. Your browser will display a security warning — this is expected. Click "Advanced" and proceed.

## Credentials

All sensitive credentials are stored in the `secrets/` directory as plain text files:

| File | Used for |
|---|---|
| `secrets/db_password.txt` | WordPress database user password |
| `secrets/db_root_password.txt` | MariaDB root password |
| `secrets/wp_admin_password.txt` | WordPress admin password |
| `secrets/wp_user_password.txt` | WordPress second user password |
| `secrets/ftp_password.txt` | FTP user password |

Non-sensitive configuration is stored in `srcs/.env`:

| Variable | Description |
|---|---|
| `SQL_DATABASE` | Database name |
| `SQL_USER` | Database user |
| `WP_ADMIN` | WordPress admin username |
| `WP_USER` | WordPress second username |
| `DOMAIN_NAME` | Main domain name |
| `DATA_PATH` | Host path where data is persisted |

## Check services

To verify all services are running correctly:

```bash
# Check all containers are running
docker compose -f srcs/docker-compose.yml ps

# View logs for all services
make logs

# View logs for a specific service
docker compose -f srcs/docker-compose.yml logs <service>
```

### WordPress
Access https://nfenollo.42.fr — the WordPress homepage should be displayed.

### MariaDB
```bash
docker exec -it mariadb mariadb -u root -p -e "SHOW DATABASES;"
# Expected: wordpress database is listed
```

### Redis
```bash
docker exec -it wordpress wp redis status --allow-root --path='/var/www/wordpress'
# Expected: Status: Connected
```

### Nginx
```bash
curl -k https://nfenollo.42.fr
# Expected: HTML content of the WordPress homepage
```

### Hugo
Access https://hugo.nfenollo.42.fr — the static page should be displayed.

### Adminer
Access https://adminer.nfenollo.42.fr/adminer.php — the Adminer login page should be displayed.

### FTP
```bash
curl ftp://nfenollo.42.fr --user <FTP_USER>:<FTP_PASSWORD>
# Expected: list of files in /var/www/wordpress
```

### Portainer
Access https://portainer.nfenollo.42.fr — the Portainer dashboard should be displayed.