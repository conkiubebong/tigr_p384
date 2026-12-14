# Security and limits

## Not audited

No independent security review has been done. The evidence is the test vectors in [Testing](testing.md).

## Not constant time

The arithmetic and the scalar multiplication branch on values. That is acceptable for verification, where all inputs are public. **Never** extend this code to signing or ECDH without replacing them.

## Limits

- Verification only: no signing, key generation or ECDH. It does not add P-384 key exchange to TLS.
- Uncompressed public keys only.
- A `True` result says only that the signature matches the key. Certificate chains, validity, names and trust are the caller's job.
