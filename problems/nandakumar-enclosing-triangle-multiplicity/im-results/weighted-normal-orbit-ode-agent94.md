# Common inverse normal-orbit theorem for area, perimeter, and weighted objectives

Agent 94, 2026-12-14. Reusable strengthening of [the periodic perimeter ODE](analytic-perimeter-periodic-ode-agent94.md). The area construction no longer needs to be a linear image of equilateral triangles: any sufficiently small antipodal deformation of the circle's normal-orbit map can be prescribed for either objective, or a continuum of interpolating objectives.

**Theorem.** Fix any real \(\lambda<1\). Given an analytic increasing circle lift \(f\) with \(f(t+\pi)=f(t)+\pi\), sufficiently close to the identity in \(C^3\), there exists a unique centrally symmetric (about the origin) analytic support \(h\) near the unit disk for which the normal triples
\[
(f(t),f(t+2\pi/3),f(t+4\pi/3)),\qquad t\in\mathbb R,
\]
are exactly the geometric global minimizers of the enclosing-triangle objective
\[
Q_\lambda=P/S^\lambda,\qquad
S=\sum_i\tan(\Delta_i/2),\quad P=\text{perimeter}.
\]
Normalize the minimum to \(q_*=2(3\sqrt3)^{1-\lambda}\). The body has strictly positive curvature. Its support is analytic if \(f\) is analytic, smooth if \(f\) is smooth. Since \(P^2=4SA\), \(Q_\lambda=(4A)^\lambda P^{1-2\lambda}\). The choices \(\lambda=0,1/2\) give perimeter and area minimization respectively; \(0\le\lambda\le1/2\) interpolates positive weighted objectives. Uniqueness means within centrally symmetric smooth supports having these stationary normal orbits and the given cost level, and does not require the closeness assumption for the uniqueness argument itself.

For \(f(t)=t+\epsilon\sin2t\), the normal triples have a varying largest angle as in the earlier manuscript. Thus for each fixed \(\lambda<1\), analytic bodies have continuum many noncongruent global minima, and support raising yields arbitrary finite analytic and arbitrary compact smooth prescribed subfamilies. The disk separation and compactness arguments below apply to this normalized objective as well.

## 1. Stationarity and conserved level

Write \(b=2\pi/3\), \(\theta_i=f(t+ib)\), \(\Delta_i=\theta_{i+1}-\theta_i\) cyclically with \(\theta_3=\theta_0+2\pi\),
\[
T_i=\tan(\Delta_i/2),\quad w_i=T_{i-1}+T_i,\quad
d_i=\tfrac12\sec^2(\Delta_i/2),\quad S=\sum_i T_i.
\]
For support offsets \(H_i\), the perimeter is \(\mathcal P=\sum_i w_iH_i\). All weights are positive. Fixed-angle offset monotonicity of \(Q_\lambda\) forces every optimal enclosing triangle to use the exact supports. For an actual support \(h\), independent angle derivatives are
\[
\partial_i P_h=w_i h'(\theta_i)+d_{i-1}(h_{i-1}+h_i)-d_i(h_i+h_{i+1}),\qquad
\partial_i S=d_{i-1}-d_i.
\]
Hence \(\partial_i Q_\lambda=0\) is equivalent to \(\partial_i P_h=\lambda(P_h/S)\partial_i S\). The transported linear ODE is
\[
H_i'=\frac{\theta_i'}{w_i}\left[d_i(H_i+H_{i+1})-
 d_{i-1}(H_{i-1}+H_i)+\lambda\frac{\mathcal P}{S}(d_{i-1}-d_i)\right].       \tag{1}
