# Inception - Developer documentation

## Requirements
- `make`
- `docker`

## Setup
1. Clone the repository
2. Copy the example .env file:
    ```
    cp srcs/.env.example srcs/.env
    ```
3. Change the values in srcs/.env USER=\<username\>, DATA_PATH=\<home path\>/data
4. Create the password files
    ```
    mkdir secrets
    touch secrets/db_password.txt secrets/db_root_password.txt secrets/wp_admin_password.txt secrets/wp_user_password.txt secrets/ftp_password.txt
    ```
5. Fill in the passwords in secrets/db_password.txt, secrets/db_root_password.txt, secrets/wp_admin_password.txt, secrets/wp_user_password.txt and secrets/ftp_password.txt
6. Run `make`

**PS** : if you encounter the error "permission denied while trying to connect to the API at unix:///var/run/docker.sock", it is probably because your user is not in "docker" group. Then you can do :
```
sudo usermod -a -G docker $USER
newgrp docker
```

## What `make` does

The `make` command runs the following steps in order:

1. Creates the data directories (`DATA_PATH/mariadb`, `DATA_PATH/wordpress`, `DATA_PATH/portainer`) if they don't exist
2. Gives the current user ownership of those directories
3. Adds the required domain entries to `/etc/hosts` if not already present:
   - `nfenollo.42.fr`
   - `adminer.nfenollo.42.fr`
   - `portainer.nfenollo.42.fr`
   - `hugo.nfenollo.42.fr`
4. Builds and starts all containers with `docker compose up -d`

## Other usefull makefile commands
| Command | Description |
|---|---|
| `make down` | Stop all containers |
| `make up` | Start all containers |
| `make clean` | down + remove volumes |
| `make fclean` | clean + remove all docker unused data |
| `make re` | fclean + make |
| `make logs` | Show docker compose logs |

## Data persistence

Project data is stored on the host machine and mounted into the containers as bind volumes. The location is defined by `DATA_PATH` in `srcs/.env`.

| Path | Container | Description |
|---|---|---|
| `DATA_PATH/mariadb` | mariadb | WordPress database files |
| `DATA_PATH/wordpress` | wordpress, nginx | WordPress source files and uploads |
| `DATA_PATH/portainer` | portainer | Portainer configuration and state |

This means that stopping or removing the containers does **not** delete the data — it persists on the host until `make clean` is run, which removes the Docker volumes. The actual host directories are only deleted by `make fclean`.