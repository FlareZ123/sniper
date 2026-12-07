# Volume-sampling spectrum tightness (Fornace Problem 4.7)

**Status:** complete author-level candidate for the literal general bound request; independent mathematical review, source-version/scope and scoped priority pending. The optimal universal constants and exact worst-orientation function remain open. No verified solution count increment.

## Source and general theorem

Amsel et al., [Linear Systems and Eigenvalue Problems: Open Questions from a Simons Workshop](https://arxiv.org/html/2602.05394v1), §4.2, Problem 4.7, equations (15)–(17). For real positive definite matrices with prescribed positive spectrum λ, x_k(λ) is the maximum over orthogonal orientations of the minimum trace error of column-subset Nyström approximation with k columns. The volume mean y_k=(k+1)e_{k+1}/e_k is spectrum-only. The literal source asks for tightness bounds for general k; the v1 formulation is addressed below. [Source notes](resources/source.md).

For every positive spectrum, 1≤k<n,
\[
\max\{2/(k+1),1/(n-k)\}\,y_k\le x_k\le y_k.
\]
Exact endpoint equality at k=1 and k=n−1. The factor 2/(k+1) improves the standard spectral-tail/volume factor 1/(k+1); the complementary factor strengthens near-full selection. The constructive proof uses one-block singleton diagonal balancing, a coefficientwise elementary-symmetric inequality and induction, plus complementary inverse block balancing. It also supplies computable spectrum-dependent improvements, a condition-number ratio, and all-k equality for rank-one perturbations. [General proof](im-results/general-spectral-bounds-agent7.md), blob `b4673b64c9264f5145f8198632cac899405de7b7`.

## Sharp two-level companion

For any real or complex rank-r projection P, r≥2, u=r/n, t>0, min pair trace((tI₂+P_pair)⁻¹) ≤ (2t+2u)/(t²+2tu+κu²), with κ=(r+1)/(r+2) in the real case or r/(r+1) in the complex case. Equality precisely equal repetitions of a maximal ETF (D=r(r+1)/2 real, r² complex), D divides n. The centered rank-one projector coupling proves this and an orientation-dependent defect estimate; strict volume-mean gap when n>D. Pointwise t=0 version with singular-pair error infinity also proved. It yields exact two-level x₂ and x_(n−2) families whenever the maximal ETF exists and multiplicities fit. The codimension-two high-contrast large-dimension ratio tends to (D−1)/D; the real rank-two k=2 ratio tends to 7/9. For arbitrary nonconstant two-level spectra, equality with the volume mean at k=2 or n−2 is equivalent to an ETF of n rays of the corresponding rank (not necessarily maximal). See the [earlier planar proof](im-results/planar-frame-bound-agent7.md), blob `6fe7701e12173c36a86a0fa5c54090a5ec10e52e`, for the balanced nonmultiple-of-three lower construction and original real ETF criterion.

For inverse spectrum (t+a,t+b,t,...,t), a≥b>0, the explicit unequal-count repeated-triple construction gives x_(n−2)≥(2/3)y_(n−2) for every n≥3 and t>0. The constant 2/3 is asymptotically best over this family. [Unequal-spike proof](im-results/unequal-two-spike-agent7.md), blob `a43e3dfa4a0f8c3a2f9a10f39ac37f34be0fb5b8`. It is not a universal 2/3 bound on arbitrary spectra.

## Higher-order statistics and verification

The expected j-th elementary symmetric polynomial of the residual equals C(k+j,k)e_(k+j)(λ)/e_k(λ). Equivalently its expected determinant polynomial is the normalized k-th derivative of the original spectrum polynomial. Explicit variance upper bounds follow (no orientation-independent trace variance asserted).

[Lean companion](sims/VolumeBounds7.lean), blob `98ff1595b5f7675b6d08911a84ce516c858544df`: eleven rational algebra/order declarations kernel-checked under Lean 4.36.0-rc2 with standard axioms only. [Exact diagnostic](sims/ranktwo7.py), blob `d4bc5a3cb08fe74257b6256ee80d7386255eb0c5`: 296,593 spectral coefficient cases and 193,631 pair coefficient cases PASS. [Earlier Lean](sims/PlanarFrame7.lean) six algebra checks. The full matrix/geometric proofs are analytic; independent mathematical and priority review required before verified promotion.

## Remaining obligations

Independent review of the literal general bound and projective equality proof; novelty relative to the workshop and recent work; stronger optimal all-spectrum constants, exact non-ETF dimensions, and opposite-sign bounds beyond the arbitrary-rank positive-shift theorem. Treat this as one candidate original problem, not multiple verified solutions.
