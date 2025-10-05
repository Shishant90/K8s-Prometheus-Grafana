# 🚀 Kubernetes Monitoring with Prometheus & Grafana

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Kubernetes](https://img.shields.io/badge/Kubernetes-326CE5?logo=kubernetes&logoColor=white)](https://kubernetes.io/)
[![Prometheus](https://img.shields.io/badge/Prometheus-E6522C?logo=prometheus&logoColor=white)](https://prometheus.io/)
[![Grafana](https://img.shields.io/badge/Grafana-F46800?logo=grafana&logoColor=white)](https://grafana.com/)

Complete production-ready Kubernetes monitoring solution with Prometheus for metrics collection and Grafana for visualization.

## 📋 Table of Contents

- [Features](#-features)
- [Prerequisites](#-prerequisites)
- [Quick Start](#-quick-start)
- [Architecture](#-architecture)
- [Security](#-security)
- [Deployment Options](#-deployment-options)
- [Accessing Services](#-accessing-services)
- [Dashboards](#-dashboards)
- [Troubleshooting](#-troubleshooting)
- [Contributing](#-contributing)

## ✨ Features

- 🔍 **Comprehensive Monitoring**: Full cluster and application metrics
- 🛡️ **Security First**: RBAC, secrets management, non-root containers
- 📊 **Rich Dashboards**: Pre-configured Grafana dashboards
- 🚀 **Easy Deployment**: Helm charts and raw manifests
- 🔧 **Production Ready**: Resource limits, persistent storage
- 📈 **Scalable**: Horizontal pod autoscaling support

## 🔧 Prerequisites

- Kubernetes cluster (v1.20+)
- kubectl configured
- Helm 3.x (optional)
- 4GB+ RAM available
- 10GB+ storage space

### Supported Platforms

- ✅ Minikube
- ✅ Kind
- ✅ EKS/GKE/AKS
- ✅ On-premises clusters

## 🚀 Quick Start

### Option 1: Automated Deployment (Recommended)

```bash
# Clone repository
git clone https://github.com/Shishant90/K8s-Prometheus-Grafana.git
cd K8s-Prometheus-Grafana/k8s-monitoring-prometheus-grafana

# Make scripts executable
chmod +x scripts/*.sh

# Generate secure credentials
./scripts/generate-secrets.sh

# Deploy monitoring stack
./scripts/deploy-monitoring.sh
```

### Option 2: Manual Deployment

```bash
# Create namespace
kubectl apply -f manifests/namespace.yaml

# Deploy secrets
kubectl apply -f manifests/grafana-secret.yaml

# Deploy Prometheus
kubectl apply -f manifests/prometheus-configmap.yaml
kubectl apply -f manifests/prometheus-deployment.yaml
kubectl apply -f manifests/prometheus-service.yaml

# Deploy Grafana
kubectl apply -f manifests/grafana-configmap.yaml
kubectl apply -f manifests/grafana-deployment.yaml
kubectl apply -f manifests/grafana-service.yaml
```

## 🏗️ Architecture

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   Kubernetes    │───▶│   Prometheus    │───▶│    Grafana      │
│     Nodes       │    │  (Metrics DB)   │    │ (Visualization) │
└─────────────────┘    └─────────────────┘    └─────────────────┘
         │                       │                       │
         ▼                       ▼                       ▼
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│  Node Exporter  │    │ Kube State      │    │   Dashboards    │
│ (System Metrics)│    │    Metrics      │    │   & Alerts      │
└─────────────────┘    └─────────────────┘    └─────────────────┘
```

### Components

| Component | Purpose | Port | Resources |
|-----------|---------|------|----------|
| **Prometheus** | Metrics collection & storage | 9090 | 500m CPU, 512Mi RAM |
| **Grafana** | Visualization & dashboards | 3000 | 200m CPU, 256Mi RAM |
| **Node Exporter** | System metrics | 9100 | 100m CPU, 128Mi RAM |
| **Kube State Metrics** | K8s object metrics | 8080 | 100m CPU, 128Mi RAM |

## 🛡️ Security

### Credentials Management

- ✅ Kubernetes secrets for sensitive data
- ✅ No hardcoded passwords
- ✅ Base64 encoded credentials
- ✅ Automatic secret generation

### RBAC & Security

- ✅ Service account token automounting disabled
- ✅ Resource limits and requests
- ✅ Non-root containers
- ✅ Read-only root filesystem

### Default Credentials

⚠️ **Change default credentials in production!**

```bash
# Generate new secure credentials
./scripts/generate-secrets.sh

# Apply custom secret
kubectl apply -f manifests/grafana-secret-custom.yaml
```

## 📦 Deployment Options

### Helm Charts (Recommended)

```bash
# Install Prometheus
helm install prometheus helm-charts/prometheus/ -n monitoring

# Install Grafana
helm install grafana helm-charts/grafana/ -n monitoring
```

### Raw Manifests

```bash
# Deploy all manifests
kubectl apply -f manifests/
```

## 🌐 Accessing Services

### Grafana Dashboard

```bash
# Port forward to access locally
kubectl port-forward svc/grafana 3000:3000 -n monitoring

# Open browser
open http://localhost:3000
```

**Default Login**: `admin` / `admin` (change in production!)

### Prometheus UI

```bash
# Port forward
kubectl port-forward svc/prometheus 9090:9090 -n monitoring

# Open browser
open http://localhost:9090
```

### Production Access

For production environments, consider:

- **Ingress Controller**: Expose via ingress with TLS
- **LoadBalancer**: Cloud provider load balancer
- **NodePort**: Direct node access (not recommended)

## 📊 Dashboards

### Pre-configured Dashboards

1. **Node Exporter Dashboard**
   - CPU, Memory, Disk usage
   - Network I/O
   - System load

2. **Kubernetes State Metrics**
   - Pod status and health
   - Node conditions
   - Resource utilization

### Importing Custom Dashboards

1. Login to Grafana
2. Navigate to **+** → **Import**
3. Upload JSON from `dashboards/` folder
4. Configure data source (Prometheus)

## 🔍 Monitoring Metrics

### Key Prometheus Queries

```promql
# CPU Usage
100 - (avg(irate(node_cpu_seconds_total{mode="idle"}[5m])) * 100)

# Memory Usage
(1 - (node_memory_MemAvailable_bytes / node_memory_MemTotal_bytes)) * 100

# Pod Status
kube_pod_status_phase

# Container Restarts
kube_pod_container_status_restarts_total
```

## 🐛 Troubleshooting

### Common Issues

#### Pods Not Starting

```bash
# Check pod status
kubectl get pods -n monitoring

# Check pod logs
kubectl logs -n monitoring <pod-name>

# Describe pod for events
kubectl describe pod -n monitoring <pod-name>
```

#### Service Connection Issues

```bash
# Check services
kubectl get svc -n monitoring

# Check endpoints
kubectl get endpoints -n monitoring

# Test service connectivity
kubectl run test-pod --image=busybox -it --rm -- wget -qO- http://prometheus:9090
```

#### Resource Issues

```bash
# Check resource usage
kubectl top pods -n monitoring
kubectl top nodes

# Check resource limits
kubectl describe pod -n monitoring <pod-name>
```

### Cleanup

```bash
# Remove monitoring stack
./scripts/cleanup.sh

# Or manually
kubectl delete namespace monitoring
```

## 📁 Project Structure

```
k8s-monitoring-prometheus-grafana/
├── README.md                     # This file
├── LICENSE                       # MIT License
├── .gitignore                   # Git ignore rules
├── helm-charts/                 # Helm deployment charts
│   ├── prometheus/              # Prometheus Helm chart
│   └── grafana/                 # Grafana Helm chart
├── manifests/                   # Raw Kubernetes manifests
│   ├── namespace.yaml           # Monitoring namespace
│   ├── prometheus-*.yaml        # Prometheus resources
│   ├── grafana-*.yaml          # Grafana resources
│   └── grafana-secret.yaml     # Secure credentials
├── scripts/                     # Automation scripts
│   ├── install-helm.sh         # Helm installation
│   ├── deploy-monitoring.sh     # Full deployment
│   ├── generate-secrets.sh      # Secure credential generation
│   └── cleanup.sh              # Environment cleanup
├── dashboards/                  # Grafana dashboard configs
│   ├── node-exporter.json      # System metrics dashboard
│   └── kube-state-metrics.json # K8s metrics dashboard
└── docs/                        # Documentation
    ├── setup.md                # Setup instructions
    ├── architecture.md         # Architecture details
    └── monitoring-guide.md     # Usage guide
```

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

### Development Setup

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👨‍💻 Author

**Shishant Kanojia**
- GitHub: [@Shishant90](https://github.com/Shishant90)
- LinkedIn: [Shishant Kanojia](https://linkedin.com/in/shishant-kanojia)

## ⭐ Support

If this project helped you, please give it a ⭐ star!

---

**Made with ❤️ for the Kubernetes community**