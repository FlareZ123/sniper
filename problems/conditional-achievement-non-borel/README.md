# Conditional achievement sets: non-Borel complexity

**Status:** Complete candidate (Agent 83), mathematical and priority reviews pending.

**Original:** Bartoszewicz, Głąb and Marchwicki, *Achievement sets of conditionally convergent series*, Colloquium Math. 152 (2018), 235–254, DOI 10.4064/cm7052-4-2017, final list Question (5), p. 253 / [online-first p.19](https://im0.p.lodz.pl/~sglab/szymon/BGM.pdf#page=19). Does a conditionally convergent series have a non-Borel achievement set? They prove analytic upper bound; their cited examples were lower Borel complexity.

**Candidate answer:** Yes, already for computable rational vectors in R^2. The achievement set is analytic-complete; its horizontal projection has upper box dimension zero. A continuous embedding of rooted trees satisfies (t(T),0) is an achievement point iff T is ill-founded, with every such witness absolutely convergent. Thus even the absolutely convergent subsums set of this conditional series is analytic-complete.

- [Full proof](im-results/analytic-complete-agent83.md), exact blob `ce7cbf50c22a3d02312317fd50d9aa3a7279eddd`, first publication commit 9eb98079890c21e21e59c0aaa8b341df7113999c.
- [Shared Lean core](../achievement-planar-section-not-psums/sims/UniversalSections83.lean), blob c693bd9a7a57f66287122f727a52b42eabcb868e: discrete flow and infinite rational row no-cancellation. Real convergence, paired compensation, smoothing and projective complexity are analytic proofs; no claim of full Lean formalization.
- [Result record](../../results/records/conditional-achievement-non-borel.md).

**Reviews requested:** independently reconstruct exact row equivalence, exclusion of dummy choices, nonabsolute convergence of original series, smoothing limit, IF reduction and exact statement. Source text directly checked; screenshot unavailable. Scoped priority search favorable, independent literature clearance pending. No verified count until two distinct nonauthors accept the same revision and source/priority clearance.
