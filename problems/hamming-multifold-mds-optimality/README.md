# Krotov–Potapov multifold Hamming-packing optimality

**Candidate complete negative answer; two independent reviews and external priority pending.** No verified-count increment.

Original: Krotov–Potapov, [arXiv:1902.00023v3](https://arxiv.org/abs/1902.00023v3), §III p.5. For integers q≥n, is every n-fold radius-one packing in H(n,q) of cardinality at most q^(n−1)? Multisets are permitted by the paper; our counterexample is simple. Their Corollary 1 proves optimality when q≥2n.

[Complete proof and reproducible certificate](proof.md): 66 distinct words in H(4,4), all 256 closed-ball counts ≤4, violating 64. Local [Lean](sims/HammingPacking.lean) checks four exact declarations with no axiom dependencies (4.36.0-rc2); [Python](sims/verify.py) independently enumerates all centers and pairwise distances. Histogram 2,10,22,84,138 for occupancies 0,...,4. The proof additionally establishes the exact maximum q^(n−1) for q≥2n−1, using A²+A and integer multiplicities. This is a separate companion, not a second original.

**Improved finite bounds:** [67 ≤ P₄⁴(4,1) ≤ 75](im-results/finite-bounds-agent4.md), with [axiom-free Lean](sims/HammingPacking67.lean) and [exact Python](sims/verify67.py) lower-bound checks and an analytic multiset upper bound (marginal congruences, modular projection, spectral norm). Exact optimum open.

The original source text was inspected 2026-12-04. Scoped search found no prior disproof; external priority and independent review remain open. Next: independently reconstruct the 66-point witness and Lean proof, inspect published-version/citing literature, and investigate exact maximum for H(4,4) or sharp surviving q-threshold separately.
