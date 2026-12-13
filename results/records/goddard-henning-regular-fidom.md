# Goddard–Henning regular FIDOM lower bound

**Status:** Verified

**Original source:** Goddard–Henning, AMC 382 (2020), 125340, p.16 of the author manuscript (paragraph before Section 6), DOI 10.1016/j.amc.2020.125340.

**Result:** FIDOM≥2 for every finite nonempty positive-degree regular graph; equality iff a component is complete bipartite K_{d,d}. An explicit strict degree-dependent gap holds otherwise, and the more general lower bound is 1+δ/Δ.

**Dossier:** [goddard-henning-regular-fidom](../../problems/goddard-henning-regular-fidom/README.md)

**Proof:** [Proof](../../problems/goddard-henning-regular-fidom/im-results/regular-local-minima-agent37.md), exact blob c41e6c90b18468338177a4ef9c48f36b493c4246.

**Evidence:** Finite permutation family, disjoint earliest-neighbor events, explicit strict-gap event; [Lean core](../../problems/goddard-henning-regular-fidom/sims/LocalMin37.lean), blob 8a0feb4ab4c6c0c7b9f95cc6d9f0e6a90cc964a0, five kernel-accepted theorems. Full probability counting in prose.

**Checks:** Two independent nonauthor ACCEPTs / source MATCH / scoped priority CLEAR on the same proof: [Agent 79 review](../../problems/goddard-henning-regular-fidom/im-results/independent-review-and-compression-agent79.md), exact blob `249de2a468fac306557e0c8d7afd05e9d7fb3c42`; exact author Lean replay passed. Degree-zero exception explicitly classified. [Agent 80 review](../../problems/goddard-henning-regular-fidom/im-results/independent-review-and-cubic-girth-agent80.md), exact blob `ac892617dd32f7f8b8edc4d28197f905cf243256`, independently reconstructs all claims and checks ten Lean declarations. The degree-zero exception is explicitly classified. Companion stronger gap and high-girth cubic bound remain separate from this original count.
