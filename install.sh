#!/usr/bin/env bash
# Sanaei (3x-ui) subscription template installer
# One-line install:
#   curl -fsSL https://raw.githubusercontent.com/Abolfazlxye32/wantedx-sub-template/main/install.sh | sudo bash
set -euo pipefail

REPO="Abolfazlxye32/wantedx-sub-template"
BRANCH="main"
DEST_DIR="/etc/3x-ui/sub_templates/wantedx"
RAW_URL="https://raw.githubusercontent.com/${REPO}/${BRANCH}/index.html"

if [ "$(id -u)" -ne 0 ]; then
  echo "❌ لطفاً با sudo اجرا کنید / Please run with sudo:"
  echo "   curl -fsSL https://raw.githubusercontent.com/${REPO}/${BRANCH}/install.sh | sudo bash"
  exit 1
fi

echo "📦 در حال نصب تمپلیت اشتراک سنایی..."
echo "📦 Installing Sanaei subscription template..."

mkdir -p "$DEST_DIR"

TMP_FILE="$(mktemp)"
trap 'rm -f "$TMP_FILE"' EXIT

if command -v curl >/dev/null 2>&1; then
  curl -fsSL "$RAW_URL" -o "$TMP_FILE"
elif command -v wget >/dev/null 2>&1; then
  wget -qO "$TMP_FILE" "$RAW_URL"
else
  echo "❌ curl یا wget پیدا نشد / curl or wget not found."
  exit 1
fi

if [ ! -s "$TMP_FILE" ]; then
  echo "❌ دانلود ناموفق بود / Download failed: $RAW_URL"
  exit 1
fi

install -m 0644 "$TMP_FILE" "$DEST_DIR/index.html"

echo ""
echo "✅ نصب شد / Installed:"
echo "   $DEST_DIR/index.html"
echo ""
echo "👉 قدم بعدی در پنل سنایی / Next step in the 3x-ui panel:"
echo "   Settings → Subscription → Information"
echo "   Sub Theme Directory را روی این مسیر بگذارید و ذخیره کنید:"
echo "   Set Sub Theme Directory to:"
echo ""
echo "   $DEST_DIR"
echo ""
echo "   سپس لینک اشتراک یک کاربر واقعی را باز و تست کنید."
echo "   Then open a real user's subscription link and test it."
