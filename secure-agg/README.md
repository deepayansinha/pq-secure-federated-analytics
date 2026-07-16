# Secure Aggregation (Team C — #5, #6)

Bonawitz-style pairwise masking / secret sharing so the server only ever
learns the aggregate sum, never individual client updates. Must tolerate
client dropout mid-round.

## Scope
- Pairwise masking protocol
- Threshold secret sharing + key agreement between clients
- Dropout recovery

## Status
- [ ] Design doc written (protocol translated into pseudocode for our setup)
- [ ] Pairwise masking implemented
- [ ] Dropout recovery implemented and tested

## Structure
- `src/` — implementation
- `tests/` — unit tests, including simulated client dropout scenarios
