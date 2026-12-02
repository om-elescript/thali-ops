# Thali
Online lunch ordering service for Annapurna Mess.

## Five Parts
1. **Frontend (Web)** — Menu and order page
2. **Orders API** — Takes and stores orders
3. **Postgres (Database)** — Orders, menu, customers
4. **Redis (Queue)** — Jobs waiting to run
5. **Worker** — Kitchen tickets and SMS

## Production Roadmap
Linux Server → Containers → CI/CD → AWS + Terraform → Kubernetes → Canary → Observability → Security → AI Agents