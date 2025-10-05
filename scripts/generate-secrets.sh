#!/bin/bash

echo "Generating secure credentials..."

# Generate random password
GRAFANA_PASSWORD=$(openssl rand -base64 12)

# Create secret with custom credentials
kubectl create secret generic grafana-credentials \
  --from-literal=username=admin \
  --from-literal=password="$GRAFANA_PASSWORD" \
  -n monitoring \
  --dry-run=client -o yaml > manifests/grafana-secret-custom.yaml

echo "Generated credentials:"
echo "Username: admin"
echo "Password: $GRAFANA_PASSWORD"
echo "Secret saved to: manifests/grafana-secret-custom.yaml"