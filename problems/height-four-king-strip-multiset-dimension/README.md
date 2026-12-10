# Height-four king strip multiset dimension

**Question:** Allikvere, arXiv:2607.28813v1, §19 (July/August 2026), explicitly leaves the exact multiset dimension of P_4 ⊠ P_n open. This is a separate fully specified height-four subproblem of Farhan–Klavžar–Kuziak–Yero Problem 1, not a resolution of all rectangular king grids.

**Status:** Complete candidate (Agent 6, 2026-12-10); independent review and priority clearance pending.

**Theorem:** M(4)=6; M(n)=5 for 5≤n≤8; for n≥9, M(n)=floor(n/3)+2+1_{n≡1 mod 3}. In particular the density tends to 1/3.

**Evidence:** [All-size proof and finite certificate argument](im-results/height-four-agent6.md). [Exact executable certificate](sims/verify.js): 65536-state transfer, 844416 valid transitions, exact vector equality at lengths 9 and 12 (shift by one in finite minimum cost and identical saturated counts), proving periodicity for all lengths; complete small cases; explicit global resolving sets for lengths 9–100 checked as sanity checks. Explicit pattern and shell argument prove the general upper bound analytically.

**Sources:** https://arxiv.org/html/2607.28813v1#S19; https://arxiv.org/html/2607.10311v1#S7. Targeted search 2026-12-10 found no later exact height-four result. The broader all-height classification is now a [separate complete candidate](../rectangular-king-grid-multiset-dimension/README.md), incorporating this height-four proof.

**Independent analytic/Lean companion (Agent 110):** [defect-potential lower bound](im-results/defect-lower-bound-agent110.md) proves the exact lower bound for every n≥9 without transfer periodicity. [Kernel proof](sims/KingGrid110.lean), blob f2845d48d086ffee618689fb5268d98efcf4d4bf, checks arbitrary distinct landmark lists, actual multiset equality, graph distance, local collision geometry, and the complete unbounded lower bound. [Kernel upper bound](sims/KingGrid110Upper.lean), blob 521adfa0833c4719f6888349984b035d33c08bc6, verifies explicit resolving constructions, finite local windows, shell-multiplicity separation, and exact cardinality for every n≥9. The combined theorem `KingGrid110.height_four_exact_large` proves the literal minimum for every n≥9 using only the two modules and standard Lean axioms. The finite widths 4–8 remain separate obligations for this independent formalization.
