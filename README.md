# tigr_p384

NIST P-384 (secp384r1) ECDSA signature **verification** for Tigr, with SHA-384 or SHA-256 digests. Verified target: Windows x64.

**Not audited.** Verification only: no signing, key generation or ECDH. Read [Security and limits](p384/docs/security.md).

## Install

Not released yet. Use it from a checkout with `--path`, next to `tigr_rsa` (for `rsa.bignum`), `tigr-asn1` and `tigr-sha256`:

```sh
daomai build app.tg --path ../tigr_p384 --path ../tigr_rsa --path ../tigr-asn1 --path ../tigr-sha256 --release -o app.exe
```

## Quick start

```tigr
from p384 import ecdsa_verify_message, sig_from_der
from x509 import Certificate

def signed_by(child: Certificate, issuer: Certificate) -> bool:
    # ecdsa-with-SHA384, issuer key on secp384r1
    return ecdsa_verify_message(issuer.public_key, child.tbs, sig_from_der(child.signature), "sha384")
```

## Documentation

[Verification](p384/docs/verification.md), [full index](p384/docs/README.md). Licence: [MIT](p384/LICENSE-MIT) or [Apache-2.0](p384/LICENSE-APACHE).
