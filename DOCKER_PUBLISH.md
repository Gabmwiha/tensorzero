# Docker Hub Publish — Gabmwiha/tensorzero

One-time setup, then a 3-command loop.

## One-time (Docker Hub)

1. Log in: https://hub.docker.com → create account / log in as `gabmwiha`
2. Create repository: `gabmwiha/tensorzero-gateway`, visibility Public
3. Locally: `docker login`

## Build & push

```bash
git clone https://github.com/Gabmwiha/tensorzero
cd tensorzero
docker build -t gabmwiha/tensorzero-gateway:latest -t gabmwiha/tensorzero-gateway:0.1.0 .
docker push gabmwiha/tensorzero-gateway:latest
docker push gabmwiha/tensorzero-gateway:0.1.0
```

## Multi-arch (amd64 + arm64) — recommended, run instead of plain build

```bash
docker buildx build --platform linux/amd64,linux/arm64 \
  -t gabmwiha/tensorzero-gateway:latest \
  -t gabmwiha/tensorzero-gateway:0.1.0 \
  --push .
```

## On Docker Hub, after push

- Set repo short description: "Actively maintained community continuation of TensorZero — open-source LLM gateway + observability (Rust)"
- Link GitHub repo: https://github.com/Gabmwiha/tensorzero
- Optional: enable automated builds from the repo

## Verify

```bash
docker run --rm -p 3000:3000 gabmwiha/tensorzero-gateway:latest
curl http://localhost:3000/health
```

## Notes

- Mount your TensorZero config: `-v $(pwd)/config:/app/config`
- Base image is `debian:bookworm-slim`; non-root user can be added later
- Tags: use `latest` + semantic version; cut a GitHub Release alongside
