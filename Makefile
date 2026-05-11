.PHONY: all build up down logs clean run-mariadb run-wordpress run-nginx re bonus bonus-re bonus-down bonus-clean inits

all: build up

build: init
	docker-compose -f ./srcs/docker-compose.yml build --no-cache

up: init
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

re: init down build up

bonus: init down 
	@make -C ./bonus

bonus-re:
	@make re -C ./bonus

bonus-down:
	@make down -C ./bonus

bonus-clean:
	@make clean -C ./bonus

init:
	@bash ./srcs/init.sh

remove-volumes:
	docker volume rm $(docker volume ls -q)