# Homomorphic Encryption Layer (Team B — #3, #4)

CKKS-based encryption of model updates so the server can aggregate without
seeing plaintext weights.

## Scope
- Library decision: OpenFHE vs Microsoft SEAL/TenSEAL (document decision in docs/decisions.md)
- Encrypt/decrypt of model weight vectors
- Noise-budget management and ciphertext packing/performance tuning

## Status
- [ ] Library chosen and justified
- [ ] Basic encrypt/decrypt of a dummy weight vector working
- [ ] Noise budget benchmarked across expected number of FL rounds

## Structure
- `src/` — implementation
- `tests/` — unit tests for encrypt/decrypt correctness
