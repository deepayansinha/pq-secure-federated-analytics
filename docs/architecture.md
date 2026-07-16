# Architecture Overview

See project roadmap PDF (add to this folder) for full details.

Pipeline: Client local training -> PQC-secured channel (Kyber + Dilithium)
-> CKKS-encrypted update -> Secure aggregation (Bonawitz masking) ->
Byzantine-robust aggregation rule -> Global model decrypted and broadcast.
