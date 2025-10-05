# Monitoring Architecture

## Components

### Prometheus
- **Purpose**: Metrics collection and storage
- **Port**: 9090
- **Storage**: Time-series database
- **Scraping**: Kubernetes nodes and pods

### Grafana
- **Purpose**: Visualization and dashboards
- **Port**: 3000
- **Credentials**: admin/admin
- **Datasource**: Prometheus

## Data Flow

1. **Collection**: Prometheus scrapes metrics from Kubernetes API
2. **Storage**: Metrics stored in Prometheus TSDB
3. **Visualization**: Grafana queries Prometheus for dashboard data
4. **Alerting**: Prometheus evaluates rules and sends alerts

## Network Architecture

```
[Kubernetes Cluster]
       |
   [Prometheus] ← scrapes metrics
       |
   [Grafana] ← queries data
       |
   [User Dashboard]
```