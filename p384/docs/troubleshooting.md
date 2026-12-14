# Troubleshooting

| Symptom | Check |
|---|---|
| Always `False` with a TLS or X.509 signature | It is DER: use `sig_from_der` or `ecdsa_verify_der`. |
| `False` with a certificate key | Pass `Certificate.public_key`, not `Certificate.spki`. |
| `False` with `ecdsa_verify` | It takes the digest, not the message. |
| `module not found: rsa.bignum` | Add the `tigr_rsa` checkout with `--path`. |
| Very slow | Build with `--release`; the interpreter is far slower. |
