# Deno Fresh Demo - Server Compass

> A production-ready Deno Fresh application template for self-hosting with [Server Compass](https://servercompass.app/)

This demo shows how to deploy a Deno Fresh application to any VPS using Server Compass. It renders environment variables on a dark-themed landing page and exposes a JSON endpoint — a practical starting point for anyone looking to self host Deno Fresh apps.

## Quick Start

### Local Development

```bash
cp .env.example .env
deno task start
```

Visit http://localhost:8000

### Docker

```bash
docker build -t servercompass-deno-fresh-demo .
docker run -p 8000:8000 --env-file .env.example servercompass-deno-fresh-demo
```

Visit http://localhost:8000

## Environment Variables

| Variable | Description | Default |
|---|---|---|
| `APP_NAME` | Application display name | `ServerCompass Deno Fresh Demo` |
| `API_URL` | Server Compass API endpoint | `https://api.servercompass.app` |
| `ENVIRONMENT` | Deployment environment | `production` |
| `VERSION` | Application version | `1.0.0` |
| `DATABASE_URL` | PostgreSQL connection string | _(kept server-side)_ |
| `API_SECRET_KEY` | Secret API key | _(kept server-side)_ |
| `PORT` | HTTP port to listen on | `8000` |

`DATABASE_URL` and `API_SECRET_KEY` are intentionally kept server-side and never exposed to the browser.

## Endpoints

| Path | Description |
|---|---|
| `GET /` | Landing page with public env vars |
| `GET /api/env` | JSON response of public env vars |
| `GET /health` | Health check — returns `{"status":"ok"}` |

## Project Structure

```
servercompass-deno-fresh-demo/
├── main.ts                # Deno HTTP server with pattern matching
├── deno.json              # Deno config + task runner
├── Dockerfile             # Multi-stage build (deps + runtime)
├── .dockerignore
├── .env.example
└── README.md
```

## Deploy to Your VPS

Deploy this Deno Fresh application to any VPS in minutes with [Server Compass](https://servercompass.app/) — the modern way to self host Deno Fresh applications on your own infrastructure.

Server Compass handles:
- Docker image builds and registry pushes
- Environment variable injection
- Zero-downtime deployments
- Health monitoring and auto-restart

Visit [servercompass.app](https://servercompass.app/) to get started.

---

<!-- Keywords: self host deno fresh, deploy deno fresh to vps, install deno fresh, deno fresh docker deployment, deno fresh self-hosted -->
