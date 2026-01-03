.DEFAULT_GOAL: help
.PHONY: help pull up restart down run

help:
	@sed -rn 's/^([a-zA-Z_-]+):.*## (.*)$$/"\1" "\2"/p' < $(MAKEFILE_LIST) | xargs printf "make %-20s# %s\n"

pull: ## pull the latest image
	docker-compose pull --quiet
up: ## up uptime
	docker-compose up -d --force-recreate
restart: ## restart uptime
	docker-compose restart
down: ## stop uptime
	docker-compose down --remove-orphans
run: ## run uptime
	docker-compose up --force-recreate
