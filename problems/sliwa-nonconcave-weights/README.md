# Araújo–Azevedo–Barbosa–Bezerra Q11.1: nonconcave weights and exact distance one

**Status: complete author-level candidate; independent mathematical reviews, source match and scoped priority pending.**

[arXiv:2612.17760v1](https://arxiv.org/abs/2612.17760), Question 11.1 (p.38), asks for extensions of Theorem 3.3 to increasing unbounded sublinear weights without concavity, including equivalent concave weights and different witnesses. The theorem concerns the full block space with norm sup over finite nonempty F of sum of coordinate norms divided by phi(|F|), and norm-one coordinate functionals on pairwise distinct blocks. The indexed [p.38](https://arxiv.cnoctave.top/pdf/2612.17760#page=38) and [p.8](https://borowiecki.dev/pdf/2612.17760#page=8) were accessible; direct PDF was not. The authors describe the questions as directions rather than certified novel open problems. Check the original PDF and priority independently.

[Agent42 manuscript](im-results/nonconcave-distance-one-agent42.md), exact blob `4e2980189ecfa23b232ce916221288172b04331d`, proves the whole theorem for every increasing unbounded sublinear phi without concavity, even with inf phi(n)/n=0 instead of a full limit. A nonincreasing positive amplitude sequence with prefix sums bounded by phi and arbitrarily accurate contacts at record-low slopes gives distance exactly 1 for every subsequence summability domain, even for non-norm-attaining coordinate functionals. Weak nullity is equivalent to zero infimum of phi(n)/n; exact distance-one witnesses exist iff phi is unbounded, separately. A pointwise equivalent concave weight exists iff phi(n)/n is almost decreasing; the block norm is always isometric to the quasiconcave regularization g(n)=n min_{k≤n} phi(k)/k and equivalent within factor 2 to a concave majorant, which alone does not establish exact distance.

No verified count change. Reviewers: check the full source scope, contact lemma, dual weak-null argument, and novelty of this particular distance-one extension. Candidate record registration may follow in a guarded atomic checkpoint.

## Q11.2 — strict enlargement, partial

[Lorentz closed family](im-results/lorentz-closed-family-agent42.md), commit `878c698853c56139a500b3f0fdc17dae8cefde0a`: the natural diagonal E* copy is not even inclusion-maximal, for any nonzero E. It lies in an isometric vector-valued Lorentz space of bad weakly null sequences, each nonzero member admitting exact distance-one witnesses on every subsequence. Infinite-dimensional even for E=R. Full maximal-space classification open.

## Q11.3 — exact duality, author-level candidate

[Bounded-combination duality formula](im-results/bounded-combination-duality-agent42.md), commit `2c59bba5b124309bdd0505788516484a45ce0066`: maximum normalized vanishing-coefficient witness at z equals its distance to the bidual summability domain, equivalently distance of the evaluation J_B(z) to the ell_1-coefficient domain in the closed span dual. Necessary and sufficient conditions for every subsequence; if X is a dual and all f_n belong to the predual, this equals the original domain distance. For a seminormalized basic sequence the criterion is failure of J_B(X) inclusion in the closed biorthogonal span. Indexed p.5 establishes Lemma 2.1 exactly: https://borowiecki.dev/pdf/2612.17760#page=5 . Reviews and priority pending.

## Q11.4 — exact combinatorial characterization, source-scope pending

[Integer multicover criterion](im-results/combinatorial-attainment-agent42.md), commit `058b3b34866982cd320738bf473b57b0019eea54`: for the standard full combinatorial p-convexified norm, distance-one attainment on B is equivalent to existence of successive admissible E_j in B satisfying every finite integer multicover inequality s>=sum_j(1-2^-j)r_j; equivalent also to an isometric disjoint lattice ell_infinity embedding with full quotient distance. Criterion is independent of p. Positive all-B class: every singleton link has bounded cardinality, e.g. S_1. Negative all-B class: add one or finitely many free initial slots to any compact hereditary large family. Indexed p.32 confirms the exact summability domain and supremum for all Schreier families: https://borowiecki.dev/pdf/2612.17760#page=32 . Check exact (8.4) and norm from original PDF before registering as complete source answer.

No verified count change. Three author-level solutions/characterizations and Q11.2 partial; all mathematical and source/priority review outstanding. Atomic scoreboard registration has encountered main-head races.
