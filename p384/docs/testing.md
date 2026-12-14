# Testing and timings

Run `tests/run_tests.ps1`. Results on 2026-12-15, Windows x64, Xeon E5-2686 v4 2.30 GHz:

| Source | Cases | Valid | Invalid |
|---|---|---|---|
| NIST CAVP 186-4 SigVer, P-384 with SHA-256/384/512 | 45 | 9 | 36 |
| Wycheproof `ecdsa_secp384r1_sha256` and `_sha384` | 976 | 356 | 620 |

All 1021 pass, plus 32 hand-written checks (1053 checks, 0 failures).

One verification takes about 37 ms (mean of 50 runs, SHA-384).

## Sources

- https://github.com/C2SP/wycheproof (Apache-2.0), `testvectors_v1`
- https://csrc.nist.gov/projects/cryptographic-algorithm-validation-program, `186-4ecdsatestvectors.zip`

`tests/generators/convert_wycheproof_nist.ps1` rebuilds `tests/vectors/`.
