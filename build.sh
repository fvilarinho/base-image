#!/bin/bash

if [ -f .env ]; then
  source .env
fi

if [ -f .secrets ]; then
  source .secrets
fi

if [ ! -z "$DOCKER_REGISTRY_URL" ]; then 
	echo $DOCKER_REGISTRY_PASSWORD | docker login -u $DOCKER_REGISTRY_ID $DOCKER_REGISTRY_URL --password-stdin
fi

docker compose build

if [ ! -z "$DOCKER_REGISTRY_URL" ]; then 
  docker compose push
fi

export BUILD_VERSION=latest

docker compose build

if [ ! -z "$DOCKER_REGISTRY_URL" ]; then 
  docker compose push
fi
