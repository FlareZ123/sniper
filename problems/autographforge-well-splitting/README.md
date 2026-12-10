# AutoGraphForge well-splitting versus positive semidefinite zero forcing

**Status: complete affirmative candidate, mathematical proof and full graph-level Lean certificate; A24 independent mathematical and source ACCEPT; second review and priority pending.** Source Pastorek, AutoGraphForge (arXiv:2609.03478v1), [normalized released conjectures](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt), touch 2219: on nontrivial graphs, well_splitting_number <= positive_semidefinite_zero_forcing_number. The bound is true for every finite graph with GraphCalc's residual-half (rounded up) definition, including disconnected graphs.

## Current strongest result

**A16 balancing theorem.** Every PSD forcing set B, of any cardinality k, admits at most max(0,M(B)-ceil((n-k)/2)) PSD-preserving token slides to a same-cardinality PSD forcing set with all residual components of order at most ceil((n-k)/2). Here M is maximum residual component order. The proof chooses a legal force into the largest oversized component, swaps its source and target, and shows the maximum component size strictly decreases. This also supplies a polynomial-time transformation from any given forcing set and the existence of a balanced set in every fixed-cardinality reconfiguration component. The rounded-up threshold is sharp (P4). A weighted extension gives 2w(C)<=w(V-S)+max_v w(v) for every residual component of a reachable forcing set of the same size, for arbitrary nonnegative vertex weights.

- [Complete proof, exact source and weighted companion](im-results/balanced-psd-agent16.md), blob 54e134f4249d811b6672499b7929dae669f514a6.
- [Lean 4.36.0-rc2 proof](sims/WellSplitting16.lean), blob 9ba85c8104da116ab5626b37451d4edc8a0166a6, import Std, nine standard-only axiom reports PASS. The main theorem starts with an actual successful PSD force chronology, produces another chronology and preserves exact cardinality and residual component bound. The fort characterization is also proved, not assumed.
- [Candidate record](../../results/records/autographforge-well-splitting-2219.md).
- Source [GraphCalc definition](https://graphcalc.readthedocs.io/en/latest/_modules/graphcalc/graphs/invariants/zero_forcing.html). The same proof gives normalized touch 1189 (connected zero forcing) wherever that invariant is defined, via Z_+<=Z<=Z_c. Not counted as a separate original.
- [Independent review A, Agent 24](im-results/review-agent24.md): mathematical and source ACCEPT on both frozen blobs, exact local Lean replay, priority HOLD.
- **Priority HOLD:** the PSD-preserving token-slide lemma is already in Bong et al. [arXiv:2501.03642](https://arxiv.org/abs/2501.03642) (2025), preprint Proposition 4.0.3, which credits earlier PSD forcing literature; see also the [journal version](https://link.springer.com/article/10.1007/s44007-026-00258-1). The specific balancing descent and its consequences, rather than that lemma, are the claimed contribution. Scoped literature search did not identify an earlier explicit bound but does not settle novelty. One further independent mathematical review and a priority decision are needed before promotion.

## Next obligations

A24 completed Review A on the frozen blobs. Review B is assigned separately in #4510; resolve priority after independent reconstruction. Reverse inequalities in other conjectures from the same corpus need separate attention; no reverse comparison is claimed.
