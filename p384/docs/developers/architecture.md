# Architecture

- `p384/__init__.tg`: range checks, `u1`/`u2`, DER, the final comparison.
- `p384/_curve.tg`: curve constants, point decoding, the complete addition formula of Renes, Costello and Batina (also used for doubling), Shamir's trick for `u1*G + u2*Q`.
- Field and scalar arithmetic: `rsa.bignum.BigMont` from `tigr_rsa`.
