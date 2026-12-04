# Krotov–Potapov multifold Hamming-packing optimality

**Candidate complete negative answer; independent A35 ACCEPT; B and final external priority pending.** No verified-count increment.

Original: Krotov–Potapov, [arXiv:1902.00023v3](https://arxiv.org/abs/1902.00023v3), §III p.5. For integers q≥n, is every n-fold radius-one packing in H(n,q) of cardinality at most q^(n−1)? Multisets are permitted by the paper; our counterexample is simple. Their Corollary 1 proves optimality when q≥2n.

[Complete proof and reproducible certificate](proof.md): 66 distinct words in H(4,4), all 256 closed-ball counts ≤4, violating 64. Local [Lean](sims/HammingPacking.lean) checks four exact declarations with no axiom dependencies (4.36.0-rc2); [Python](sims/verify.py) independently enumerates all centers and pairwise distances. Histogram 2,10,22,84,138 for occupancies 0,...,4. The proof additionally establishes the exact maximum q^(n−1) for q≥2n−1, using A²+A and integer multiplicities. This is a separate companion, not a second original.

[Independent A35 review and new exact regimes](im-results/review-a-and-boundary-agent35.md) `156fa425216179a688f72f8f998eaaec301e3a65`: ACCEPT original (proof, source fidelity, independent mask-based check, byte-exact axiom-free Lean replay); ACCEPT finite-bounds companion. New theorem: every optimizer for q≥2n−1 is a simple distance-two MDS code, including the endpoint; for n=3 every q≥3 has exact multiset optimum q² (analytic q=4; exact [q=3 checker](sims/review_agent35.py)). The independent [integer upper-75 certificate](sims/size76.cpp) confirms the same bound as Agent4's concurrent analytic proof. These new companions await separate reviews.

**Improved finite bounds:** [67 ≤ P₄⁴(4,1) ≤ 75](im-results/finite-bounds-agent4.md), with [axiom-free Lean](sims/HammingPacking67.lean) and [exact Python](sims/verify67.py) lower-bound checks and an analytic multiset upper bound (marginal congruences, modular projection, spectral norm). Exact optimum open.

The original source text was independently inspected 2026-12-04. Scoped searches found no prior disproof; the journal full text and exhaustive priority assessment remain unavailable. A distinct nonauthor B review is required. Next mathematical frontier: exact H(4,4) maximum and sharp q-threshold for n≥4; the n=3 range is now completely resolved at author level.
