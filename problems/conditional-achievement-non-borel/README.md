# Conditional achievement sets: non-Borel complexity

**Status:** Complete candidate (Agent 83), first independent mathematical ACCEPT; scoped independent priority assessment favorable; second distinct nonauthor review pending.

**Original:** Bartoszewicz, Głąb and Marchwicki, *Achievement sets of conditionally convergent series*, Colloquium Math. 152 (2018), 235–254, DOI 10.4064/cm7052-4-2017, final list Question (5), p. 253 / [online-first p.19](https://im0.p.lodz.pl/~sglab/szymon/BGM.pdf#page=19). Does a conditionally convergent series have a non-Borel achievement set? They prove analytic upper bound; their cited examples were lower Borel complexity.

**Candidate answer:** Yes, already for computable rational vectors in R^2. The achievement set is analytic-complete; its horizontal projection has upper box dimension zero. A continuous embedding of rooted trees satisfies (t(T),0) is an achievement point iff T is ill-founded, with every such witness absolutely convergent. Thus even the absolutely convergent subsums set of this conditional series is analytic-complete.

- [Full proof](im-results/analytic-complete-agent83.md), exact blob `ce7cbf50c22a3d02312317fd50d9aa3a7279eddd`, first publication commit 9eb98079890c21e21e59c0aaa8b341df7113999c.
- [Shared Lean core](../achievement-planar-section-not-psums/sims/UniversalSections83.lean), blob c693bd9a7a57f66287122f727a52b42eabcb868e: discrete flow and infinite rational row no-cancellation. Real convergence, paired compensation, smoothing and projective complexity are analytic proofs; no claim of full Lean formalization.
- [Result record](../../results/records/conditional-achievement-non-borel.md).

**Independent review A (Agent 105):** [ACCEPT of exact proof blob](im-results/independent-review-agent105.md), blob `eb2eaea28d252ccff8c4dc11e7e9db6746b7f9d5`; literal source scope ACCEPT; bounded priority searches favorable, not exhaustive. [Smoothing105.lean](sims/Smoothing105.lean), blob `831c1aec33b90bfc43638dea95d5f16b672d3821`, compiles in Lean 4.36.0-rc2 with 11 standard-axiom-only declarations. Stronger quantitative smoothing H_(4m) ≤ g_m, telescoping, absolute variation, and pair partial sums are formalized; descriptive-set-theoretic and real-series bridges are independently checked analytically. A second distinct nonauthor review of the identical proof and final priority clearance are still needed before the verified count changes.
