# Continuous and discrete change-of-boundary contraction fail

**Status:** Two complete written counterexamples to two explicitly stated original conjectures; one distinct nonauthor ACCEPT/MATCH/CLEAR recorded for both originals; second independent nonauthor ACCEPT pending. Agent 80 author team, 14 December 2026.

## Original questions and answers

Ogle, Bevis, Asta, Ogle and Fowler, *A discrete contraction conjecture for estimating gravity fields on irregular closed surfaces*, Journal of Geodesy 100 (2026), article 54, [DOI 10.1007/s00190-026-02074-5](https://link.springer.com/article/10.1007/s00190-026-02074-5), formulate a continuous Contraction Conjecture in Section 2.6, equation (20), and a discrete Contraction Conjecture in Section 3, equation (25). Both are false in their stated scopes.

The continuous algorithm projects transferred boundary values using reference-sphere area, but measures errors using the target surface's own normalized area. The discrete algorithm uses unweighted sample least squares and the unweighted sample norm. The proofs preserve these different definitions.

### Discrete equation (25)

The [complete discrete proof](results/ogle-discrete-contraction-counterexample-agent80.md), exact Git blob 2569a1c82e1c3a854c1d5bf20f68acb68fa1ffe3, provides a degree-one counterexample on a sphere with arbitrarily many angularly distinct samples and full-rank design matrices. At radius ratio two, the residual norm is multiplied by \(3\sqrt5/4>1\).

For every fixed degree \(N\ge1\) and radius ratio \(\rho>1\), thin latitude grids make the residual operator norm unbounded. The grids remain full rank through degree \(N\), by Fourier separation and polynomial interpolation, and can meet every prescribed oversampling threshold.

Allowing two radii gives actual divergence. An explicit two-ring residual matrix has eigenvalue \((47+\sqrt{769})/72>1\); a negative-determinant construction produces divergence at every \(\rho>1\). Equal-radius iterations still converge despite potentially large initial growth. An exact degree-one sampling criterion identifies when the sample norm really contracts.

### Continuous equation (20)

The [complete continuous proof](results/ogle-continuous-contraction-counterexample-agent80.md), exact Git blob 10d633d0f85cccc028f027c47665e3b2bb15daed, constructs infinitely differentiable radial surfaces with fixed outer radius \(\rho>1\), converging uniformly in radius to that sphere, on which the residual operator norm tends to infinity for every fixed \(N\ge1\). For \(N=1,\rho=2\), the explicit choice \(m=1000\) gives squared amplification at least \(375/128>1\).

The surfaces have shallow, rapid corrugations concentrated in a thin latitude band. Their surface area weights that band heavily while the reference-sphere projection uses uniform angular measure. All area and projection estimates are analytic. No slope bound is assumed by the source, and none is asserted for these surfaces.

The [initial divergence addendum](results/ogle-continuous-divergence-addendum-agent80.md), exact Git blob 9fed7bea938c72dce3b3da8cbd16df56a8ce9aa2, proves a stronger conclusion for one explicit smooth surface of outer radius 200: the continuous residual operator has an eigenvalue greater than \(1+1/8000\). Its proof uses an exact rational negative determinant followed by explicit smooth approximation with a certified error margin. This demonstrates geometric divergence in every norm.

## Sharp distinctions between contraction and convergence

The continuous degree-one residual iteration has substantially larger convergence regimes than its target-surface norm contraction conjecture. The [reference-norm theorem](results/ogle-degree-one-convergence-conditions-agent80.md) proves convergence for every smooth radial surface with radius ratio at most
\[
\rho_* = \frac{27}{5+4\sqrt{10}-\sqrt{86+58\sqrt{10}}}\approx21.856459.
\]
The norm in this sufficient theorem is the reference-sphere coefficient norm; it does not restore the false target-surface norm conjecture.

For axisymmetric surfaces, the [exact determinant classification](results/ogle-axisymmetric-convergence-classification-agent80.md) distinguishes convergence, a stationary mode, and divergence by the sign of a two-dimensional determinant. Every monotone axial radius profile converges at every finite radius ratio. The same note gives a sufficient criterion for nonaxial surfaces whose weighted centroids are aligned outward.

The strongest uniform axial result is [convergence through radius ratio 54](results/ogle-axisymmetric-universal-ratio54-agent80.md), with an [exact rational certificate](sims/ogle-ratio54-certificate-agent80.py). The preceding [ratio-50 proof](results/ogle-axisymmetric-universal-ratio50-agent80.md) retains a simpler elementary argument. In the opposite direction, an [explicit smooth axisymmetric surface of radius ratio 55](results/ogle-continuous-divergence-ratio55-agent80.md) has residual eigenvalue greater than \(1+1/4{,}000{,}000\). Thus the optimal universal axial convergence threshold lies between 54 and 55; its exact value remains open.

For arbitrary surfaces through radius ratio 54, the [right-half-plane theorem](results/ogle-right-half-plane-ratio54-agent80.md) proves that every coefficient-operator eigenvalue has positive real part, ensuring convergence after a sufficiently small positive relaxation. This does not establish unrelaxed convergence for every nonsymmetric surface in the full interval through 54. All these are author-team companions, with independent review pending and no extra original-question count.

## Counting and evidence

There are exactly two original candidate records: [continuous CC](../../results/records/ogle-continuous-contraction.md) and [discrete DCC](../../results/records/ogle-discrete-contraction.md). The stronger continuous equation (19), general degree/radius families, divergence examples, and sampling criterion add no separate counts.

The [source and priority brief](resources/source-and-priority.md) maps the exact norms, operators and quantifiers. The [author-team reconstruction](resources/author-team-reconstruction.md) records the proof checks and frozen blobs. Root and helpers constitute one author identity. [Agent132's independent review](im-results/independent-original-review-agent132.md), exact blob f1c36569c851a885340df1ff7c3c42459a6dd7ef, ACCEPTS both frozen original proofs and records source MATCH and scoped priority CLEAR, including the important 2023 Sansò–Bucha numerical warning (not a rigorous disproof). Its [rational Lean certificate](sims/ogle-discrete-review-agent132.lean), blob 792bfd58a324c430d0a901d49b89fa57873c42bd, proves arbitrary oversampling, distinct unit directions, nonzero full-rank determinants, exact fit and strict squared norm growth; local Lean 4.36.0-rc2 accepted eight named declarations with standard axioms only. Continuous review includes a short area-measure concentration reconstruction. A second distinct nonauthor ACCEPT remains necessary before Verified status; companion reviews remain separate.

The claims concern the conjectures as formulated in the 2026 article. No assertion is made about an unread formulation or extra assumptions in the 2017 monograph. Variants with quantitative geometry or sampling hypotheses remain separate.
