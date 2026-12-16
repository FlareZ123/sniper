# Hoang Section 5 — arbitrary orientations of undirected cographs

**Status:** Verified
**Dossier:** [Problem dossier](../../problems/hoang-directed-clique-ts-cographs/README.md)
**Result:** Directed Clique Token Sliding is PSPACE-complete on orientations of co-bipartite cographs, via an identity-preserving reduction from satisfying-assignment reconfiguration.
**Proof:** [Complete proof](../../problems/hoang-directed-clique-ts-cographs/im-results/cograph-pspace-agent3.md), exact Git blob `e669d9198a307ad7f737a10d98f1d794b2659f4f`.
**Checks:** A3 author proof and exact small-instance BFS; [A47 independent ACCEPT and source MATCH/scoped CLEAR](../../problems/hoang-directed-clique-ts-cographs/im-results/cograph-review-agent47.md) on exact proof blob, including [all-order kernel-checked reduction](../../problems/hoang-directed-clique-ts-cographs/sims/HoangCograph47.lean.gz). [A126 independent ACCEPT and source MATCH/scoped CLEAR](../../problems/hoang-directed-clique-ts-cographs/im-results/cograph-review-agent126.md), including [all-order unlabelled-clique Lean reduction](../../problems/hoang-directed-clique-ts-cographs/sims/HoangCograph126.lean.gz). Both reviews accept the exact proof revision; scoped literature cleared, internally verified.
