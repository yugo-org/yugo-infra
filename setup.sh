#!/usr/bin/env bash
# Clone the services, create local secrets and keys, and unseal the dev Vault.
# Safe to run again: existing clones, .env and keys are kept.
set -euo pipefail
cd "$(dirname "$0")"

ORG=${YUGO_GIT_BASE:-https://github.com/yugo-org}
for r in commons eureka gateway auth analytics token wallet trip route journey-planner tracking ml; do
  [ -d "yugo-$r" ] || git clone -q "$ORG/yugo-$r.git"
done

if [ ! -f .env ]; then
  cp .env.example .env
  set_var() { sed -i.bak "s|^$1=.*|$1=$2|" .env && rm .env.bak; }
  for v in $(grep -oE '^[A-Z_]+_PASSWORD' .env); do set_var "$v" "$(openssl rand -hex 24)"; done
  set_var JWT_SECRET "$(openssl rand -base64 64 | tr -d '\n')"
  set_var INTERNAL_SECRET "$(openssl rand -hex 32)"
fi

keys=yugo-token/src/main/resources/keys/qr
if [ ! -f $keys/qr-private.pem ]; then
  mkdir -p $keys
  openssl genpkey -algorithm EC -pkeyopt ec_paramgen_curve:P-256 -out $keys/qr-private.pem
  openssl pkey -in $keys/qr-private.pem -pubout -out $keys/qr-public.pem
fi

if [ ! -f mosquitto/config/passwd ]; then
  user=$(grep '^MQTT_USERNAME=' .env | cut -d= -f2)
  pass=$(grep '^MQTT_PASSWORD=' .env | cut -d= -f2)
  docker run --rm -v "$PWD/mosquitto/config:/c" eclipse-mosquitto:2 \
    sh -c "mosquitto_passwd -b -c /c/passwd '$user' '$pass' && chmod 644 /c/passwd"
fi

echo "Ready. Start the platform with: docker compose up -d --build"
