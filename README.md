*This project has been created as part of the 42 curriculum by nfenollo.*
```bash
$$$$$$\                                          $$\     $$\                     
\_$$  _|                                         $$ |    \__|                    
  $$ |  $$$$$$$\   $$$$$$$\  $$$$$$\   $$$$$$\ $$$$$$\   $$\  $$$$$$\  $$$$$$$\  
  $$ |  $$  __$$\ $$  _____|$$  __$$\ $$  __$$\\_$$  _|  $$ |$$  __$$\ $$  __$$\ 
  $$ |  $$ |  $$ |$$ /      $$$$$$$$ |$$ /  $$ | $$ |    $$ |$$ /  $$ |$$ |  $$ |
  $$ |  $$ |  $$ |$$ |      $$   ____|$$ |  $$ | $$ |$$\ $$ |$$ |  $$ |$$ |  $$ |
$$$$$$\ $$ |  $$ |\$$$$$$$\ \$$$$$$$\ $$$$$$$  | \$$$$  |$$ |\$$$$$$  |$$ |  $$ |
\______|\__|  \__| \_______| \_______|$$  ____/   \____/ \__| \______/ \__|  \__|
                                      $$ |                                       
                                      $$ |                                       
                                      \__|
```
## Description

This project aims to broaden knowledge of system administration by using Docker,
by virtualizing several Docker images and creating them in a virtual machine.

---

### Docker

Docker is used in this project to deploy each service in an isolated container — 1 service = 1 container. 
Each container is built from a custom `Dockerfile` based on `alpine:3.22.4`, without using any pre-built images from Docker Hub.
The containers communicate through a dedicated Docker bridge network (`inception`), and persistent data is stored using bind-mount volumes on the host machine.

---

### Virtual Machines vs Docker

A **Virtual Machine** emulates an entire operating system including its kernel, requiring significant CPU and memory resources. Each VM is fully isolated and boots its own OS.  
**Docker** containers share the host kernel and isolate only the application and its dependencies. 
They are much lighter, faster to start, and easier to reproduce across different machines.

| | Virtual Machine | Docker Container |
|---|---|---|
| Kernel | Own kernel | Shared with host |
| Boot time | Minutes | Seconds |
| Size | GBs | MBs |
| Isolation | Full OS | Process-level |
| Portability | Low | High |

---

### Secrets vs Environment Variables

**Environment variables** are passed in plain text and can be exposed via `docker inspect` or in image layers. 
They are suitable for non-sensitive configuration.  
**Docker secrets** are mounted as files in `/run/secrets/` inside the container at runtime. 
They are never stored in the image layers, making them the recommended approach for sensitive data like passwords.
In this project, secrets are used for all passwords and environment variables are used for non-sensitive configuration such as usernames and database names.

---

### Docker Network vs Host Network

A **Docker bridge network** isolates containers in a private virtual network. 
Containers communicate using their service name as hostname (e.g. `mariadb:3306`) and are not directly exposed to the host unless explicitly mapped with `ports`.  
The **host network** removes this isolation — the container shares the host's network stack directly, which is faster but bypasses Docker's network security. This project uses a custom bridge network (`inception`) so that containers can communicate internally while only nginx is exposed to the outside via port 443. 

---

### Docker Volumes vs Bind Mounts

**Docker volumes** are managed entirely by Docker and stored in `/var/lib/docker/volumes/`. 
They are portable and easy to back up but their location on the host is not directly accessible.  
**Bind mounts** map a specific host directory into the container. The host path is defined explicitly, giving direct access to the files from the host machine. This project uses bind mounts so that data persists at a known location (`DATA_PATH`) and can be inspected or backed up easily without going through Docker. 

## Instructions

### Requirements
- `make`
- `docker`

### Setup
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

### Makefile commands
| Command | Description |
|---|---|
| `make` | Build and start all containers |
| `make down` | Stop all containers |
| `make up` | Start all containers |
| `make clean` | Stop containers and remove volumes |
| `make fclean` | clean + remove all docker unused data and volumes |
| `make re` | fclean + build |
| `make logs` | Show docker compose logs |

## Resources
- [42 Inception subject](https://cdn.intra.42.fr/pdf/pdf/192349/en.subject.pdf)
- [Docker documentation](https://docs.docker.com)
- [Nginx documentation](https://nginx.org/en/docs/)
- [MariaDB documentation](https://mariadb.com/kb/en/)
- [WP-CLI documentation](https://wp-cli.org/)
- [Redis documentation](https://redis.io/)
- [FTP documentation](https://ubuntu.com/server/docs/how-to/networking/ftp/)
- [Hugo documentaion](https://gohugo.io/documentation/)
- [Adminer documentation](https://www.adminer.org/)
- [Portainer documentation](https://docs.portainer.io/start/install-ce/server/docker/linux)

### AI usage
- Help to write this README, USER_DOC and DEV_DOC
- Help to understand notions about Docker and installations of different services