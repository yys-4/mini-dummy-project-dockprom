# Dockprom - Docker Monitoring Stack (Mini Demo)

> ⚠️ **Note:** This is a **mini dummy project** created to try out and learn the dockprom implementation. For the full-featured, production-ready version, please visit the original repository.

## 🙏 Credits

This project is based on and inspired by the excellent **dockprom** project by Stefan Prodan:

- **Original Repository:** [https://github.com/stefanprodan/dockprom](https://github.com/stefanprodan/dockprom)
- **Author:** [Stefan Prodan](https://github.com/stefanprodan)

All credit for the architecture and concept goes to the original project. This is simply a learning/demo implementation.

---

## 📖 About

A monitoring solution for Docker hosts and containers with Prometheus, Grafana, cAdvisor, NodeExporter and alerting with AlertManager.

## 🚀 Quick Start

### Prerequisites

- Docker Engine >= 20.10
- Docker Compose >= 2.0

### Install

1. Clone or navigate to the dockprom directory:

```bash
cd dockprom
```

2. Start the monitoring stack:

```bash
ADMIN_USER='admin' ADMIN_PASSWORD='admin' ADMIN_PASSWORD_HASH='$2a$14$1l.IozJx7xQRVmlkEQ32OeEEfP5mRxTpbDTCTcXRqn19gXD8YK1pO' docker-compose up -d
```

## 📦 Services

| Service | Description | Port |
|---------|-------------|------|
| **Prometheus** | Metrics database | http://localhost:9090 |
| **Grafana** | Metrics visualization | http://localhost:3000 |
| **AlertManager** | Alerts management | http://localhost:9093 |
| **Pushgateway** | Push acceptor for batch jobs | http://localhost:9091 |
| **cAdvisor** | Container metrics collector | http://localhost:8080 |
| **NodeExporter** | Host metrics collector | (internal:9100) |
| **Caddy** | Reverse proxy with basic auth | - |

## 🔐 Default Credentials

- **Username:** `admin`
- **Password:** `admin`

### Changing the Password

To generate a new password hash for Caddy:

```bash
docker run --rm caddy caddy hash-password --plaintext 'YOUR_NEW_PASSWORD'
```

Then update the `ADMIN_PASSWORD_HASH` environment variable.

## 📊 Grafana Dashboards

Grafana comes preconfigured with two dashboards:

### Docker Host Dashboard
- CPU usage
- Memory usage
- System load (1m, 5m, 15m averages)
- Disk usage

### Docker Containers Dashboard
- Container CPU usage
- Container memory usage
- Container network I/O
- Running containers count

### Accessing Grafana

1. Navigate to http://localhost:3000
2. Login with `admin` / `admin`
3. Dashboards are automatically provisioned

## 🔔 Alerting

### Configured Alerts

**Target Monitoring:**
- `monitor_service_down` - Fires when any monitoring target is down for 30s

**Host Alerts:**
- `high_cpu_load` - System load > 1.5 for 30s
- `high_memory_load` - Memory usage > 85% for 30s
- `high_storage_load` - Disk usage > 85% for 30s

**Container Alerts:**
- `container_down` - Container is down for 30s
- `container_high_cpu` - Container CPU > 10% for 30s
- `container_high_memory` - Container memory > 1.2GB for 30s

### Configuring Slack Notifications

Edit `alertmanager/config.yml`:

```yaml
receivers:
  - name: 'slack'
    slack_configs:
      - send_resolved: true
        channel: '#your-channel'
        api_url: 'https://hooks.slack.com/services/YOUR/SLACK/WEBHOOK'
```

### Reload Alert Rules

```bash
curl -X POST http://admin:admin@localhost:9090/-/reload
```

## 📤 Sending Metrics to Pushgateway

```bash
echo "some_metric 3.14" | curl --data-binary @- http://admin:admin@localhost:9091/metrics/job/some_job
```

## 🔧 Configuration Files

| File | Description |
|------|-------------|
| `docker-compose.yml` | Service definitions |
| `prometheus/prometheus.yml` | Prometheus configuration |
| `prometheus/alert.rules` | Alert rules definitions |
| `alertmanager/config.yml` | AlertManager configuration |
| `caddy/Caddyfile` | Reverse proxy configuration |
| `grafana/provisioning/` | Grafana datasources and dashboards |

## 📁 Project Structure

```
dockprom/
├── docker-compose.yml
├── alertmanager/
│   └── config.yml
├── caddy/
│   └── Caddyfile
├── grafana/
│   └── provisioning/
│       ├── dashboards/
│       │   ├── dashboard.yml
│       │   ├── docker_host.json
│       │   └── docker_containers.json
│       └── datasources/
│           └── datasource.yml
└── prometheus/
    ├── prometheus.yml
    └── alert.rules
```

## 🛑 Stopping the Stack

```bash
docker-compose down
```

To also remove the data volumes:

```bash
docker-compose down -v
```

## 📝 Customization

### Adding New Scrape Targets

Edit `prometheus/prometheus.yml`:

```yaml
scrape_configs:
  - job_name: 'myapp'
    scrape_interval: 10s
    static_configs:
      - targets: ['myapp:8080']
```

### Modifying Alert Rules

Edit `prometheus/alert.rules` and reload:

```bash
curl -X POST http://admin:admin@localhost:9090/-/reload
```

## 📚 Resources

- [Prometheus Documentation](https://prometheus.io/docs/)
- [Grafana Documentation](https://grafana.com/docs/)
- [AlertManager Documentation](https://prometheus.io/docs/alerting/latest/alertmanager/)
- [cAdvisor Documentation](https://github.com/google/cadvisor)
- [Node Exporter Documentation](https://github.com/prometheus/node_exporter)

## 📄 License

MIT License
