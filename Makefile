# Nombre del servicio definido en docker-compose.yml
SERVICE=app
PROJECT=back

# Construir la imagen
build:
	docker compose -p $(PROJECT) build

# Levantar contenedores en primer plano (logs en tiempo real)
up:
	docker compose -p $(PROJECT) up --build --remove-orphans

# Levantar contenedores en segundo plano (detached)
up-detached:
	docker compose -p $(PROJECT) up -d --build --remove-orphans

# Reiniciar los contenedores
restart:
	docker compose -p $(PROJECT) down --remove-orphans
	docker compose -p $(PROJECT) up -d --build --remove-orphans

# Detener contenedores
down:
	docker compose -p $(PROJECT) down --remove-orphans

# Mostrar logs del contenedor
logs:
	docker compose -p $(PROJECT) logs -f $(SERVICE) --tail=20
