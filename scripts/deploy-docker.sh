#!/bin/bash

# Build and run with Docker
echo "Building and running with Docker..."
docker-compose up --build -d

# Wait for the application to start
echo "Waiting for application to start..."
sleep 5

# Test the application
curl http://localhost:5000

echo "Application is running at http://localhost:5000"