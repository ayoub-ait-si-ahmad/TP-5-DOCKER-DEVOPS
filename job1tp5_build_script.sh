#!/bin/bash
# ============================================================
# job1tp5 - Jenkins Freestyle Job Build Script
# Part 1: CI — Build & Publish Docker image to Docker Hub
# ============================================================

DOCKERHUB_USERNAME="ismeayoub"
IMAGE_NAME="tp5"
TAG="latest"
FULL_IMAGE="${DOCKERHUB_USERNAME}/${IMAGE_NAME}:${TAG}"

echo "========================================="
echo " Building Docker image: ${FULL_IMAGE}"
echo "========================================="

# Build the Docker image from the Dockerfile in the workspace
docker build -t "${FULL_IMAGE}" .

echo "========================================="
echo " Pushing image to Docker Hub..."
echo "========================================="

# Push the image to Docker Hub
# (Jenkins must have Docker Hub credentials configured as 'dockerhub')
docker push "${FULL_IMAGE}"

echo "========================================="
echo " Done! Image published: ${FULL_IMAGE}"
echo "========================================="
