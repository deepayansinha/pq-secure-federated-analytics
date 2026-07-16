# Federated Learning & Robustness (Team D — #7, #8)

Flower-based federated training loop, plus Byzantine-robust aggregation
rules and adversarial client simulation.

## Scope
- Plain FL loop (baseline, no security) on FEMNIST/CIFAR-10
- Krum / trimmed-mean / coordinate-wise median aggregation rules
- Malicious client simulators: label flipping, gradient poisoning, Sybil clients

## Status
- [ ] Baseline unsecured FL loop converging on toy dataset
- [ ] Robust aggregation rules implemented
- [ ] Adversarial client simulators built

## Structure
- `src/` — implementation
- `tests/` — unit tests for aggregation rules and attack simulators
