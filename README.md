# yugo-infra

Run the whole Yugo backend with Docker Compose.

[Yugo overview](https://github.com/yugo-org) · [Architecture](https://github.com/yugo-org#architecture) · [Run the platform](https://github.com/yugo-org/yugo-infra)

## Requirements

Git, Docker with Compose, and OpenSSL.

## Start

```bash
./setup.sh                      # clones services, creates .env, QR keys and MQTT login
docker compose up -d --build    # core platform
```

The API gateway listens on `http://localhost:8099`.

With journey planning, tracking and the ML service:

```bash
COMPOSE_PROFILES=routing,tracking docker compose up -d --build
```

Stop with `docker compose down`. Add `-v` to also delete the data.

## Configuration

`setup.sh` creates `.env` from `.env.example` with random passwords and secrets. Set these yourself for the features that need them:

| Variable | Needed for |
|---|---|
| `KHALTI_SECRET_KEY`, `KHALTI_CALLBACK_URL` | Wallet top-up |
| `S3_*` | Document uploads |
| `ALLOWED_ORIGIN` | Restricting browser origins |

Vault is optional and off by default (`VAULT_ENABLED=false`). QR keys are then read from files created by `setup.sh`.

This setup is for local development.

Part of [Yugo](https://github.com/yugo-org).
