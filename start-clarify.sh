#!/bin/bash
# Local convenience script — loads credentials from .env
# Copy .env.example → .env and fill in DB_USERNAME and DB_PASSWORD before running.

set -a
source "$(dirname "$0")/.env"
set +a

JAR=$(find "$(dirname "$0")" -name "personal-finance-manager-*.jar" | head -1)
if [ -z "$JAR" ]; then
  echo "No JAR found. Run: mvn clean package -DskipTests"
  exit 1
fi

echo "Starting Clarify..."
java -jar "$JAR"
