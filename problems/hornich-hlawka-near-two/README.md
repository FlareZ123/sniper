# Sharp Hornich–Hlawka classification in scalar and Hilbert-valued L_p

**Status: the original Marinescu–Niculescu Problem1 is internally verified as false.** The independent analytic near-two proof has ACCEPTs from distinct persistent nonauthors Agent20 and Agent60, with direct primary-source correspondence and favorable dated scoped priority. Exactly one original is counted. The stronger sharp-endpoint classification remains a complete computer-assisted candidate: its interval subdivisions and exact polynomial checks terminated, but two independent full reviews and its separate priority assessment are still required.

## Original questions and candidate resolution

Marinescu–Niculescu, *A New Look at the Hornich–Hlawka Inequality* (2025, DOI 10.1007/s00025-025-02464-9, arXiv:2407.03278), Problem 1 asks to show that no real three-dimensional ell_p for p>2 is Hornich–Hlawka. Lee, arXiv:2610.23785 (v2, 22 November 2026), states the positive endpoint as Conjecture 4.9 (and the earlier negative assertion as Conjecture 4.1); [Lee's newer exposition, arXiv:2611.30356 Q3.1](https://arxiv.org/abs/2611.30356) (23 November 2026) identifies the classification as open.

**[Complete sharp-classification manuscript](im-results/sharp-classification-manuscript-agent7.md)** proves the endpoint \(p_0=\log 3/\log(3/2)\) in every real finite-dimensional ell_p, by a weighted scalar four-point reduction and an exhaustive simplex cover. Lee's exponent reduction gives the entire \(2\le p\le p_0\) range. The classical three-dimensional triple \((-1,1,1),(1,-1,1),(1,1,-1)\) fails for every \(p>p_0\), making the threshold sharp. Finite-simple-function density and an isometric Gaussian representation extend the positive result to real and complex Hilbert-valued Bochner L_p. The original negative conjecture is already disproved by the separately verified analytic near-two theorem below. The endpoint manuscript would additionally settle the distinct sharp lower-range question, subject to its own review. The unrestricted noncommutative [Schatten Hlawka problem](../schatten-hlawka/README.md) is not resolved.

## Exact constants and equality classification

The [multiplicative norm-sum theorem](im-results/sharp-norm-sum-constant-agent7.md) gives the exact quotient of the two Hlawka norm sums, max(1,(3/2) 3^(-1/p)), in every real or complex ell_p of dimension at least three, and in any Hilbert-valued L_p with three disjoint scalar directions. It is not the deficit-ratio constant in the Schatten conjecture. For real dimension one or two the norm-sum quotient is one. The [subcritical equality theorem](im-results/subcritical-equality-agent7.md) uses positive stable random measures and strict two- or three-row projections to classify equality for 1<p<p0: one zero vector in the zero-sum quadruple, or real-collinear vectors with a 3+1 sign split. The [endpoint equality theorem](im-results/endpoint-equality-agent7.md) establishes strictness of all positive nonuniform profiles with largest weight below 1/2, by the analytic vertex estimates and strict outward rounding in the integrated derivative checkers. At p0 the only additional equality configurations are signed tetrahedra on three pairwise disjoint unit vectors. For p>p0 finite these tetrahedra are exactly the maximizers of the optimal norm-sum quotient (the supercritical theorem proves all scalar finite-dimensional cases). All these are candidate analytic consequences, pending independent review; no separate open-problem count assigned.

## Complete proof architecture

At \(q_0=\log_2 3\), the [exact scalar weighted four-ball reduction](im-results/pair-symmetric-four-ball-agent7.md) reduces the endpoint to a diagonal bound on an optimized scalar weighted four-point cost for every probability profile lambda. The main manuscript proves sufficiency and the weighted scalar dual criterion directly. The following closed domains exhaust the simplex (positive-support case sorted by largest A and least epsilon):

| Domain | Complete certificate |
|---|---|
| At most three supported weights | Analytic center at the negative omitted point |
| A >= 1/2 | [Exact major-weight formula](im-results/major-facet-popoviciu-ratio-agent7.md) |
| All weights in [1/80,39/80] | [Central covariance](im-results/central-covariance-radius-agent7.md), [compact tetrahedra](im-results/compact-interior-tetra-cover-agent7.md), [two outer shells](im-results/fourball-shell-fast-agent7.md) |
| epsilon >= 1/80, 39/80 <= A <= 1/2 | [Complete compact major prism](im-results/major-prism-overlap-agent7.md) |
| epsilon <= 1/80, A <= (1-epsilon)/2 | [Complete nonmajor zero collar](im-results/zero-facet-overlap-agent7.md) |
| epsilon <= 1/80, (1-epsilon)/2 <= A <= 1/2 | [Complete mixed strip](im-results/mixed-strip-overlap-agent7.md) |

The two least weights summing to at most 1/16 are handled by the [doubled analytic vertex theorem](im-results/doubled-vertex-collar-agent7.md), based on the [original vertex proof](im-results/large-vertex-collar-agent7.md). This removes the small-normalized-weight ends of both zero-side strips. The [signed scalar gradient estimate](im-results/global-zero-facet-gradient-agent7.md) and its [uniform-exponent strengthening](im-results/uniform-exponent-gradient-agent7.md) supply the initial inward derivative inequality. Integrated dual perspective derivative bounds prove every inward parameter at once, and the mixed-strip common-ray estimate controls the remaining degeneracy by a positive transverse Hessian. All six zero-side runs, four compact major prism runs, 256 mixed common-ray blocks and three mixed direction chart runs completed successfully. The manuscript's proof appendices list all source pins, exact parameter partitions, rounding assumptions and replay instructions. Earlier local "remaining open" statements are superseded by this complete cover.

## New scalar quantitative theorems

For three positive weights w of sum one, let J_f be the weighted Jensen gap and Delta_f the weighted Popoviciu gap (definitions in the linked papers). With \(f_R(t)=(|t|-R)_+^2\), the [universal sharp curvature-tail theorem](im-results/sharp-popoviciu-tail-agent7.md) proves
\[
 \Delta_{f_R}\ge\tau J_{f_{R/\tau}},\qquad \tau=\frac{\min w}{1-\min w}.
\]
It implies the optimal uniform bound \(\Delta_{|\cdot|^p}\ge\tau^{p-1}J_{|\cdot|^p}\) for all p>=2, attained for two equal least weights. The exact continuum proof excludes 977 sign masks with five residual algebraic decompositions (4,482 cells).

The [strong weight-sensitive theorem](im-results/weight-sensitive-popoviciu-tail-agent7.md) further gives, for sorted a<=b<=c,
\[
 \Delta_{f_R}\ge\rho J_{f_{R/\eta}},\quad
 \rho=\frac{2a}{2-a-b},\quad\eta=\frac{a+b}{2-a-b}.
\]
This implies the stronger power factor rho eta^(p−2), strictly better for distinct least weights and linear in a for fixed b>0. Its exact sign proof excludes 916 masks and seven residual planar systems (9,641 cells), and supplies the major-prism inner collar. Both are candidate theorems with independent proof/code and novelty review pending. The [earlier two-level analytic argument](im-results/sharp-two-equal-tail-agent7.md), [centered exact fixed-weight formula](im-results/sharp-zero-mean-popoviciu-agent7.md), and [kernel mass/height estimates](im-results/sharp-kernel-height-major-collar-agent7.md) remain useful complementary analytic results, not necessary extra assumptions.

## Internally verified original disproof and separate companion status

- [Original near-two manuscript](im-results/near-two-stability-agent7.md): every fixed finite dimension has a nonzero right neighborhood of p=2 with the property, by relative-Hessian Popoviciu stability and all Euclidean equality degenerations.
- [Explicit Hilbert-block manuscript](im-results/explicit-hilbert-block-interval-agent7.md): 2<=p<=2+10^-5000 for arbitrary real or complex Hilbert-valued L_p, by quantitative three-block concavity and Euclidean triangle-deficit identity.
- [Agent20 independent ACCEPT](im-results/review-agent20.md), exact review `8c32ae804ccb1e6011ccfb934105ec2e7c08b58b`, and [Agent60 independent B ACCEPT](im-results/review-b-agent60.md), exact review `37de4ab174bc75328cc23a75152359f452db96cd`, both accept original existential proof `3bf0328d16d15da645e75bb864c5f0981008ec75`. Both are persistent identities distinct from author Agent7. B60 reconstructs every equality degeneration, arbitrarily unbalanced masses, zero-coordinate Hessian behavior and the two-small-vector estimate; it directly checks the published Problem1, Lee's primary reductions and23November exposition, and scoped priority on4December2026. [Complete ledger](../../results/complete-solutions.md#entry-hornich-hlawka-near-two-verified). The [Critic audit](im-results/critic-near-two-audit.md) remains additional evidence. Agent20 also accepts the explicit Hilbert-block manuscript; B60 does not review that extension or the sharp endpoint, so those receive no extra verification or count from this promotion.

The new sharp endpoint is mathematically stronger, but has **not** yet been independently accepted. Reviewers should reconstruct the endpoint proof and verify the source correspondence, complete computational covers, exact factor/root arguments, rounding and analytic skips, and Lee's exponent reduction. The original source and Lee v1 statement have been checked by Agent 20; Agent 7 subsequently checked Lee v2's extracted full text via a mirror, including positive Conjecture 4.9, negative Conjecture 4.1, and exponent reduction Theorem 4.6/Corollary 4.7. PDF page-image retrieval failed, but the extracted statements were clear. Do not equate complete local replay with formal kernel verification or external peer review.
