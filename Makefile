# ===== E-Commerce Backend Makefile =====
# Shortcuts for building, testing, running locally, and via Docker.

# ----- Config -----
APP_NAME := ecommerce-backend
JAR_PATH := target/$(APP_NAME)-*.jar

# ----- Help -----
.PHONY: help
help:
	@echo "Usage:"
	@echo "  make setup       	# Start Postres + Redis via docker-compose"
	@echo "  make run         	# Run Spring Boot locally (needs setup first)"
	@echo "  make stop        	# Stop Postres + Redis"
	@echo "  make logs       	# Tail docker-compose logs"
	@echo "  make test      	# Run unit/integration tests"
	@echo "  make package      	# Build jar (skips tests -DskipTests override)"
	@echo "  make clean			# Clean Maven artifacts"
	@echo "  make docker-build	# Build Docker image"
	@echo "  make docker-up		# Bring up fll stack (db, redis, app) in Docker"
	@echo "  make docker-down	# Stop and remove containers"
	@echo "  make smoke			# Quick API smoke test against localhost:8080"

.PHONY: setup
setup:
	docker-compose up -d db redis

.PHONY: run
run: setup
	mvn spring-boot:run

.PHONY: stop
stop:
	docker-compose down

.PHONY: logs
logs:
	docker-compose logs -f

# ----- Build & Test -----
.PHONY: test
test:
	mvn -q -DskipTests=false test

.PHONY: package
package:
	mvn -q -DskipTests=true package

.PHONY: clean
clean:
	mvn -q clean

# ----- Docker (containerized app) -----
.PHONY: docker-build
docker-build:
	docker build -t $(APP_NAME):local .

.PHONY: docker-up
docker-up:
	docker-compose up -d --build

.PHONY: docker-down
docker-down:
	docker-compose down

# ----- Utilities -----
.PHONY: smoke
smoke:
	@echo "Creating a sample product..."
	@curl -s -X POST http://localhost:8080/api/v1/products \
		-H 'Content-Type: application/json' \
		-d '{"name":"Sneakers","description":"Running shoes","priceCents":6999,"stock":50,"category":"FASHION"}' | jq .
	@echo "Listing products..."
	@curl -s "http://localhost:8080/api/v1/products?page=0&size=5" | jq .