# Setup Guide

## Prerequisites

- Kubernetes cluster (minikube, kind, or cloud provider)
- kubectl configured
- Helm 3.x installed

## Minikube Setup

```bash
# Start minikube
minikube start --memory=4096 --cpus=2

# Enable metrics server
minikube addons enable metrics-server
```

## Local K8s Setup

```bash
# For kind cluster
kind create cluster --config=kind-config.yaml

# For Docker Desktop
# Enable Kubernetes in Docker Desktop settings
```

## Deployment

```bash
# Clone repository
git clone <repo-url>
cd k8s-monitoring-prometheus-grafana

# Deploy monitoring stack
./scripts/deploy-monitoring.sh
```