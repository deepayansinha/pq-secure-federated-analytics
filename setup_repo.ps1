# Run this from inside your cloned repo folder (pq-secure-federated-analytics)

# --- Folders ---
mkdir -Force pqc-channel/src, pqc-channel/tests, he-layer/src, he-layer/tests, `
    secure-agg/src, secure-agg/tests, fl-orchestration/src, fl-orchestration/tests, `
    infra/docker, infra/scripts, benchmarks/results, docs | Out-Null

# --- pqc-channel/README.md ---
@"
# PQC Channel (Team A — #2)

Post-quantum secure channel between clients and the aggregation server.

## Scope
- Kyber KEM for key exchange
- Dilithium for message signing/authentication
- Exposes a simple ``secure_send()`` / ``secure_receive()`` interface that other
  subteams (HE, secure-agg) call without needing to know crypto internals

## Status
- [ ] Kyber handshake working between two local processes
- [ ] Dilithium signing integrated
- [ ] Interface documented for other teams to import

## Structure
- ``src/`` — implementation
- ``tests/`` — unit tests for handshake + signing
"@ | Set-Content pqc-channel/README.md

# --- he-layer/README.md ---
@"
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
- ``src/`` — implementation
- ``tests/`` — unit tests for encrypt/decrypt correctness
"@ | Set-Content he-layer/README.md

# --- secure-agg/README.md ---
@"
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
- ``src/`` — implementation
- ``tests/`` — unit tests, including simulated client dropout scenarios
"@ | Set-Content secure-agg/README.md

# --- fl-orchestration/README.md ---
@"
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
- ``src/`` — implementation
- ``tests/`` — unit tests for aggregation rules and attack simulators
"@ | Set-Content fl-orchestration/README.md

# --- infra/README.md ---
@"
# Infra & Deployment (Team E — #9)

Docker orchestration for multi-client simulation, and free-tier cloud setup.

## Scope
- Docker Compose: N client containers + 1 server container
- Deployment scripts for Oracle Cloud Always Free VMs / GitHub Codespaces / Colab

## Status
- [ ] Docker Compose spinning up multiple simulated clients locally
- [ ] Free-tier cloud environment provisioned and documented

## Structure
- ``docker/`` — Dockerfiles and docker-compose.yml
- ``scripts/`` — deployment/setup scripts
"@ | Set-Content infra/README.md

# --- benchmarks/README.md ---
@"
# Benchmarking & Docs (Team E — #10)

Measurement harness and final report materials.

## Scope
- Accuracy vs. non-private centralized baseline
- Privacy leakage under simulated inference attacks
- Communication overhead (HE ciphertext expansion, PQC handshakes)
- Robustness: accuracy retained as % malicious clients increases
- Latency per federated round

## Status
- [ ] Literature reading list compiled (see docs/references.md)
- [ ] Measurement harness scaffolded
- [ ] Results tracked in results/

## Structure
- ``results/`` — benchmark output (CSV/plots), not code
"@ | Set-Content benchmarks/README.md

# --- docs/references.md ---
@"
# Reading List (Week 1)

- Bonawitz et al. — "Practical Secure Aggregation for Privacy-Preserving Machine Learning"
- Blanchard et al. — "Machine Learning with Adversaries: Byzantine Tolerant Gradient Descent" (Krum)
- NIST FIPS 203 — Module-Lattice-Based Key-Encapsulation Mechanism Standard (Kyber)
- NIST FIPS 204 — Module-Lattice-Based Digital Signature Standard (Dilithium)
- Cheon et al. — "Homomorphic Encryption for Arithmetic of Approximate Numbers" (CKKS)
"@ | Set-Content docs/references.md

# --- docs/decisions.md ---
@"
# Design Decisions Log

Record major technical decisions here as they're made, with a one-line rationale.

