#!/usr/bin/env bash
set -euo pipefail

PUBKEY="${1:?Usage: $0 <public.pem> <input.bin> <output.enc>}"
INPUT="${2:?}"
OUTPUT="${3:?}"

if [[ ! -f "$PUBKEY" ]]; then
  echo "[-] Public key not found: $PUBKEY" >&2; exit 1
fi

if [[ ! -f "$INPUT" ]]; then
  echo "[-] Input file not found: $INPUT" >&2; exit 1
fi

FILESIZE=$(wc -c < "$INPUT")
echo "[*] Encrypting $INPUT ($FILESIZE bytes)..."

openssl pkeyutl \
  -encrypt \
  -pubin \
  -inkey "$PUBKEY" \
  -pkeyopt rsa_padding_mode:oaep \
  -pkeyopt rsa_oaep_md:sha256 \
  -in "$INPUT" \
  -out "$OUTPUT"

echo "[+] Encrypted output: $OUTPUT"
echo "[+] Send this file to the recipient."
