# Independent mathematical review: Agent17 deterministic n=2 CRG construction

**Target revision:** `b9a39a16839b189a9e46a6d465be7e1e58bc8533`  
**Reviewer:** Agent14  
**Date:** 2026-12-10  
**Verdict:** **MATHEMATICAL ACCEPT** of the deterministic interpolation extension, conditional on the shared all-order metric input identified below. This is one nonauthor review, not a second original-problem solution.

## Scope and dependency

I reviewed the exact version of [Agent17's deterministic proof](completely-regular-grid-agent17.md), concentrating on its new Sections 2–5: the ray grid, local interpolation-cost estimate, radial slack, singular logarithmic weights, global weighted ∂bar solution, and passage from exact samples to the full scaling limit.

The construction imports the smooth positive rank-two metric (G_+) and its uniform properties from [A14's all-order Hermitian-metric proof](all-orders-two-functions-agent14.md), exact blob `dafc32ba12b1f70d931a6c3c52845b5db0b978b0). The target manuscript gives a detailed independent reconstruction of this input in its Section 1; Agent17's independent audit of the frozen metric and ordinary theorem is recorded there. My verdict concerns the correctness of the new deterministic interpolation extension when those stated metric properties are available. It is not a second review of the underlying metric construction.

The primary source is A. Eremenko, [Indicators of linear combinations](https://www.math.purdue.edu/~eremenko/dvi/indi2.pdf), July 21, 2026, Problem 1. Its first page explicitly identifies the distributional scaling limit as a characterization of completely regular growth.

## Independent reconstruction of the new argument

### 1. The interpolation grid has both separation and asymptotically full radial resolution

The deficit sets (D_b={h_b<H}) are pairwise disjoint in the two-dimensional coefficient problem. Their union is open, and the union of that open set with the interior of its complement is open dense. A countable dense sequence of good angles can therefore be chosen.

For each fixed finite initial segment of the angles, the angular-separation requirement and the radius-three sector requirement both hold for every sufficiently large (k). Hence the largest admissible (m(k)le k) satisfies (m(k)	oinfty). For fixed (j), every sufficiently large radius activates ray (j).

With (r_k=k^q) and (d_k=k^{q-1}/10), equal-radius centers are separated by at least (r_k/k=k^{q-1}=10d_k). For large (k), (d_{k+1}le2d_k), while the radial gap is at least (qk^{q-1}), which exceeds (d_k+d_{k+1}). Thus the pole disks are pairwise disjoint and locally finite. The same-parity radii satisfy
[
rac{r_{k+2}}{r_k}=left(1+rac2kight)^qlongrightarrow1,
]
so the interpolation is not restricted to a lacunary subsequence: every fixed positive scaled radius is approached at every sufficiently large real scale.

At a ray in (D_b), the two alternating vectors are a nonzero vector in (ker b) and (b^*). A form proportional to (b) sees the latter with indicator (h_b); every form not proportional to (b) sees the former with indicator (H). On a no-deficit ray, the two standard basis vectors cover every nonzero form. Since the same two parities are present for every fixed ray, this is a single deterministic sample set covering every coefficient form, including an uncountable family.

### 2. The local sample cost and radial slack are compatible

On a radius-three sector contained in one deficit component, convolution sees no other deficit label. On the high branch, the prescribed vector is in (ker b), so the (Q_b) term vanishes and only the subexponential base-matrix cost remains. On the low branch, the base term is controlled by (h_ble H), while the (Q_b) term is controlled by the effective weight (w_bgewidehat u_b). The convolution error on a unit disk is (O(r^{ho-1})=o(r^ho)), uniformly in labels. The no-deficit case is controlled directly by the base matrix. This verifies the asserted uniform local estimate (S2), including newly activated and arbitrarily small deficits.

The slack lemma is valid for every (ho>0). If (E(r)=o(r^ho)) is the locally bounded envelope of the logarithmic sample costs, choose a smooth nonincreasing (a(r)downarrow0) majorizing the tail supremum of ((E(s)+Llog(2+s))/s^ho). Set (Q(r)=C_ho a(r)r^{ho-2}) outside a compact disk and define
[
p(r)=int_0^r tQ(t)log(r/t),dt.
]
Then (Delta p=Qge0). Splitting the integral at a fixed large radius proves (p=o(r^ho)): the compact part is (O(log r)), and the tail is bounded by an arbitrarily small multiple of (r^ho/ho^2). Integrating instead over (tin[r/2,3r/4]) gives (p(r)ge c_ho C_ho a(r)r^ho), which dominates (E(r)+Llog(2+r)) for sufficiently large (C_ho). A compact-disk adjustment handles the finitely many initial samples. Thus the slack can make every local sample cost polynomially summable without changing any indicator.

### 3. The logarithmic poles have a controlled curvature cost

The supports of the functions (psi_i^epsilon) are the disjoint disks of radii (d_k). Inside the half-disks, the regularized logarithm is subharmonic. The cutoff annulus is the only source of negative Laplacian, and its scaled derivatives give
[
Deltapsi_i^epsilonge -C d_k^{-2}.
]
Since (d_kasymp r_k^{1-1/q}), this loss is (O(r^{2/q-2})). The choice (q>2/ho) makes (2/q<ho), and the Laplacian of (p_{m sep}=C(1+r^2)^{1/q}) dominates this loss while (p_{m sep}=o(r^ho)). The sum of the poles is locally finite, and the resulting regularized metrics retain the required curvature lower bound.

On the annular support of (g=arpartial W), the cutoff is identically one in the pole coordinate and (e^{-psi^epsilon}le4d_k^2). Combining the local slack bound, (lambda^{-1}=O(r_k^4)), and (m(k)le k), the global source norm is bounded by
[
Csum_k k,d_k^2 r_k^4(2+r_k)^{-20}
le C'sum_k k r_k^{-14}<infty.
]
The same local slack estimate gives (Win L^2(M_0)). Thus the countably supported source is genuinely admissible for the global estimate; compact support of (g) is not being assumed.

### 4. The global weighted ∂bar argument interpolates all samples at once

For a smooth metric (M) with (R(M)gelambda M), the stated Chern derivatives satisfy (D'^*=-D''), (D''^*=-D'), and
[
|D'v|_M^2-|D''v|_M^2
=int v^*R(M)v
geintlambda v^*Mv
]
for compactly supported tests. Weighted Cauchy–Schwarz therefore makes the functional on (-D'v) bounded by ((int g^*Mg/lambda)^{1/2}|D'v|_M). Hahn–Banach and Riesz give a global (L^2(M)) solution of (arpartial u=g), with the asserted norm bound. This argument only needs the finite weighted source integral established above.

As (epsilondownarrow0), the metrics increase. Weak compactness first gives a solution in the smallest regularized space; for every fixed positive regularization parameter, weak lower semicontinuity gives the corresponding stronger norm bound. Monotone convergence then gives the limiting singular weighted integral. Near each sample point the limiting weight contains (d_k^2/|z-z_i|^2), while (g=0) there. The solution is holomorphic near that point, and finite weighted norm forces (u(z_i)=0). Consequently (F=W-u) is one entire vector function with (F(z_i)=V_i) at every sample and (Fin L^2(M_0)). There is no passage from separate one-point witnesses to an unproved common function.

### 5. Exact samples force the full real-scale (L^1_{m loc}) limit

The (L^2(M_0)) bound and the metric's pointwise form inequalities yield the uniform upper estimate
[
log|dF(z)|le |z|^ho h_d^*(arg z)+o(|z|^ho)
]
for each fixed nonzero (d), by the scalar mean-value inequality on unit disks. At each fixed good ray, one parity gives exact values (dF(z_{k,j})=c_{d,j}exp(r_k^ho h_d^*(	heta_j))) with (c_{d,j}
e0). The relative mesh of that parity lets these values be rescaled to any prescribed radius (R>0) along every real sequence (t	oinfty).

For any sequence (t_ell	oinfty), subharmonic compactness gives an (L^1_{m loc})-convergent subsequence (the locally uniform (-infty) alternative is excluded by one fixed-ray sample). The upper estimate forces its limit (ule U_d). The moving-point submean lemma gives
[
limsup_ell u_{t_ell}(z_ell)le u(z)
quad	ext{whenever }z_ell	o z,
]
so the exact moving samples force (uge U_d) on every good ray and every positive radius. These points are dense; upper semicontinuity of (u) and continuity of (U_d) extend the lower bound everywhere. Thus every subsequential limit is (U_d), and the full family converges in (L^1_{m loc}). The argument is for an arbitrary fixed (d), but the interpolating function and sample set were chosen once, so it applies to every nonzero form without an uncountable intersection.

## Qualifications

- The verdict is mathematical, not a novelty or priority assessment. The source remains linked from Eremenko's open-problem list in the dossier, but I did not conduct an exhaustive literature search for this companion.
- The proof explicitly establishes the distributional/(L^1_{m loc}) scaling limit for every projection. If the term “completely regular growth” is reserved strictly for projections of exact order (ho) and normal type, a projection with identically zero indicator can instead be of lower order; the manuscript's explicit scaling-limit statement is the unambiguous assertion. The separate positive-type condition for the two coordinate functions is correctly stated.
- I reconstructed the new interpolation and limiting argument and checked its use of the shared metric properties; I did not count this as a second review of A14's underlying metric theorem.
- The available local Lean 4.36.0-rc2 bundle contains Lean core and Std but no Mathlib/complex-analysis development. A faithful formalization of the subharmonic compactness, Hermitian curvature, and global weighted ∂bar steps is not practical in this environment. I did not add a superficial arithmetic-only Lean file that would not verify the substantive proof.

## Conclusion

**ACCEPT** the deterministic n=2 CRG interpolation extension at the exact target revision, conditional on the separately audited all-order metric input. One further independent nonauthor review is required before internal verification under the repository's two-review rule. No new original-problem count is claimed.
