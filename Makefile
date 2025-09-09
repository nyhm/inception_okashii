# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    Makefile                                           :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: hnagashi <hnagashi@student.42.fr>          +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2025/06/19 12:49:12 by hnagashi          #+#    #+#              #
#    Updated: 2025/08/04 11:37:10 by hnagashi         ###   ########.fr        #
#                                                                              #
# **************************************************************************** #

COMPOSE_FILE := srcs/docker-compose.yml
ENV_FILE := srcs/.env

up:
	docker compose -f $(COMPOSE_FILE) --env-file $(ENV_FILE) up -d
down:
	docker compose -f $(COMPOSE_FILE) --env-file $(ENV_FILE) down
rebuild:
	docker compose -f $(COMPOSE_FILE) --env-file $(ENV_FILE) build --no-cache
clean:
	docker compose -f $(COMPOSE_FILE) --env-file $(ENV_FILE) down -v
fclean: clean
	docker compose -f $(COMPOSE_FILE) --env-file $(ENV_FILE) rm -f
	@rm -rf srcs/volumes/*
status :
	docker ps
re: clean rebuild up
all: up
.PHONY: all up down rebuild clean fclean re