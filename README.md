# p2p-encrypt

RSA-4096 OAEP peer-to-peer file encryption using OpenSSL.

## Requirements

- `openssl` (available on macOS/Linux by default)

## Workflow

### 1. Recipient generates a key pair

```bash
bash recipient_keygen.sh ./keys
```

Creates `keys/private.pem` (keep secret) and `keys/public.pem` (share with sender).

---

### 2. Recipient shares `keys/public.pem` with the sender

---

### 3. Sender encrypts the file

```bash
bash encrypt.sh keys/public.pem <input_file>
```

Example:

```bash
bash encrypt.sh keys/public.pem test.txt
```

Input is read from `decrypted/<filename>`. Output is written to `encrypted/<filename>.enc`. Send that file to the recipient.

---

### 4. Recipient decrypts the file

Place the `.enc` file in the `encrypted/` folder, then run:

```bash
bash decrypt.sh keys/private.pem <filename.enc>
```

Example:

```bash
bash decrypt.sh keys/private.pem test.txt.enc
```

Output is written to `decrypted/<filename>`.

---

## File overview

| File | Description |
|---|---|
| `recipient_keygen.sh` | Generates an RSA-4096 key pair |
| `encrypt.sh` | Encrypts a file with the recipient's public key |
| `decrypt.sh` | Decrypts a file with the recipient's private key |

## Limitations

RSA-OAEP (SHA-256) with a 4096-bit key can encrypt a maximum of **446 bytes** directly. For larger files, use a hybrid approach: encrypt the file with AES, then encrypt the AES key with RSA.
