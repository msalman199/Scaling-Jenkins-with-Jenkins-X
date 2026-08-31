#!/bin/bash

VERSION=${1:-v1.0.0}
echo "Starting GitOps deployment for version $VERSION"

# Simulate building new version
echo "Building application version $VERSION..."
docker build -t localhost:5000/sample-microservice:$VERSION .
docker push localhost:5000/sample-microservice:$VERSION

# Update deployment manifest
echo "Updating deployment manifest..."
sed -i "s|localhost:5000/sample-microservice:.*|localhost:5000/sample-microservice:$VERSION|g" k8s/deployment.yaml

# Apply updated manifest
echo "Applying updated manifest..."
kubectl apply -f k8s/deployment.yaml

# Wait for rollout
echo "Waiting for rollout to complete..."
kubectl rollout status deployment/sample-microservice

# Verify deployment
echo "Verifying deployment..."
kubectl get pods -l app=sample-microservice

echo "GitOps deployment completed for version $VERSION"
