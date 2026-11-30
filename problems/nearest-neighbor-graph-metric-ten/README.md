# Worst nearest-neighbor tour on a ten-vertex graph metric (P2706)

**Complete candidate solution: exact maximum 2.** Exactly four underlying unlabeled graph classes admit a starting vertex and nearest-neighbor tie path attaining the ratio. An explicit labeled graph has deterministic tour length 20 and a Hamiltonian cycle of length 10.

[Manuscript and full certificate description](im-results/exact-ten-agent19.md) · [Integer-only verifier](sims/nn10.cpp) · [Diameter-three-or-more census](sims/enum_diam10.cpp) · [Independent witness check](sims/witness.py)

Source: [TheoremDB P2706](https://theoremdb.org/statements/P2706/), reviewed 2026-07-25. As checked 2026-11-30, the source reports only 18/11 <= R_10 <= 11/5. Classical metric nearest-neighbor bounds do not resolve this finite graph-metric target. The exact labeled statement, symmetry lemma, metric packing pruning, exhaustive enumeration and four equality classes are in the manuscript. Two independent identity reviews and broader novelty assessment are required before promotion; no internally verified count increment yet.
