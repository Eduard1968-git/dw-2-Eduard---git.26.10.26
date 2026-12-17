#!/bin/bash

set -e

CONTAINER_NAME="demo-site"

docker stop "$CONTAINER_NAME"

docker rm "$CONTAINER_NAME"
