#!/bin/bash
# ============================================================
# job2tp5 - Jenkins Freestyle Job Build + Deploy Script
# Part 2: CI/CD — Build, Publish & Deploy Docker container
# ============================================================

DOCKERHUB_USERNAME="ismeayoub"
IMAGE_NAME="tp5"
TAG="latest"
FULL_IMAGE="${DOCKERHUB_USERNAME}/${IMAGE_NAME}:${TAG}"
CONTAINER_NAME="tp5-container"
HOST_PORT="8081"
CONTAINER_PORT="80"

echo "========================================="
echo " Step 1: Building Docker image..."
echo "========================================="
docker build -t "${FULL_IMAGE}" .

echo "========================================="
echo " Step 2: Pushing image to Docker Hub..."
echo "========================================="
docker push "${FULL_IMAGE}"

echo "========================================="
echo " Step 3: Deploying container..."
echo "========================================="

# Stop and remove any existing container with the same name
docker stop "${CONTAINER_NAME}" 2>/dev/null || true
docker rm   "${CONTAINER_NAME}" 2>/dev/null || true

# Run a fresh container from the newly pushed image
docker run -d \
  --name "${CONTAINER_NAME}" \
  -p "${HOST_PORT}:${CONTAINER_PORT}" \
  "${FULL_IMAGE}"

echo "========================================="
echo " Deployment complete!"
echo " App is running at http://localhost:${HOST_PORT}"
echo "========================================="
