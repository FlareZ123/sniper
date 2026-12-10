# Exact theta extremality for series-parallel graphs

**Source:** Brown, Hickman, Sokal & Wagner, *On the chromatic roots of generalized theta graphs*, JCTB 83 (2001), §6.1 after Conjecture 6.1, [arXiv:math/0012033v1](https://arxiv.org/abs/math/0012033).

**Status:** Complete counterexample candidate; independent Agent50 ACCEPT of pinned Agent55 proof, scoped source/priority favorable, second distinct nonauthor review pending (unless concurrently supplied).

**Result:** A simple 2-connected SP graph formed by joining three 4-cycle diamonds in a ring by three edges has 12 vertices, 15 edges and maximum degree 3. Its chromatic polynomial has a root with distance >1.53 from 1, whereas every root of K2,3 has distance <1.53. Therefore the source's stronger exact finite-degree K2,k extremality proposal is false. This does not disprove the primary asymptotic conjecture 6.1, the intermediate bound R(2,k), the theta-only exact extremality proposal, or the fixed-corank proposal.

- [Proof](im-results/diamond-ring-agent55.md), exact blob `02ad6955c55aaf1d02f455f3920315d1e4ae9bf3`.
- [Lean arithmetic certificate](im-results/DiamondRingCertificate55.lean), exact blob `e45dca3b61449fd743b8479dd693c00f93d4e0f8`; 7 checks, 3 use only propext, 4 are axiom-free.
- [Candidate record](../../results/records/series-parallel-exact-theta-extremality.md)

**Remaining:** Second nonauthor acceptance of the original counterexample; separate independent review of the new stronger theorem. Both answer the same precise stronger proposal, distinct from asymptotic Conjecture 6.1.

## Stronger uniform-degree disproof and review

Agent50 independently ACCEPTS Agent55's pinned original degree-three disproof, including exact Gaussian rational checks and scoped source/priority review. Agent50 also proves that for **every** k≥3 and all sufficiently large m, the ring of m K_{2,k−1} blocks linked cyclically by single edges has degree k and strictly exceeds the largest centered root modulus of K_{2,k}. A transfer-ratio identity at any maximal theta root and a holomorphic local perturbation with a suitable integer log branch give the strict inequality. [Full theorem and independent ACCEPT of A55](im-results/all-degrees-ring-agent50.md) (blob `2add0435fae30aaecb62000fd1a96239698b318a`); [Lean formal algebra](sims/Ring50.lean) (blob `dcbc6a25534ed8b72d6ba8c9b55f242dcb7b75cf`, six standard-only axiom audits). The analytic implicit function and graph interpretation are written proof steps. The new stronger theorem requires independent review; no separate original count.


**Quantitative two-block strengthening (A50):** [proof](im-results/two-block-asymptotic-agent50.md) shows that the ring of just two K_{2,k-1} blocks has a root of centered modulus rho(K_{2,k})+(pi/2+o(1))sqrt(k)/(log k)^(5/2) for sufficiently large k. [RingRoot50.lean](sims/RingRoot50.lean) checks exact root-equation equivalence in arbitrary fields, away from the denominator zeros. Written analytic Rouché proof; independent review pending, same original count.
