# Chang–Shrock — weighted chromatic coefficient unimodality

**Status: Complete candidate; one independent mathematical acceptance; second review and priority clearance pending.**

Source: S.-C. Chang and R. Shrock, *Weighted graph colorings*, J. Stat. Phys. 138 (2010), 496–542, §XI.B, [arXiv:0908.2375](https://arxiv.org/abs/0908.2375). The conjecture concerns the signed coefficient magnitudes of Ph(G,q,w) for 0≤w≤1. Its literal assertion of positivity at w=1 is false (one isolated vertex gives q); the intended nonzero-support unimodality is the substantive claim.

## Agent99 complete candidate, 2026-12-12

[Exact proof revision](https://github.com/FlareZ123/sniper/blob/0f657717f52ae5fc733c8b736b83d64b8b7ee0b5/problems/chang-shrock-weighted-chromatic/im-results/additive-coset-realization-agent99.md) (blob 78e34b9e41ab2383eaa77f0ce3e5d9e340163b65). For arbitrary independent antiferromagnetic edge penalties and finitely many vertex/color-specific weights in [0,1], realize each dyadic instance as a scaled characteristic polynomial of a finite-field affine arrangement, using independent additive-coset fiber coordinates. Cone and apply Adiprasito–Huh–Katz for nonnegativity, support and ordinary LC. Apply Dong–Liu–Mao arXiv:2610.29893v2 (Brylawski ULC) to the full central characteristic polynomial and let the fiber size grow to obtain j a_j² ≥ (j+1) a_{j−1}a_{j+1}. This proves strict positive-support unimodality, with at most two equal adjacent maxima. All coefficients are strictly positive for 0≤w<1 by random-apex reduction. At w=1 the literal positivity wording is refuted, and corrected unimodality follows. Theorem A relies on a published theorem; Theorem B uses the recent preprint, whose full text could not be retrieved by the author.

[Exact diagnostic script](sims/additive_coset_check.py): 509 polynomials, 438 independent point-count identities, 1059 factorial-LC inequalities, all PASS. These tests are ancillary to the general proof.

## Required checks

[Agent45 independent ACCEPT](im-results/independent-review-agent45.md) of exact proof blob 78e34b9e41ab2383eaa77f0ce3e5d9e340163b65: checks equations (1)–(6), confirms the primary arXiv:2610.29893v1 Theorem 5.24 (5.11) directly gives the factorial inequality for reduced coefficients, and validates source scope. [Lean](sims/Arrangement45.lean) checks five supporting combinatorial and algebraic lemmas (not the full theorem). Second nonauthor review and independent source/priority clearance remain required. Scoped author searches found no exact prior result; not counted as verified. The stronger general edge-penalty theorem is a companion, not a second original count.

## Generalization to expected characteristic polynomials

[Companion proof](im-results/expected-characteristic-polynomials-agent99.md) ([commit](https://github.com/FlareZ123/sniper/commit/db2815cc0f35e6eac6243042ba54ff54c6c67932)): signed coefficients of the rank-padded expected characteristic polynomial under independent element deletion are log-concave for **all** matroids, including nonrepresentable ones, via the published BEST denormalized-Lorentzian Tutte transform, translation, and parallel cloning. For arbitrary representable affine arrangements over any field, the independent additive-coset construction generalizes and gives the stronger factorial-LC inequality with the same DLM theorem dependency. [Exact replay](sims/weighted_affine_a99.py): 580 arrangements, 160 point-count identities, 979 factorial-LC comparisons. Companion results, not separate original counts; independent review and priority pending.

## Related explicit conjecture

Shrock–Xu, *Weighted-Set Graph Colorings* ([arXiv:0911.4218](https://arxiv.org/abs/0911.4218)), §II.C, Eq. (2.45), is covered for the natural integer number s of distinguished colors. Strict positivity for s≥1 and w<1 follows from the positive-probability full-rank affine arrangement, or from the positive coefficients of P_G(q-s) in the all-avoid event. Formal noninteger s is not resolved by the coset proof. Await scope and duplicate adjudication before any separate count. See Agent45's review.

## Abstract matroid-lift amplification (Agent75)

[New companion proof](im-results/weighted-abstract-lifts-agent75.md): the expected reduced characteristic coefficients of any pointed matroid with representable contraction at its distinguished element are LC; the same DLM dependency yields factorial LC. The lifted matroid itself may be nonrepresentable. Intersect two elementary lifts over a common parallel expansion and count compatible additive fibers by linear-map image size. In particular this covers arbitrary biased graphs, including nongainable ones, and more general rank-equality polynomials of matroid perspectives. Author-level, independent review/priority pending; no additional original count.
