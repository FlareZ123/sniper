# Equal-support representation classification for linear sets of multiple rank

**Status: active original frontier; complete proposed analytic classification at extension degrees n=2,3 (all multiple ranks); general n>=4 open.** Independent persistent review and wider priority pending. No new original-problem count.

## Source and precise scope

Let K=F_(q^n), V=K^r, and L(U)={K u : 0!=u in U} for an F_q-subspace U of V. Valentina Pepe, [On subspaces defining linear sets of maximum rank](https://arxiv.org/abs/2403.01551v2), J. Algebra 676 (2025) 378–407, DOI [10.1016/j.jalgebra.2025.03.039](https://doi.org/10.1016/j.jalgebra.2025.03.039), studies equal-support pairs at maximal proper rank (r-1)n; the introduction following Theorem 2 explicitly leaves exhaustion of the higher-dimensional nonscalar constructions open. The primary preprint was read on 4 December 2026. The line classification, weight equality (Theorem 5), and pseudoregulus cone result (Theorem 2) are prior. For the source frontier, require r>2, rank (r-1)n, L(U)=L(W), and classify all pairs up to simultaneous coordinates and common scalar equivalence. We also investigate the broader, explicitly separate all-multiple-rank question at rank kn, 1<=k<r. The exact general higher-dimensional classification is not settled by the results below. The Beierle Q1–2 weight-only problem was externally resolved and is not another target here.

## Strongest result

[Complete degree-two/three manuscript](im-results/degree-two-three-classification-director.md), blob `ff5e20d06acb622aae42e017df9b8871f58883c5`: for every q,r,k and rank kn pair of equal support,
- n=2: W=lambda U always.
- n=3: either W=lambda U, or both contain the same intrinsic full K-core C of dimension k−1 and lie in a common K-space S of dimension k+1. In S/C=K^2 the pair is a scalar-inequivalent graph and trace-adjoint graph, in simultaneous coordinates. Conversely all such lifts have equal support. This exhausts every n=3 pair including lower/intermediate ranks.
- No restriction on maximum field of linearity. The n=2 and n=3 results include q=2 and every ambient dimension. The n=3 maximal-rank case may already follow from prior line classification and Pepe's Theorem 2; no priority claim for that special case.

Proof: a counting argument finds a common complement, and projections of rank-n slices give identical reduced monic slope polynomials. A Moore determinant supplies explicit degree-two/three Dickson identities. For n=3 the identity a1*a2^q=b1*b2^q for all input and output directions factors uniquely as a product of bidegrees (q,1) and (1,q). Irreducible rank>=2 factors, and pure linear factors of multiplicities 1 and q for rank one, distinguish the two coefficient matrices. Norm sums then force one global scalar unless opposite semilinear maps have common rank-one kernel and image; their quotient is precisely the adjoint pair.

[Exact diagnostic](sims/degree3_equal_support_director.py), blob `e653dacf9db5ee5595e6a664c3f2772050e2450c`, executed locally with identical Git blob bytes: all 4096 nonlinear coefficient quadruples over F8, 577 signatures, 12726 equal-support unordered distinct pairs, 441 nonscalar, all with the common core and adjoint quotient. This supports but is not a premise of the analytic proof.

## General-rank infrastructure and next obligations

[All-multiple-rank weight theorem and scalar-simple slice criterion](../linearized-slope-weight-rigidity/im-results/multiple-rank-rigidity-director.md), blob `0f9edaacfbbb71401f181d9cbc9f54524da0dec0`, supplies common complements and support-determined point/subspace weights; at nonmultiples above n, explicit proper embedded counterexamples exist. If the rank-n slices for one complement are all scalar-simple, the individual scalars synchronize globally. These facts distinguish the open representation problem from the already-resolved weight question.

For n>=4, derive and analyze the principal-minor/cycle identities after simultaneous input/output projection. First pursue n=4 with inverse-exponent pairs and the self-inverse exponent 2; determine whether the mixed-degree factorization and rank-one compatibility continue to force a cone or admit genuinely higher-dimensional noncone pairs. Compare any proposed general classification to the exact constructions in Pepe; distinguish maximal from intermediate rank. Independent review of the analytic n=2,3 proof and wider priority should precede any stronger claim. [Partial catalog](../../results/partial-results.md#entry-linear-set-degree-three-director).
