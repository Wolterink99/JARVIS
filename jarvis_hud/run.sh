#!/bin/sh
set -e

CONFIG_PATH="/data/options.json"
WORKSTATION_HOST=$(jq -r '.workstation_host' "$CONFIG_PATH")
WORKSTATION_PORT=$(jq -r '.workstation_port' "$CONFIG_PATH")

echo "[J.A.R.V.I.S. Ingress] Proxy actief naar http://${WORKSTATION_HOST}:${WORKSTATION_PORT}"

sed \
  -e "s|__WORKSTATION_HOST__|${WORKSTATION_HOST}|g" \
  -e "s|__WORKSTATION_PORT__|${WORKSTATION_PORT}|g" \
  /etc/nginx/nginx.conf.template > /etc/nginx/nginx.conf

exec nginx -g "daemon off;"
