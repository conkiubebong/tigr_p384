# Verification

All values are `list[int]` of bytes (0 to 255).

## Formats

- **Public key:** 97 bytes, `04 || X || Y`. That is `x509` `Certificate.public_key` for a key on `secp384r1`. Compressed and hybrid forms are refused.
- **Signature:** `r || s`, 96 bytes. TLS and X.509 carry DER; convert with `sig_from_der` or use `ecdsa_verify_der`.
- **Digest:** any non-empty length; the leftmost 384 bits are used. A SHA-256 digest is valid input.

## Functions

| Function | Result |
|---|---|
| `ecdsa_verify(public, digest, sig)` | `bool`; `False` for any bad input |
| `ecdsa_verify_der(public, digest, der)` | the same for a DER signature |
| `ecdsa_verify_message(public, message, sig, hash_name)` | hashes first; `"sha256"`, `"sha384"`, `"sha512"`, else `ValueError` |
| `sig_from_der(der)` | 96 bytes, or `[]` when not strict DER with two non-negative `INTEGER`s of at most 48 bytes |
| `is_valid_public_key(public)` | format, coordinates below `p`, point on the curve |

`r` and `s` must be in `1 .. n-1`. Both `s` and `n - s` verify, as ECDSA defines; no "low s" rule is applied.

In TLS, `ecdsa_secp384r1_sha384` is scheme `0x0503`. TLS 1.3 binds it to this curve; do not use it with a P-256 key.
