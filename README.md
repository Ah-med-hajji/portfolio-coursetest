# Your Name · Portfolio

![CI](https://github.com/YOUR-USERNAME/portfolio/actions/workflows/ci.yml/badge.svg)

My personal site, built and shipped with a full DevOps pipeline (DevOps Essentials reference solution).

**Live:** https://YOUR-USERNAME.github.io/portfolio

## How it ships

```text
git push → GitHub Actions (lint, links, smoke test)
        → GitHub Pages (live site, version-stamped)
        → Docker image → ghcr.io/YOUR-USERNAME/portfolio
        → Kubernetes (kind): 2 replicas, health probes
```

## Run it locally

```bash
docker compose up -d --build      # site on :8080, Uptime Kuma on :3001
```

## Stack

Linux · Bash · Git · GitHub Actions · Docker · Docker Compose · GHCR · Kubernetes
