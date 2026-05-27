# VARIABLES
NAME = excelsior
COMPOSE_FILE = srcs/docker-compose.yml

# COLORS
GREEN = \033[0;32m
RED = \033[0;31m
YELLOW = \033[0;33m
RESET = \033[0m


# RULES
all: build up

build:
	@echo -e "$(GREEN) Construction des images depuis => $(COMPOSE_FILE)...$(RESET)"
	@docker compose -f $(COMPOSE_FILE) build

up:
	@echo -e "$(GREEN)Lancement de l'écosystème Excelsior...$(RESET)"
	docker compose -f $(COMPOSE_FILE) up -d
	@echo -e "$(YELLOW)Accès Front: http://localhost$(RESET)"
	@echo -e "$(YELLOW)Accès API: http://localhost/api/status $(RESET)"

down:
	@echo -e "$(RED)Arrêt des services...$(RESET)"
	docker compose -f $(COMPOSE_FILE) down

clean:
	@echo -e "$(YELLOW)Suppression des containers et réseaux...$(RESET)"
	docker compose -f $(COMPOSE_FILE) down --remove-orphans

fclean:
	@echo -e "$(RED)Nettoyage total : images, volumes et réseaux...$(RESET)"
	docker compose -f $(COMPOSE_FILE) down -v --rmi all
	@echo -e "$(YELLOW)Note: Les modèles Ollama ont été supprimés si stockés dans un volume.$(RESET)"

re: fclean all

logs:
	docker compose -f $(COMPOSE_FILE) logs -f

ps:
	docker compose -f $(COMPOSE_FILE) ps

.PHONY: all build up down clean fclean re logs ps