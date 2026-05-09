# Deployment Guide

## Docker

docker-compose up --build

---

## Production Stack

* Nginx
* FastAPI
* PostgreSQL
* Redis
* Celery

---

## CI/CD

GitHub Actions pipeline:

1. Run tests
2. Lint
3. Build Docker images
4. Deploy to VPS

---

## Monitoring

Prometheus

Grafana

Centralized logging
