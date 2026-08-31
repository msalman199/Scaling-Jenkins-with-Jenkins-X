#!/bin/bash

echo "Deploying sample microservice..."

# Apply Kubernetes manifests
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml
kubectl apply -f k8s/ingress.yaml

# Wait for deployment to be ready
kubectl wait --for=condition=available --timeout=300s deployment/sample-microservice

echo "Deployment completed!"

# Show deployment status
kubectl get pods -l app=sample-microservice
kubectl get services sample-microservice
kubectl get ingress sample-microservice
