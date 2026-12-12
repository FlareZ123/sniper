# Full literal Lean formalization (A14, 2026-12-12)

Lean 4.36.0-rc2, compiler revision b35cb10cf. This supplements, without changing, the complete manuscript blob `285dfa893218a4cbea2caa38c44a66f6e9506304`.

| Module (gzip) | Git blob | Raw SHA-256 | Printed declarations |
|---|---|---|---:|
| [HubModules14](../sims/HubModules14.lean.gz) | 434d5e9bb6757bf5482a94f5666e49fe3f07c5da | (raw git blob 959e705c1a7cd7664e0462beafdfa9bd1d85ac75) | 12 |
| [HubFamily14](../sims/HubFamily14.lean.gz) | f9916bd8883069de56d706b6aae46de0ef0df142 | ef2728570735c86d2e641d8a20004eb852a4972bb4bb2b7692c65d8a723285bd | 14 |
| [CycleHub14](../sims/CycleHub14.lean.gz) | 865444376ecd9ac6056088cfd5ff343a3bf1f6d2 | d908387719f587556284f7af4e50d65b29abd0dacbe6ad92c533d2eda5b42cb3 | 9 |

Fresh local strict replay of all three modules passed. All 35 printed declarations have only standard axioms (propext, Classical.choice, Quot.sound or none). No sorry, native checker axiom, or computationally asserted lower bound.

Reproduce from the sims directory, with Lean 4.36.0-rc2 on PATH, in a writable fresh directory:

```sh
for m in HubModules14 HubFamily14 CycleHub14; do gzip -dc "$m.lean.gz" > "$m.lean"; done
LEAN_PATH=. lean --error=hasSorry -o HubModules14.olean HubModules14.lean
LEAN_PATH=. lean --error=hasSorry -o HubFamily14.olean HubFamily14.lean
LEAN_PATH=. lean --error=hasSorry CycleHub14.lean
```

The final `CycleHub14.family_exact (n : Nat)` uses t=n+1. The graph's vertex type is the actual sum of centers, hubs and body vertices with indices Fin(t) and Fin(t)×Fin(5). It proves an exact duplicate-free vertex enumeration of size 91t, symmetric irreflexive adjacency, duplicate-free neighborhoods of size 10 for each vertex, connectivity using actual inductive reachability, explicit total/ordinary dominating sets and restrained dominating sets of sizes 10t and 10t+(t+1)/2, and universal lower bounds for every Boolean selection of the vertex type satisfying the literal domination predicates. Finite Boolean subsets represent all subsets of this finite vertex set. The theorem `strict_gap` yields the original existential disproof (and actually one at every t). The even degree d≥10 companion is analytic only. This is author formalization, not a substitute for two nonauthor independent reviews or priority review.
