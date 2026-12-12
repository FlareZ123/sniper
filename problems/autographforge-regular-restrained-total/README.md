# AutoGraphForge touch 311 — regular restrained vs total domination

**Status: Complete candidate disproof, A14 (2026-12-12).**

[Original source line 298](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L298) proposes gamma_r(G) ≤ gamma_t(G) for nontrivial regular graphs. [Complete self-contained proof](im-results/paired-hub-modules-agent14.md), exact manuscript blob `285dfa893218a4cbea2caa38c44a66f6e9506304`, constructs connected simple 10-regular graphs of order 91t, with gamma=gamma_t=10t and gamma_r=10t+ceil(t/2) for every t≥1. For every even fixed degree d≥10 it also constructs connected regular graphs with gamma=gamma_t=dt and gamma_r≥dt+ceil(t/2), so the gap is unbounded.

The proof uses the complement of a six-regular sixteen-vertex circulant, split into parity halves. Its common-neighbor and parity properties force at least three selections in every module whose hub pair is not entirely selected. Counting uncovered special vertices gives the restrained lower bound; a cycle edge cover and a fixed three-vertex body dominating set attain it at degree 10. No optimizer or unproved asymptotic assumption is required.

[Lean 4.36.0-rc2 literal body and cost certificate](sims/HubModules14.lean.gz), blob `434d5e9bb6757bf5482a94f5666e49fe3f07c5da`, 12 declarations with only standard axioms or none, no sorry or native checker axiom; global construction/count proof is analytic at this checkpoint. Exact source and standard GraphCalc definitions checked; scoped novelty search found no matching resolution, independent source/priority and two distinct nonauthor proof reviews pending. [Candidate record](../../results/records/autographforge-regular-restrained-total.md).
