#!/usr/bin/env bash
# Scarica il database dei compositori (corpus-v3), ne verifica il checksum,
# lo carica in Neo4j e avvia il servizio. Da lanciare una volta sola.
set -euo pipefail

BASE=https://github.com/OscarSouth/theHarmonicAlgorithm/releases/download/corpus-v3
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

curl -fL -o "$TMP/ycacl-graph.dump" "$BASE/ycacl-graph.dump"
curl -fL -o "$TMP/SHA256SUMS" "$BASE/SHA256SUMS"
(cd "$TMP" && sha256sum -c --ignore-missing SHA256SUMS)

mkdir -p neo4j/data
docker compose stop neo4j 2>/dev/null || true
docker run --rm -i -v "$PWD/neo4j/data:/data" neo4j:5.26 \
  neo4j-admin database load neo4j --from-stdin --overwrite-destination < "$TMP/ycacl-graph.dump"
docker compose up -d neo4j

echo "Neo4j avviato. Il dump scaricato viene cancellato per risparmiare spazio."
