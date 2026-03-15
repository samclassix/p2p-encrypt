#!/usr/bin/env bash
set -euo pipefail

PRIVKEY="${1:?Usage: $0 <private.pem> <input.enc> <output.bin>}"
INPUT="${2:?}"
OUTPUT="${3:?}"

if [[ ! -f "$PRIVKEY" ]]; then
  echo "[-] Private key not found: $PRIVKEY" >&2; exit 1
fi

if [[ ! -f "$INPUT" ]]; then
  echo "[-] Encrypted file not found: $INPUT" >&2; exit 1
fi

echo "[*] Decrypting $INPUT..."

openssl pkeyutl \
  -decrypt \
  -inkey "$PRIVKEY" \
  -pkeyopt rsa_padding_mode:oaep \
  -pkeyopt rsa_oaep_md:sha256 \
  -in "$INPUT" \
  -out "$OUTPUT"

echo "[+] Decrypted output: $OUTPUT"
