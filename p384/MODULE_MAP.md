# Module map

**tigr_p384**: P-384 ECDSA verification.

- Distribution: `tigr_p384`. Import: `p384`.
- Dependencies: `tigr_rsa` (`rsa.bignum`), `tigr-asn1` (`asn1`), `tigr-sha256` (`sha2.new_hasher`, `subtle.ct_eq_bytes`).

| Task | Public API | Source owner |
| --- | --- | --- |
| ECDSA verification, DER | see [docs](docs/verification.md) | `p384/__init__.tg` |
| Group arithmetic | `P384Curve`, `P384Point` | `p384/_curve.tg` |
