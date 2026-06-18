# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    Makefile                                           :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: nfenollo <nfenollo@student.42.fr>          +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2026/05/27 19:38:31 by nfenollo          #+#    #+#              #
#    Updated: 2026/06/18 12:50:46 by nfenollo         ###   ########.fr        #
#                                                                              #
# **************************************************************************** #

include srcs/.env

all:
	mkdir -p $(DATA_PATH)/mariadb
	mkdir -p $(DATA_PATH)/wordpress
	mkdir -p $(DATA_PATH)/portainer
	grep -qF "nfenollo.42.fr" /etc/hosts || echo "127.0.0.1 nfenollo.42.fr adminer.nfenollo.42.fr portainer.nfenollo.42.fr hugo.nfenollo.42.fr" | sudo tee -a /etc/hosts
	docker compose -f srcs/docker-compose.yml up -d

down:
	docker compose -f srcs/docker-compose.yml down

up:
	docker compose -f srcs/docker-compose.yml up -d

clean:
	docker compose -f srcs/docker-compose.yml down -v
	sudo chown -R $(USER):$(USER) $(DATA_PATH)
	rm -rf $(DATA_PATH)/mariadb
	rm -rf $(DATA_PATH)/wordpress
	rm -rf $(DATA_PATH)/portainer

fclean: clean
	sudo docker system prune -af
	sudo docker volume prune -f

re: fclean all

logs:
	docker compose -f srcs/docker-compose.yml logs
