#!/bin/bash

echo "Deploying Prometheus and Grafana monitoring stack..."

# Create namespace
kubectl apply -f manifests/namespace.yaml

# Deploy secrets
kubectl apply -f manifests/grafana-secret.yaml

# Deploy using Helm charts
helm install prometheus helm-charts/prometheus/ -n monitoring
helm install grafana helm-charts/grafana/ -n monitoring

# Wait for deployments
kubectl wait --for=condition=available --timeout=300s deployment/prometheus -n monitoring
kubectl wait --for=condition=available --timeout=300s deployment/grafana -n monitoring

echo "Monitoring stack deployed successfully!"
echo "Access Grafana: kubectl port-forward svc/grafana 3000:3000 -n monitoring"
echo "Access Prometheus: kubectl port-forward svc/prometheus 9090:9090 -n monitoring"