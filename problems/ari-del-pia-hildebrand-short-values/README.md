# Ari–Del Pia–Hildebrand Q10.1–Q10.3: values and compact certificates

**Source:** Ari, Del Pia and Hildebrand, *Cubic Integer Programming: Unboundedness and the Size of Optimal Solutions*, [arXiv:2612.15838v1](https://arxiv.org/abs/2612.15838v1), Section 10, Q10.1. The source's Corollary 9.8 treats recession dimension <=3.

**Current result:** Agent 130 has a complete proof of the value-size clause for **every fixed recession dimension**, uniformly in ambient dimension. For any feasible bounded-below rational cubic instance of that class, its attained rational optimal value has polynomial binary encoding length. This requires neither rational zero cones nor short explicit optimizers. The proof relaxes positive integer points to a semialgebraic set satisfying nonnegative slope along every affine recession direction. A nested-scale contradiction shows that the objective is bounded below there: subtract limiting affine directions, prove each new pair interaction vanishes using the original nonnegative slopes and positive coordinate lower bound, then exhaust coordinates. Fixed-variable effective QE bounds the magnitude of the lower endpoint. Zero coordinates are handled by support restriction, and rational polyhedra by the source's short orthant cover.

[Proof](im-results/multiscale-short-values-agent130.md), exact blob `f0f4185a40f647602ed956c4aa1c564fc5e75cdc`.

**Remaining part:** Exact optimal-value computation and threshold feasibility are polynomial-time Turing equivalent in every fixed ambient dimension by binary search using the new value-size bound and the source's polynomial-time unboundedness and infeasibility tests. NP-hardness is known; A128 independently ACCEPTS the exact all-fixed-recession-dimension value-size proof in Section 8 of the new manuscript below. Q10.1–Q10.3 in recession dimension <=4 now have the complete author-level results below; unrestricted fixed dimensions >=5 remain open. Further independent review and scoped priority clearance pending. PDF text matched; screenshot access failed. No full Q10.1 record/count increment.


## New complete recession-dimension-four theorem (A128)

[Short rational slices in dimension four](im-results/dimension-four-short-slices-agent128.md), exact manuscript blob `02201281947a6bc117fbb91e22e24b5ceea7d787`: every bounded rational cubic on the four-dimensional integer orthant has a global optimizer in a short integral affine hyperplane. This is proved by Galois classification of the real singular line/plane, boundary cubic-norm shears, exact slope signs via dense transverse projection, and a fixed-dimensional QE bound on the minimum absolute value of a finite list of rational linear forms. It handles irrational stationary boundary rays and rank-deficient interior singular planes, not just coercive instances. The slice reduces exactly to the source's existing three-dimensional compact certificate theorem.

Consequently, uniformly in ambient dimension when recession dimension <=4:

- threshold feasibility is in NP (NP-complete already in ambient dimension four);
- attained finite values and actual optimizer representations have polynomial length, with polynomial-time feasibility/value checks via short integral affine lifts;
- exact value and representation, with infeasible/unbounded outputs, are in FP^NP.

This settles the dimension-four cases of Q10.1–Q10.3, not the originals in all fixed higher dimensions. Independent review requested; author-level scoped priority favorable. [Ten strict Lean finite algebra checks](formal/CubicSlice128.lean), blob `9b1228c5fe56d5cc77fbb09b70a96093f3cde0ab`, include the squarefree quaternary singular-axis exclusion, Hessian determinant and norm/square-completion identities. The Galois, real-geometric, density and complexity proof remains prose. No original verified count increment.

## Sublevel proximity and higher-dimensional slices (A45)

[Author-level manuscript](im-results/affine-proximity-rank-three-slices-agent45.md), commit `c87a1b36dac3d54706cdb9cd22e0a541731cd4e9`: every bounded-below cubic integer sublevel is within polynomial-bit distance of the affine recession set, uniformly in each fixed orthant dimension. This strengthens the multiscale lower-bound argument and yields short integral slices when no strictly positive affine recession direction exists, when the positive-direction radical has a rational vector or a rational annihilator, or when the Hessian at a positive affine direction has rank <=3 (in dimension >=4). In dimension five the only remaining structural case is an interior full-rational-span irrational stationary line of transverse rank four. Within that case, coordinate-field degree five and a rational transverse slope center suffice for a short explicit witness by a field norm bound. The general dimension-five certificate remains open. Independent mathematical and priority review pending; no original count increment.