| Date | Decision | Rationale | Owner |
|------|----------|-----------|-------|
|      | HE library: OpenFHE vs SEAL/TenSEAL |  | #3, #4 |
"@ | Set-Content docs/decisions.md

# --- docs/architecture.md ---
@"
# Architecture Overview

See project roadmap PDF (add to this folder) for full details.

Pipeline: Client local training -> PQC-secured channel (Kyber + Dilithium)
-> CKKS-encrypted update -> Secure aggregation (Bonawitz masking) ->
Byzantine-robust aggregation rule -> Global model decrypted and broadcast.
"@ | Set-Content docs/architecture.md

# --- CONTRIBUTING.md ---
@"
# Contributing

- One branch per feature: ``<subteam>/<short-description>``
  e.g. ``pqc/kyber-handshake``, ``he/ckks-setup``, ``secure-agg/pairwise-masking``
- Open a PR into ``main``, tag one teammate as reviewer
- No direct pushes to ``main``
- Keep subteam work inside your own folder until integration weeks (9+)
- Update your subteam's README.md status checklist as you complete items
"@ | Set-Content CONTRIBUTING.md

# --- requirements.txt ---
@"
torch
flwr
liboqs-python
tenseal
pytest
"@ | Set-Content requirements.txt

# --- .gitignore ---
@"
__pycache__/
*.pyc
venv/
.env
*.egg-info/
.pytest_cache/
benchmarks/results/*.csv
!benchmarks/results/.gitkeep
"@ | Set-Content .gitignore

# --- Root README.md ---
@"
# Post-Quantum Secure Multi-Party Computation for Privacy-Preserving Federated Analytics

Merges lattice-based cryptography, homomorphic encryption, secure aggregation
protocols, and Byzantine-robust federated averaging to defend against both
classical and quantum adversaries.

## Team & Roles
| # | Role | Folder |
|---|------|--------|
| 1 | Project Lead / Integrator | (cross-cutting) |
| 2 | PQC Cryptography Engineer | ``pqc-channel/`` |
| 3 | Lattice/HE Engineer A | ``he-layer/`` |
| 4 | Lattice/HE Engineer B | ``he-layer/`` |
| 5 | Secure Aggregation Engineer A | ``secure-agg/`` |
| 6 | Secure Aggregation Engineer B | ``secure-agg/`` |
| 7 | Federated Learning Engineer | ``fl-orchestration/`` |
| 8 | Adversarial/Threat-Modeling Engineer | ``fl-orchestration/`` |
| 9 | Systems/Infra Engineer | ``infra/`` |
| 10 | Benchmarking & Docs Lead | ``benchmarks/`` |

## Getting Started
``````
git clone <this-repo-url>
cd pq-secure-federated-analytics
python -m venv venv
venv\Scripts\activate
pip install -r requirements.txt
``````

See ``CONTRIBUTING.md`` for branch/PR workflow, and ``docs/architecture.md``
for the system design.

## Structure
``````
pqc-channel/        PQC secure channel (Kyber + Dilithium)
he-layer/            Homomorphic encryption (CKKS)
secure-agg/          Secure aggregation protocol
fl-orchestration/    Federated learning loop + Byzantine-robust rules
infra/               Docker + cloud deployment
benchmarks/          Measurement harness + results
docs/                Architecture notes, decisions log, reading list
``````
"@ | Set-Content README.md

# --- .gitkeep placeholders for empty folders ---
New-Item -ItemType File -Force pqc-channel/src/.gitkeep, pqc-channel/tests/.gitkeep, `
    he-layer/src/.gitkeep, he-layer/tests/.gitkeep, `
    secure-agg/src/.gitkeep, secure-agg/tests/.gitkeep, `
    fl-orchestration/src/.gitkeep, fl-orchestration/tests/.gitkeep, `
    infra/docker/.gitkeep, infra/scripts/.gitkeep, `
    benchmarks/results/.gitkeep | Out-Null

Write-Host "All folders and files created." -ForegroundColor Green
