#!/bin/bash

set -e

IMAGE_NAME="demo-site"
CONTAINER_NAME="demo-site"

if docker container inspect "$CONTAINER_NAME" >/dev/null 2>&1; then
    docker rm -f "$CONTAINER_NAME"
fi

docker build -t "$IMAGE_NAME" .

docker run -d --name "$CONTAINER_NAME" -p 8888:80 "$IMAGE_NAME"
