# Monitoring Guide

## Accessing Services

### Grafana Dashboard
```bash
kubectl port-forward svc/grafana 3000:3000 -n monitoring
# Open http://localhost:3000
# Login: admin/admin
```

### Prometheus UI
```bash
kubectl port-forward svc/prometheus 9090:9090 -n monitoring
# Open http://localhost:9090
```

## Key Metrics

### Node Metrics
- CPU usage: `node_cpu_seconds_total`
- Memory usage: `node_memory_MemAvailable_bytes`
- Disk usage: `node_filesystem_avail_bytes`

### Pod Metrics
- Pod status: `kube_pod_status_phase`
- Container restarts: `kube_pod_container_status_restarts_total`
- Resource requests: `kube_pod_container_resource_requests`

## Creating Dashboards

1. Login to Grafana
2. Click "+" → Dashboard
3. Add Panel → Choose visualization
4. Enter PromQL query
5. Configure display options
6. Save dashboard

## Troubleshooting

- Check pod logs: `kubectl logs -n monitoring <pod-name>`
- Verify services: `kubectl get svc -n monitoring`
- Check endpoints: `kubectl get endpoints -n monitoring`