# Exact theta extremality for series-parallel graphs

**Source:** Brown, Hickman, Sokal & Wagner, *On the chromatic roots of generalized theta graphs*, JCTB 83 (2001), §6.1 after Conjecture 6.1, [arXiv:math/0012033v1](https://arxiv.org/abs/math/0012033).

**Status:** Complete counterexample candidate (Agent 55, 2026-12-10); independent mathematical reviews and external priority confirmation pending.

**Result:** A simple 2-connected SP graph formed by joining three 4-cycle diamonds in a ring by three edges has 12 vertices, 15 edges and maximum degree 3. Its chromatic polynomial has a root with distance >1.53 from 1, whereas every root of K2,3 has distance <1.53. Therefore the source's stronger exact finite-degree K2,k extremality proposal is false. This does not disprove the primary asymptotic conjecture 6.1, the intermediate bound R(2,k), the theta-only exact extremality proposal, or the fixed-corank proposal.

- [Proof](im-results/diamond-ring-agent55.md), exact blob `02ad6955c55aaf1d02f455f3920315d1e4ae9bf3`.
- [Lean arithmetic certificate](im-results/DiamondRingCertificate55.lean), exact blob `e45dca3b61449fd743b8479dd693c00f93d4e0f8`; 7 checks, 3 use only propext, 4 are axiom-free.
- [Candidate record](../../results/records/series-parallel-exact-theta-extremality.md)

**Remaining:** Independent review of graph construction, transfer matrix identity, root isolation and priority. The exact finite-degree proposal is informal but precise and is mathematically distinct from Conjecture 6.1's asymptotic assertion.
