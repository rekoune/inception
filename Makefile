ENV = srcs/.env

all: up

up: ${ENV}
	@mkdir -p ~/data/mariadb
	@mkdir -p ~/data/wordpress
	docker compose -f srcs/docker-compose.yml up --build
upd: ${ENV}
	@mkdir -p ~/data/mariadb
	@mkdir -p ~/data/wordpress
	docker compose -f srcs/docker-compose.yml up -d --build

down: ${ENV}
	docker compose -f srcs/docker-compose.yml down
stop:
	docker stop nginx wordpress mariadb
start:
	docker start nginx wordpress mariadb
rmi: down
	docker rmi nginx:1337 wordpress:1337 mariadb:1337
logs: ${ENV}
	docker compose -f srcs/docker-compose.yml logs -f

clean:
	docker system prune -af
	docker volume prune -f

fclean: down clean
	@rm -rf ~/data/mariadb/*
	@rm -rf ~/data/wordpress/*

re: fclean all
