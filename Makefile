# Scorciatoie personali per il Codespace (senza audio).
#   make          → accende Neo4j (se serve) e apre ghci con personal/mio.ghci già caricato
#   make sorgenti → come sopra, ma interpreta i sorgenti (se modifichi src/)
#   make neo4j    → accende solo il database
#   make stato    → controlla Haskell e Neo4j

SHELL := /bin/bash
export PATH := $(HOME)/.ghcup/bin:$(PATH)

.PHONY: ghci sorgenti neo4j stato

ghci: neo4j
	@stack build --verbosity=error
	@stack exec --verbosity=error -- ghci -ghci-script=personal/mio.ghci -ghci-script=personal/salva.ghci

sorgenti: neo4j
	@echo "Dentro ghci lancia:  :script personal/mio.ghci  e poi  :script personal/salva.ghci"
	@stack ghci --verbosity=error theHarmonicAlgorithm:lib

neo4j:
	@if [ -d neo4j/data/databases/neo4j ]; then \
	  docker compose up -d neo4j >/dev/null 2>&1 && echo "Neo4j acceso (al primo avvio serve ~1 minuto)"; \
	else \
	  echo "Database non caricato: lancia  bash .devcontainer/setup-neo4j.sh"; \
	fi

stato:
	@ghc --version
	@stack --version
	@docker ps --filter name=theHarmonicAlgorithm-neo4j --format 'Neo4j: {{.Status}}'