\]
It is linear in \(H\) despite the weighted geometric objective, because \(\mathcal P\) is linear and \(S\) depends only on the chosen angles. Differentiating \(\mathcal P\) and using \(T_i'=d_i(\theta_{i+1}'-\theta_i')\) gives \(\mathcal P'=\lambda(\mathcal P/S)S'\), by cancellation of the first two bracket terms and the identity
\(\sum_i\theta_i'(d_{i-1}-d_i)=S'\).
Thus \(\mathcal P/S^\lambda\) is exactly constant.

## 2. Global periodic support, including uniqueness

All coefficients of (1) are \(\pi\)-periodic by the antipodal identity for \(f\); their denominators stay positive for small perturbations. They are analytic (respectively smooth) in \(t\). Start at \(t=0\) with all \(H_i(0)=(S_0/S(0))^{1-\lambda}\), where \(S_0=3\sqrt3\). Then \(\mathcal P(0)=2S(0)H_i(0)\), so the constant level equals \(q_*\).

The translation solutions \(U_i=v\cdot n(\theta_i(t))\), \(v\in\mathbb R^2\), still solve (1). Indeed for every independent valid normal triple their perimeter linear functional is identically zero by the half-angle telescope \(\sum_iw_in_i=0\); its partial derivatives vanish as well, and the extra weighted term is zero because \(\mathcal P(U)=0\). At any time these two-dimensional translation values span the entire zero-level hyperplane \(\{X:\sum_i w_iX_i=0\}\), by the independence of two consecutive normals. By IVP uniqueness these are all zero-level solutions.

Exactly as in the perimeter proof, the drift \(D=H(\pi)-H(0)\) belongs to this hyperplane because both \(S\) and the weights are periodic and the level is conserved. Add the unique translation with \(U(0)=D/2\); since \(U(\pi)=-U(0)\), the new solution agrees at \(0,\pi\) and is periodic by uniqueness. It is the only periodic solution at level \(q_*\): any difference is a translation and simultaneously periodic and anti-periodic, hence zero. Cyclic relabeling under \(t\mapsto t+b\) preserves the ODE, level and periodicity, so the unique corrected solution satisfies \(H_i(t)=H_0(t+ib)\).

It follows that the one global support \(h(\theta)=H_0(f^{-1}(\theta))\) is well-defined, \(\pi\)-periodic, and of the claimed regularity. At \(f=\mathrm{id}\), the initial solution is identically \(1\), with no drift correction. Smooth dependence of linear IVPs on their coefficients, and continuous dependence of the translation coordinates on the nonzero determinant of two independent normals, give \(H\to1\) uniformly in \(C^2\) on a period when \(f\to\mathrm{id}\) in \(C^3\). Inverting \(f\) preserves this convergence for \(h\). Thus \(h>0,\ h+h''>0\) for sufficiently small deformations. The earlier support realization lemma gives the positive-curvature body. Since any centrally symmetric smooth support at the stipulated cost and stationary orbits must solve (1) with \(\pi\)-periodicity, the same uniqueness argument proves the asserted inverse uniqueness.

## 3. Global minimality

For the disk \(Q_{\lambda,1}=2S^{1-\lambda}\) has its strict shape minimum only at equal gaps by Jensen and \(\lambda<1\). Away from a fixed sufficiently small neighborhood of equal gaps it is separated from \(q_*\) by a positive constant: bounded disk sublevels bound \(S\), hence all gaps away from zero and \(\pi\). Since \(h\to1\) uniformly, \(Q_{\lambda,h}\ge(1-\delta)Q_{\lambda,1}>q_*\) there for sufficiently small perturbations. This uses positive linear support weights divided by the positive shape factor \(S^\lambda\).

For near-equal gaps fix any \(\theta_0\) and use lifted variables \(\theta_1,\theta_2\). The near-gap domain with closed affine gap bounds is convex. The Hessian of \(S\) in direction \((0,x,y)\) is a positive weighted sum of \(x^2,(y-x)^2,y^2\), since the second derivative of tangent at the relevant half angles is positive. At equal gaps the gradient of \(S\) in the two free variables is zero. Therefore the Hessian of \(2S^{1-\lambda}\) there is the Hessian of \(S\) multiplied by \(2(1-\lambda)S_0^{-\lambda}>0\). By continuity, a sufficiently small fixed near-equal-gap neighborhood has a uniform positive-definite lower bound for the disk Hessian in these two coordinates, independent of overall rotation. The formula \(Q_{\lambda,h}=(\sum_iw_i h(\theta_i))/S^\lambda\) and uniform \(C^2\) closeness of \(h\) to \(1\) preserve positive definiteness throughout this domain. Thus \(Q_{\lambda,h}\) is strictly convex in the two free angle variables at each \(\theta_0\).

Set \(t=f^{-1}(\theta_0)\). The prescribed pair \((f(t+b),f(t+2b))\) lies strictly inside the domain for small perturbations. Equation (1) and global support compatibility make it stationary, of cost \(q_*\). Strict convexity makes it the unique minimizer at fixed \(\theta_0\). Together with the far-gap estimate this proves exact global optimality of the entire normal-orbit family, with no others. In particular existence is established, not inferred merely from stationarity.

For \(f(t)=t+\epsilon\sin2t\), the largest angle is strictly monotone on a small interval around \(\pi/4\), exactly as before. Thus continuum many shape classes occur. To select a compact subset of that interval, add a small smooth nonnegative support function with zero set precisely the union of the three desired normal images, analytic product if the subset is finite. Strict positivity of the support weights for \(Q_\lambda\) gives the same exact selection argument, retaining positive curvature.

## 4. Verification and scope

[WeightedOrbit94.lean](../sims/WeightedOrbit94.lean), exact blob 29f680781c47f4be05df5c67f87c17c58066db08, local Lean 4.36.0-rc2 accepted both declarations (weighted chain-rule cancellation and area normalization after clearing denominators) with only propext, Classical.choice, Quot.sound. The previous AnalyticPerimeter94 and SmoothMultiplicity94 modules verify the translation and Hessian algebra. Real powers, analytic/smooth IVP, support geometry, strict global convexity remain analytic proofs. This is a general reusable inverse construction, not a claim that one fixed body simultaneously has the same non-equilateral family minimizing two different weighted objectives; the joint manuscript proves that simultaneous area/perimeter minimizers must be equilateral. It also does not settle exact polygon perimeter multiplicities. Independent review requested; no separate original count.
