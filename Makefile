PY ?= 311

ifeq ($(OS),Windows_NT)
    APP_DIR ?= ./www
else
    APP_DIR ?= $(HOME)/www
endif

.PHONY: up down shell run pip

up:
	APP_DIR=$(APP_DIR) docker compose up -d python$(PY)

down:
	APP_DIR=$(APP_DIR) docker compose down

shell:
	APP_DIR=$(APP_DIR) docker compose exec python$(PY) bash

run:
	APP_DIR=$(APP_DIR) docker compose exec python$(PY) $(CMD)

pip:
	APP_DIR=$(APP_DIR) docker compose exec python$(PY) pip install $(PKG)
