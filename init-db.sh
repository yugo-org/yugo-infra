#!/bin/sh
set -eu

echo "Running Yugo Postgres bootstrap"

psql \
  -v ON_ERROR_STOP=1 \
  -v auth_db_username="$AUTH_DB_USERNAME" \
  -v auth_db_password="$AUTH_DB_PASSWORD" \
  -v token_db_username="$TOKEN_DB_USERNAME" \
  -v token_db_password="$TOKEN_DB_PASSWORD" \
  -v wallet_db_username="$WALLET_DB_USERNAME" \
  -v wallet_db_password="$WALLET_DB_PASSWORD" \
  -v trip_db_username="$TRIP_DB_USERNAME" \
  -v trip_db_password="$TRIP_DB_PASSWORD" \
  -v route_db_username="$ROUTE_DB_USERNAME" \
  -v route_db_password="$ROUTE_DB_PASSWORD" \
  -v routing_db_username="$ROUTING_DB_USERNAME" \
  -v routing_db_password="$ROUTING_DB_PASSWORD" \
  -v tracking_db_username="$TRACKING_DB_USERNAME" \
  -v tracking_db_password="$TRACKING_DB_PASSWORD" \
  -U "$POSTGRES_USER" \
  -d "$POSTGRES_DB" \
  -f /opt/yugo/init-db.sql

psql \
  -v ON_ERROR_STOP=1 \
  -U "$POSTGRES_USER" \
  -d "$POSTGRES_DB" \
  -c "SELECT rolname FROM pg_roles WHERE rolname IN ('$AUTH_DB_USERNAME', '$TOKEN_DB_USERNAME', '$WALLET_DB_USERNAME', '$TRIP_DB_USERNAME', '$ROUTE_DB_USERNAME', '$ROUTING_DB_USERNAME') ORDER BY rolname;"

echo "Yugo Postgres bootstrap completed"
