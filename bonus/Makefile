.PHONY: all build up down logs clean

all: init build up

build:
	docker-compose -f ./srcs/docker-compose.yml build --no-cache

up:
	docker-compose -f ./srcs/docker-compose.yml up -d

down: clean
	docker-compose -f ./srcs/docker-compose.yml down
	docker system prune -a

logs:
	docker-compose -f ./srcs/docker-compose.yml logs -f

clean:
	docker-compose -f ./srcs/docker-compose.yml down --volumes --rmi all

run-mariadb:
	docker-compose -f ./srcs/docker-compose.yml exec mariadb bash

run-wordpress:
	docker-compose -f ./srcs/docker-compose.yml exec wordpress bash

run-nginx:
	docker-compose -f ./srcs/docker-compose.yml exec nginx bash

run-redis:
	docker-compose -f ./srcs/docker-compose.yml exec redis bash

run-wp-cli:
	docker-compose -f ./srcs/docker-compose.yml exec wp-cli bash

run-adminer:
	docker-compose -f ./srcs/docker-compose.yml exec adminer bash

re: init down build up

init:
	@bash ../srcs/init.sh

remove-volumes:
	docker volume rm $(docker volume ls -q)