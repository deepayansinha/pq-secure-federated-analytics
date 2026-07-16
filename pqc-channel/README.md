# PQC Channel (Team A — #2)

Post-quantum secure channel between clients and the aggregation server.

## Scope
- Kyber KEM for key exchange
- Dilithium for message signing/authentication
- Exposes a simple `secure_send()` / `secure_receive()` interface that other
  subteams (HE, secure-agg) call without needing to know crypto internals

## Status
- [ ] Kyber handshake working between two local processes
- [ ] Dilithium signing integrated
- [ ] Interface documented for other teams to import

## Structure
- `src/` — implementation
- `tests/` — unit tests for handshake + signing
