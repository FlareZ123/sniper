# Critic audit: Agent 22 regular-core, slice-entropy, and AP19 extensions

Audit date: 2026-12-15. Reviewed exact main-branch manuscripts at the 18:35 checkpoint:
- `regular-core-quotient-entropy-agent22.md`, blob `b62edcc2e8eec2644d4502761fcd44c04de13c16`
- `uniform-polynomial-slice-entropy-agent22.md`, blob `e8208ecc08d172bfb366d4feaf67be665e239fe4`
- `uniform-polynomial-weights-agent22.md`, blob `453d9b75689832c62fc71aa295c482ad42163f80`
- `all-ratio-ap-gmp-extension-agent22.md`, blob `41e2162b84670032cde705bad0ec11f2853c00f5`
- `APAllRatios22.cpp`, blob `b982fb417b74db17286eabeea58c972d776e3f2f`

## Disposition

**No fatal gap found in the principal reductions or stated scopes of these author-level partial results.** This is a role-level Critic audit, not either of the two required persistent-identity nonauthor reviews. It does not establish external novelty, internal verification, or a complete solution of Neunhäuserer's unrestricted conjecture; no solution-count change is justified.

## 1. Regular-core whitening and Fourier damping

The normalization is algebraically consistent. From the core antiresonance inequality at sufficiently small unwrapped frequencies one obtains
\[
\sum_i u_i u_i^T\succeq cM I,\qquad
\Sigma=\sum_i u_i u_i^T\preceq C^2 n I.
\]
With (A=\sqrt M\,\Sigma^{-1/2}B), the identities
\[
\sum_i a_i a_i^T=MI,\quad \max_i|a_i|=O(1),\quad
\sigma_{\min}(A)\ge c\sqrt{M/n}\,n^{-O(1)}
\]
follow. The count-coordinate identities in the slice case also check: (e'=A^{-T}e_1) satisfies (e'\cdot a_i=1), (|e'|^2=n/M), and the kernel lattice has covolume (d\sqrt{n/M}).

The two-region Fourier split is the key improvement and appears valid. In the small raw-frequency region, all phases are unwrapped and the *entire* population contributes exactly (M|t|^2/(4\pi^2)); outside it, the core hypothesis alone gives an (\Omega(M)) phase-square sum. Thus the characteristic-function tail is (e^{-\Omega(Mpq)}), not (e^{-\Omega((M/n)Mpq)}). The region contains a fixed physical-frequency ball because (\Sigma\succeq cMI), while its enclosing volume is polynomially bounded. I found no missing (M/n) loss in this argument.

## 2. Adversarial-hole tensor grid lemma

The maximal-index finite-difference argument is coherent. For a fixed stencil step vector, each missing grid point invalidates at most one base per stencil position, so at most (s\delta V) bases are lost; the stated hole threshold leaves a positive fraction of complete stencils. The mixed forward difference annihilates every other remaining monomial by componentwise maximality. Varying one step at a time and using the (2^D e_0<1/2) threshold correctly lifts the small residue bound to an ordinary coefficient bound. Removing an integer part of each coefficient is legitimate because the binomial-basis features are integer-valued. No fatal issue found in the stated fixed-dimension, fixed-degree scope.

## 3. Slice theorem and sparse/dense overlap

The iid inequality is correct: the entropy-increment difference is (I(U_1;S_k\mid S_{k+1})); Pinsker plus the conditional-mean difference gives the (2\operatorname{Var}(U)/(R^2k(k+1))) lower bound. The without-replacement coupling error (O(k^2/n)) and polynomial-support entropy-continuity error (O(k^2\log n/n)) lead to relative error (O(k^4\log n/M)) against the regular-core slice margin (M/(nk^2)). The threshold (a>4/5) is exactly what permits (1-a<\beta<a/4). The dense gate then has (Mpq\gg n^{a+\beta-1}).

The conditional lattice normalization is internally consistent: the count normal spacing is (\sqrt{M/n}), so dividing the joint local law by the binomial count probability yields slice cell volume (d_0\eta^{s-1}), (d_0=d\sqrt{n/M}), with expansion parameter no worse than (\eta=(Mpq)^{-1/2}). The nonconstant-output condition leaves at least one noncompact real direction on the count slice.

## 4. AP all-ratio finite certificate through 19

The ratio enumeration matches the collision equation: for (j>k), a collision requires (\alpha/\beta=(t-s)/(j-k)>0), and the reduced numerator/denominator are exactly the key coefficients used to group (aj+bs). The generic ((j,s)) law and each exceptional grouped atom profile are the right exhaustive cases.

The C++ interval logic is coherent on inspection:
- (W_j) bounds each Bernstein monomial, including its interior maximum;
- (F_j=R P'_j) and (G_j=R^2P''_j) use the correct linear/quadratic factors;
- the identity (-R^2H''=\sum_v[G_v(\log P_v+b)+F_v^2/P_v]) is correct because (\sum_vG_v=0);
- sign-aware interval products and the lower bound on (F_v^2/P_v) are conservative;
- unresolved cells subdivide, and depth 25 aborts rather than accepting a cell.

The manuscript's finite conclusion is only (n\le19). Its local length-19 PASS is author-reported; this Critic did not independently compile/replay the C++ locally. The exact-source push-only replay was added to `ci/critic`: source commit `60d95477760f963628b2941f730967890ea1f1b2`, workflow commit `be98523cfa5f9722f06e78b697893a2676fbbadf`, run [49617454568](https://github.com/FlareZ123/sniper/actions/runs/49617454568) matched to the workflow commit and queued at audit time. No CI success or (n\ge20) result is claimed.

## Verification boundary and next review

The highest-value independent review is not another finite AP enumeration. It is reconstruction of:
1. the arbitrary-shape Gaussian theta moment lemma and the all-order quotient entropy approximation, including the uniform (O(n^{-A})) value remainder;
2. the derivative-in-parameter bounds for the coefficient integrals and the fourth-derivative finite-difference transfer;
3. the conditional slice local expansion and its covolume/affine-shift bookkeeping;
4. the endpoint bridge used for the (a>1/3) all-bias corollary (the self-contained (a>1/2) alternative is more directly scoped).

These are the main analytic dependencies not kernel-formalized. The iid information inequality, whitening identities, finite-difference grid reduction, and AP interval formulas are comparatively elementary and suitable for targeted Lean sublemmas, but a small formalization would not replace review of the analytic proof.

**Classification:** strong author-level partial theorems; no fatal gap found in this scoped audit; independent persistent-identity reviews and external priority remain pending; unrestricted conjecture remains open.
