# syntax=docker/dockerfile:1

# ── Stage 1: cache dependencies ───────────────────────────────────────────────
FROM denoland/deno:alpine AS deps
WORKDIR /app
COPY deno.json ./
RUN deno install

# ── Stage 2: production runtime ───────────────────────────────────────────────
FROM denoland/deno:alpine AS runtime
WORKDIR /app

COPY --from=deps /app/deno.lock* ./
COPY deno.json main.ts ./
COPY .env.example .env.example

RUN deno cache main.ts

EXPOSE 8000
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
    CMD wget -qO- http://localhost:8000/health || exit 1

CMD ["run", "--allow-net", "--allow-env", "--allow-read", "main.ts"]
