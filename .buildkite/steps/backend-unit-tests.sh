#!/usr/bin/env bash
# Rank 4 — backend unit tests (pytest). Needs Postgres + Redis services, started
# inside the build via the project's own CI compose file. Mirrors the GitHub
# Actions "backend-unit-tests" job.
set -euo pipefail

export COMPOSE_FILE=.ci/compose.ci.yaml
export COMPOSE_PROJECT_NAME=redash
export COMPOSE_DOCKER_CLI_BUILD=1
export DOCKER_BUILDKIT=1

echo "--- Build Docker images"
docker compose build --build-arg install_groups="main,all_ds,dev" --build-arg skip_frontend_build=true
docker compose up -d --wait postgres redis

echo "--- Smoke test Redash image"
docker compose -p redash run --rm redash manage version

echo "--- Create test database"
docker compose -p redash run --rm postgres psql -h postgres -U postgres -c "create database tests;"

echo "--- List enabled query runners"
docker compose -p redash run --rm redash manage ds list_types

echo "--- Run tests"
docker compose -p redash run --name tests redash tests --junitxml=junit.xml --cov-report=xml --cov=redash --cov-config=.coveragerc tests/
