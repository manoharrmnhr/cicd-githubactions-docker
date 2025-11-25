#!/bin/bash

# Start Minikube if not running
if ! minikube status > /dev/null 2>&1; then
    echo "Starting Minikube..."
    minikube start
fi

# Set Docker to use Minikube's Docker daemon
eval $(minikube docker-env)

# Build the image in Minikube's Docker
echo "Building Docker image..."
docker build -t flask-demo:latest .

# Apply Kubernetes deployment
echo "Deploying to Minikube..."
kubectl apply -f k8s/deployment.yaml

# Wait for deployment to be ready
echo "Waiting for deployment to be ready..."
kubectl wait --for=condition=available --timeout=300s deployment/flask-demo

# Get the URL
echo "Getting Minikube service URL..."
minikube service flask-demo --url