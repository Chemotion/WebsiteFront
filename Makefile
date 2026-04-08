.PHONY: all
all: build push

.PHONY: build
build: .env
	docker build . -t imgreg.chemserv.scc.kit.edu/chemotion-web/front:latest

.PHONY: push
push:
	docker image push imgreg.chemserv.scc.kit.edu/chemotion-web/front:latest

.PHONY: deploy
deploy: pull run

.PHONY: pull
pull:
	docker pull imgreg.chemserv.scc.kit.edu/chemotion-web/front:latest

.PHONY: run
run: .env
	docker compose down --remove-orphans
	docker compose up -d
