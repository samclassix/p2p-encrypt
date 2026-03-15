#!/usr/bin/env bash
set -euo pipefail

KEY_DIR="${1:-./keys}"
mkdir -p "$KEY_DIR"

echo "[*] Generating RSA-4096 key pair..."
openssl genrsa -out "$KEY_DIR/private.pem" 4096 2>/dev/null

# Extract public key
openssl rsa -in "$KEY_DIR/private.pem" -pubout -out "$KEY_DIR/public.pem"

chmod 600 "$KEY_DIR/private.pem"
chmod 644 "$KEY_DIR/public.pem"

echo "[+] Keys saved to $KEY_DIR/"
echo "[+] Share this file with the sender:"
echo ""
cat "$KEY_DIR/public.pem"
