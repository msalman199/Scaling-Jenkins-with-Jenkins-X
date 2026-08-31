#!/bin/bash

echo "Jenkins X Pipeline Monitoring Dashboard"
echo "======================================"

# Check Jenkins X namespace
echo "Jenkins X Namespace Status:"
kubectl get pods -n jx

echo ""
echo "Application Deployments:"
kubectl get deployments

echo ""
echo "Services:"
kubectl get services

echo ""
echo "Recent Events:"
kubectl get events --sort-by='.lastTimestamp' | tail -10

echo ""
echo "Pipeline Runs (if any):"
kubectl get pipelineruns -A 2>/dev/null || echo "No pipeline runs found"
