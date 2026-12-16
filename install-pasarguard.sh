#!/usr/bin/env bash
set -euo pipefail
URL="https://raw.githubusercontent.com/Abolfazlxye32/wantedx-sub-template/main/pasarguard/index.html"
DIR="/var/lib/pasarguard/templates/subscription"
if [ "$(id -u)" -ne 0 ]; then echo "Run with sudo"; exit 1; fi
mkdir -p "$DIR"
curl -fsSL "$URL" -o "$DIR/index.html"
chmod 644 "$DIR/index.html"
ENV_FILE="/opt/pasarguard/.env"
if [ -f "$ENV_FILE" ]; then
  grep -q '^CUSTOM_TEMPLATES_DIRECTORY=' "$ENV_FILE" || echo 'CUSTOM_TEMPLATES_DIRECTORY="/var/lib/pasarguard/templates/"' >> "$ENV_FILE"
  grep -q '^SUBSCRIPTION_PAGE_TEMPLATE=' "$ENV_FILE" || echo 'SUBSCRIPTION_PAGE_TEMPLATE="subscription/index.html"' >> "$ENV_FILE"
fi
echo "Installed: $DIR/index.html"
echo "Now run: pasarguard restart"
