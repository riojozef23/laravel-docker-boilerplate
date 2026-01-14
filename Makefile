# Makefile

ENV_FILE := .env

# Fungsi untuk mengambil variabel dari .env
# Kita gunakan 'shell' untuk menjalankan perintah grep & sed
POSTGRES_USER := $(shell grep POSTGRES_USER $(ENV_FILE) | cut -d '=' -f2)
POSTGRES_DB := $(shell grep POSTGRES_DB $(ENV_FILE) | cut -d '=' -f2)

# Development
build:
	./sh/dev/build.sh build dev

start:
	./sh/dev/start.sh start dev

stop:
	./sh/dev/stop.sh stop dev

down:
	./sh/dev/down.sh down dev

healthycheck:
	./sh/dev/healthycheck.sh healthycheck dev

install-breeze:
	./sh/dev/install-breeze.sh install-breeze dev

purge:
	./sh/dev/purge.sh purge dev


# Shell Access
laravel-shell:
	docker exec -it laravel_app_with_postgres sh

composer-shell:
	docker exec -it composer_app_with_postgres sh

node-shell:
	docker exec -it node_app_with_postgres sh
	
postgres-shell:
	docker exec -it postgres_src psql -U $(POSTGRES_USER) -d $(POSTGRES_DB)

# Logs
nginx-logs:
	docker logs -f nginx_app_with_postgres

laravel-logs:
	docker logs -f laravel_app_with_postgres

composer-logs:
	docker logs -f composer_app_with_postgres

node-logs:
	docker logs -f node_app_with_postgres

postgres-logs:
	docker logs -f postgres_src

# Helper
fix-permission:
	sudo chown -R $(shell id -u):$(shell id -g) src
	sudo chmod -R 775 src/storage src/bootstrap/cache

clean:
	docker system prune -f
	docker volume rm $(PROJECT_NAME)_postgres_data || true