# Post-Quantum Secure Multi-Party Computation for Privacy-Preserving Federated Analytics

Merges lattice-based cryptography, homomorphic encryption, secure aggregation
protocols, and Byzantine-robust federated averaging to defend against both
classical and quantum adversaries.

## Team & Roles
| # | Role | Folder |
|---|------|--------|
| 1 | Project Lead / Integrator | (cross-cutting) |
| 2 | PQC Cryptography Engineer | `pqc-channel/` |
| 3 | Lattice/HE Engineer A | `he-layer/` |
| 4 | Lattice/HE Engineer B | `he-layer/` |
| 5 | Secure Aggregation Engineer A | `secure-agg/` |
| 6 | Secure Aggregation Engineer B | `secure-agg/` |
| 7 | Federated Learning Engineer | `fl-orchestration/` |
| 8 | Adversarial/Threat-Modeling Engineer | `fl-orchestration/` |
| 9 | Systems/Infra Engineer | `infra/` |
| 10 | Benchmarking & Docs Lead | `benchmarks/` |

## Getting Started
```
git clone <this-repo-url>
cd pq-secure-federated-analytics
python -m venv venv
venv\Scripts\activate
pip install -r requirements.txt
```

See `CONTRIBUTING.md` for branch/PR workflow, and `docs/architecture.md`
for the system design.

## Structure
```
pqc-channel/        PQC secure channel (Kyber + Dilithium)
he-layer/            Homomorphic encryption (CKKS)
secure-agg/          Secure aggregation protocol
fl-orchestration/    Federated learning loop + Byzantine-robust rules
infra/               Docker + cloud deployment
benchmarks/          Measurement harness + results
docs/                Architecture notes, decisions log, reading list
```
