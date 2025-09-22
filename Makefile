.PHONY: help build up down logs shell-web shell-db migrate collectstatic test clean

# Default target
help:
	@echo "Available commands:"
	@echo "  build          - Build all Docker images"
	@echo "  up             - Start development environment"
	@echo "  up-prod        - Start production environment"
	@echo "  down           - Stop all services"
	@echo "  logs           - Show logs for all services"
	@echo "  logs-web       - Show logs for web service"
	@echo "  logs-frontend  - Show logs for frontend service"
	@echo "  logs-db        - Show logs for database service"
	@echo "  shell-web      - Open shell in web container"
	@echo "  shell-db       - Open shell in database container"
	@echo "  migrate        - Run Django migrations"
	@echo "  collectstatic  - Collect static files"
	@echo "  test           - Run tests"
	@echo "  clean          - Clean up containers and volumes"

# Build images
build:
	docker-compose build

# Development
up:
	docker-compose up -d
	@echo "Development environment started!"
	@echo "Backend: http://localhost:8000"
	@echo "Frontend: http://localhost:3000"

# Production
up-prod:
	docker-compose -f docker-compose.prod.yml up -d
	@echo "Production environment started!"

# Stop services
down:
	docker-compose down

# Logs
logs:
	docker-compose logs -f

logs-web:
	docker-compose logs -f web

logs-frontend:
	docker-compose logs -f frontend

logs-db:
	docker-compose logs -f db

# Shell access
shell-web:
	docker-compose exec web bash

shell-db:
	docker-compose exec db psql -U poe2_user -d poe2_resists

# Django commands
migrate:
	docker-compose exec web python manage.py migrate

collectstatic:
	docker-compose exec web python manage.py collectstatic --noinput

# Testing
test:
	docker-compose exec web python manage.py test

# Cleanup
clean:
	docker-compose down -v
	docker system prune -f
