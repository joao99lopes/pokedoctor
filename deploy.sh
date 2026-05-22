#!/bin/bash

set -e

APP_NAME="pokedex"
PORT="8000"

echo "Stopping old container(s)..."

# Stop and remove containers using the image or name
OLD_CONTAINERS=$(docker ps -aq --filter "ancestor=$APP_NAME")

if [ -n "$OLD_CONTAINERS" ]; then
    docker stop $OLD_CONTAINERS
    docker rm $OLD_CONTAINERS
fi

# Also remove container with same name if it exists
if docker ps -aq --filter "name=$APP_NAME" | grep -q .; then
    docker stop $APP_NAME || true
    docker rm $APP_NAME || true
fi

echo "Removing old image..."
docker rmi $APP_NAME || true

echo "Building fresh image without cache..."
docker build --no-cache -t $APP_NAME .

echo "Starting new container..."
docker run -d \
    --name $APP_NAME \
    -p $PORT:$PORT \
    $APP_NAME

echo "Deployment completed!"
echo "App running on port $PORT"