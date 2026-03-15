#!/usr/bin/env bash
set -euo pipefail

PRIVKEY="${1:?Usage: $0 <private.pem> <encrypted_file>}"
INPUT="${2:?}"

# Resolve path relative to encrypted/ if not absolute or already pathed
if [[ "$INPUT" != */* ]]; then
  INPUT="encrypted/$INPUT"
fi

if [[ ! -f "$PRIVKEY" ]]; then
  echo "[-] Private key not found: $PRIVKEY" >&2; exit 1
fi

if [[ ! -f "$INPUT" ]]; then
  echo "[-] Encrypted file not found: $INPUT" >&2; exit 1
fi

BASENAME=$(basename "$INPUT" .enc)
OUTPUT="decrypted/${BASENAME}"

echo "[*] Decrypting $INPUT..."

openssl pkeyutl \
  -decrypt \
  -inkey "$PRIVKEY" \
  -pkeyopt rsa_padding_mode:oaep \
  -pkeyopt rsa_oaep_md:sha256 \
  -in "$INPUT" \
  -out "$OUTPUT"

echo "[+] Decrypted output: $OUTPUT"
