#!/usr/bin/env bash
# Riaccende Neo4j solo se il database è già stato caricato con setup-neo4j.sh.
if [ -d neo4j/data/databases/neo4j ]; then
  docker compose up -d neo4j || echo "Neo4j non avviato: riprova con 'docker compose up -d neo4j'"
fi
