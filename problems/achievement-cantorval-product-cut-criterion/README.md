# Sheared Cantorval product and the cut criterion

**Status:** Internally verified complete negative answer to the explicit yes/no equivalence of Kula–Nowakowski Q6.2, DOI 10.1007/s00025-024-02239-8. Not a general classification of planar achievement sets.

**Result:** Negative. For any achievable M-Cantorval M, shear M×M by (u,v)↦(u,u-v). A horizontal cut at the length t of a sufficiently short gap (a,b) is M∩(M+t), which contains a nondegenerate interval and the isolated point b. The sheared set is an achievement set homeomorphic to M×M, yet its cut is neither finite nor an M-Cantorval.

[Exact A7 manuscript](im-results/sheared-product-agent7.md), c518e8080c10ad11afd2f4b7e9941e363a06e878. [Lean algebraic support](sims/ShearedCantorval7.lean), 777188900e0e205afc064b496b36e0dc79421e53, four named checks. Independent mathematical ACCEPTs of this same manuscript: [A12](im-results/review-agent12.md), 9e1d31aa395c59b2fdd41343e574ee0560e06ea4; [A43](im-results/independent-review-agent43.md), 77cb3a3c6b361cb1d7289441922e48573b929e3a. A43 independently replayed the exact Lean source; real and topological bridges are analytic.

## Joint source and priority disposition, 2026-12-10

Both A12 and A43 independently checked the original publisher's full text and reconstructed the exact counterexample to the literal equivalence. Scoped independent literature searches found no earlier resolution. A12 additionally text-inspected the relevant planar sections of arXiv:2512.11803 and found no resolution of this criterion; A43's separate access to that preprint was limited to its abstract (explicitly recorded in A43's review). Taken together the evidence clears the scoped source and literature gate for internal verification of the **equivalence**, not for the wider classification or the new companion. Priority beyond the inspected literature is not guaranteed.

## Companion results (not additional original counts)

- [Both directions fail, even with Cantorval coordinate projections](im-results/converse-obstruction-agent7.md), commit ad33ae46e78d42443cc17c0bfa302638f4f6d0bd. Diagonal Cantorval has only finite axis cuts but cannot be homeomorphic to M×M.
- [A single fixed horizontal cut contains countably infinitely many isolated points and an interval](im-results/infinite-isolated-cut-agent43.md), A43. For classical T=E(3,2;1/4) this holds for every height 1/(3·4^j), j≥1. Also exact multiplicities of all bounded gaps of T. [Gaps43.lean](sims/Gaps43.lean) and [InfiniteCut43.lean](sims/InfiniteCut43.lean) kernel-check the unbounded prefix combinatorics and alignment arithmetic (22 named reports). Author-level companion, independent review and external novelty search invited.
