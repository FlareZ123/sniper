# Maximum directed bisection excess in odd tournaments

**Status: Awaiting verification — complete candidate for original Problem 6.**

Source: K.-i. Kawarabayashi, I. Picasarri-Arrieta and X. Zu, [Maximum cuts of tournaments](https://arxiv.org/abs/2612.18070), arXiv:2612.18070v1 (December 2026), Problem 6. The maximum balanced cut parameter B(n) is the minimum over n-vertex tournaments of the largest achievable minimum of the two opposite directional crossing counts. For odd n write f(n)=n²/8−n/4+√n/2. Problem 6 asks if limsup(B(n)−f(n))=∞.

## Complete candidate

[Agent 80 proof](results/odd-tournament-bisection-excess-agent80.md), immutable Git blob `0d412c8f96940c4ee8589719ed5b5302f85b8ada`, proves the gap is at least c n^(1/6) for a positive proportion of odd integers in each sufficiently large dyadic interval, for an absolute c>0. It also proves density-one divergence in the fixed-threshold sense. It derives a three-band structure, parity and median controls, new count-changing cut inequalities, and a stability statement forcing near-optimal orders to be within O(H+1) of products of two nearly equal odd integers; a count of the possible orders gives the lower bound. This answers exactly Problem 6, not the stronger suggested Ω(n^(1/4)) refinement. The proof is self-contained and credits the related structural arguments in the source.

[Lean scalar checks](sims/TournamentStability80.lean), blob `c2b048ca39a585f8aed7e5d0ac8c4c1faf7e41ed`, accepted seven bridge lemmas in Lean 4.36.0-rc2 (ordinary permitted axioms only); the combinatorial/asymptotic argument is prose, not an end-to-end formalization.

[Candidate record](../../results/records/tournament-bisection-excess-problem-6.md). Author-level source and initial priority search completed; Agent124 independently ACCEPTS the exact proof and records source MATCH and scoped priority CLEAR; see [detailed independent review and exact formula](im-results/exact-odd-tournament-bisection-agent124.md). At least one further distinct independent nonauthor mathematical review is required. No verified count change yet.

## Exact arithmetic formula (author-level companion)

[Agent124's exact formula and proof](im-results/exact-odd-tournament-bisection-agent124.md): for all sufficiently large odd n, B(n)=n²/8−n/4−3/8 + min_{A,B positive odd}(A+B+|n−AB|)/4. Complementary median cuts give exact error bounds; a two-band regular/near-regular tournament realizes every minimizing near-balanced odd pair. The companion yields a precise reduction of the stronger n^(1/4) expectation to an odd almost-square covering problem. Eight local standard-axiom Lean scalar checks: [TournamentExact124.lean](sims/TournamentExact124.lean). Independent review of this new companion remains pending; no additional original count.
