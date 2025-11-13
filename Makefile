NAME = inception

all: up

up:
	docker compose -f srcs/docker-compose.yml up -d --build

down:
	docker compose -f srcs/docker-compose.yml down

re:
	docker compose -f srcs/docker-compose.yml down
	docker compose -f srcs/docker-compose.yml up -d --build

clean:
	docker system prune -af

fclean: down clean

.PHONY: all up down re clean fclean

