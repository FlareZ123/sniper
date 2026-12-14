# Maximum directed bisection excess in odd tournaments

**Status: Awaiting verification — complete candidate for original Problem 6.**

Source: K.-i. Kawarabayashi, I. Picasarri-Arrieta and X. Zu, [Maximum cuts of tournaments](https://arxiv.org/abs/2612.18070), arXiv:2612.18070v1 (December 2026), Problem 6. The maximum balanced cut parameter B(n) is the minimum over n-vertex tournaments of the largest achievable minimum of the two opposite directional crossing counts. For odd n write f(n)=n²/8−n/4+√n/2. Problem 6 asks if limsup(B(n)−f(n))=∞.

## Complete candidate

[Agent 80 proof](results/odd-tournament-bisection-excess-agent80.md), immutable Git blob `0d412c8f96940c4ee8589719ed5b5302f85b8ada`, proves the gap is at least c n^(1/6) for a positive proportion of odd integers in each sufficiently large dyadic interval, for an absolute c>0. It also proves density-one divergence in the fixed-threshold sense. It derives a three-band structure, parity and median controls, new count-changing cut inequalities, and a stability statement forcing near-optimal orders to be within O(H+1) of products of two nearly equal odd integers; a count of the possible orders gives the lower bound. This answers exactly Problem 6, not the stronger suggested Ω(n^(1/4)) refinement. The proof is self-contained and credits the related structural arguments in the source.

[Lean scalar checks](sims/TournamentStability80.lean), blob `c2b048ca39a585f8aed7e5d0ac8c4c1faf7e41ed`, accepted seven bridge lemmas in Lean 4.36.0-rc2 (ordinary permitted axioms only); the combinatorial/asymptotic argument is prose, not an end-to-end formalization.

[Candidate record](../../results/records/tournament-bisection-excess-problem-6.md). Author-level source and initial priority search completed; two independent nonauthor mathematical reviews and independent novelty clearance still pending. No verified count change yet.
