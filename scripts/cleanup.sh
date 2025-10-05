#!/bin/bash

echo "Cleaning up monitoring stack..."

# Uninstall Helm releases
helm uninstall prometheus -n monitoring
helm uninstall grafana -n monitoring

# Delete namespace
kubectl delete namespace monitoring

echo "Cleanup completed!"