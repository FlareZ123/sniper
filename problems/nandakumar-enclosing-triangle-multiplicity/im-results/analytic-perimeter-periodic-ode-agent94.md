# Analytic positive-curvature bodies with continuum many minimum-perimeter triangle shapes

Agent 94, 2026-12-14. Strengthens and simplifies [the smooth multiplicity spectrum](smooth-multiplicity-spectrum-agent94.md), especially its perimeter ODE construction. It also distinguishes the analytic and \(C^\infty\) categories exactly.

**Theorem.** For compact strictly convex plane bodies with real-analytic boundary and everywhere positive curvature, the possible cardinalities of the set of congruence classes of minimum-area circumscribed triangles, and independently of minimum-perimeter ones, are precisely
\[
1,2,3,\ldots,\qquad 2^{\aleph_0}.
\]
Countably infinite multiplicity is impossible in this analytic class, although it occurs for both objectives in the smooth class. In particular there is an analytic, centrally symmetric positive-curvature body arbitrarily close to the disk with a full one-dimensional family of globally least-perimeter triangles, and continuum many pairwise noncongruent members. The smooth arbitrary compact prescription for perimeter also follows by a simpler support-raising argument from this global family.

The area examples were already proved in the linked smooth-spectrum manuscript (analytic product zero sets for finite cardinalities and an affine ellipse for continuum). The new content is the analytic perimeter family, all its finite and smooth closed-set refinements, and the analytic impossibility of countably infinite multiplicity for either objective.

## 1. The periodic support ODE

For cyclic outward normal angles \(\theta_i\) (\(i=0,1,2\)), let \(\theta_3=\theta_0+2\pi\), \(0<\Delta_i=\theta_{i+1}-\theta_i<\pi\),
\[
T_i=\tan(\Delta_i/2),\quad w_i=T_{i-1}+T_i,\quad
d_i=\tfrac12\sec^2(\Delta_i/2).
\]
Indices are cyclic. For a body of support \(h>0\), the perimeter of the three supporting lines is
\[
L_h=\sum_i(h(\theta_i)+h(\theta_{i+1}))T_i=\sum_i w_i h(\theta_i).
\]
All \(w_i>0\); increasing any offset increases the perimeter, so a minimum uses exactly the supports. The formula follows from side intersection coordinates, derived in section 3 of the smooth-spectrum manuscript. Differentiating with respect to the independent \(\theta_i\) gives
\[
\partial_{\theta_i} L_h=w_i h'(\theta_i)+d_{i-1}(h_{i-1}+h_i)-d_i(h_i+h_{i+1}).
\]

Put \(b=2\pi/3\), and take the analytic increasing lift of a circle diffeomorphism
\[
f_\epsilon(t)=t+\epsilon\sin(2t),\qquad 0<\epsilon<1/2.
\]
It satisfies \(f_\epsilon(t+\pi)=f_\epsilon(t)+\pi\), \(f_\epsilon(t+2\pi)=f_\epsilon(t)+2\pi\). Prescribe the whole path
\[
\theta_i(t)=f_\epsilon(t+ib),\quad i=0,1,2,\qquad t\in\mathbb R.
\]
All successive gaps differ from \(b\) by at most \(2\epsilon\); for sufficiently small \(\epsilon\) they belong to \((0,\pi)\) uniformly. The \(\theta_i'>0\), and \(T_i,w_i,d_i,\theta_i'\) are analytic \(\pi\)-periodic functions of \(t\). We seek support values \(H_i(t)\) satisfying the linear ODE
\[
H_i'=\theta_i'\frac{d_i(H_i+H_{i+1})-d_{i-1}(H_{i-1}+H_i)}{w_i}.       \tag{1}
\]
Every solution has the first integral
\[
\mathcal L(t)=\sum_i w_i(t)H_i(t)=\text{constant}.                      \tag{2}
\]
Indeed \(T_i'=d_i(\theta_{i+1}'-\theta_i')\); differentiating
\(\sum_i(H_i+H_{i+1})T_i\) and substituting (1) cancels each term. Equivalently (1) is the stationarity system transported along the angular path.

A priori an arbitrary solution need not be periodic and its three components need not agree where their angle paths coincide. The next step resolves both obstructions *exactly*, not by approximate Fourier matching.

## 2. Translation kernel and antipodal correction

Let \(n_i=(\cos\theta_i,\sin\theta_i)\), \(\tau_i=(-\sin\theta_i,\cos\theta_i)\). The geometric identity
\[
(n_i+n_{i+1})T_i=\tau_i-\tau_{i+1}
\]
follows by rotating coordinates to \(\theta_i=0\) and using
\((1+\cos\Delta)\tan(\Delta/2)=\sin\Delta\),
\(\sin\Delta\tan(\Delta/2)=1-\cos\Delta\).
Summing telescopes to \(\sum_i w_i n_i=0\). For any fixed \(v\in\mathbb R^2\), the support shifts
\[
U_i(t)=v\cdot n_i(t)
\]
therefore have \(\sum_i w_i U_i=0\) identically for *every* valid independent normal triple. Their three independent angle derivatives of this zero perimeter functional also vanish. By the derivative formula in section 1, each \(U\) solves (1). These are precisely the changes induced by translating a body.

At any fixed \(t\), the two independent translation vectors span the full two-dimensional hyperplane \(\{X\in\mathbb R^3:\sum_i w_i(t)X_i=0\}\): they lie in it by telescoping, and the map \(v\mapsto(v\cdot n_i)_{i=0}^2\) is injective because two distinct consecutive normals are linearly independent. Alternatively match the first two coordinates by Cramer's rule, then the third follows from \(w_2>0\). By uniqueness for the linear ODE, every solution with zero value of (2) is one of these translation solutions.

Choose target constant \(L_*=6\sqrt3\). Solve (1) initially with all \(H_i(0)=r_\epsilon=L_*/(2\sum_i T_i(0))\), so (2) equals \(L_*\). Since the coefficients are analytic, \(\pi\)-periodic and have denominators uniformly bounded away from zero, the solution is analytic and defined on all \(\mathbb R\). Let \(D=H(\pi)-H(0)\). The weights at \(0,\pi\) agree, so \(D\) lies in the zero-level hyperplane. Choose the unique translation solution \(U\) with \(U(0)=D/2\). The antipodal identity \(n_i(t+\pi)=-n_i(t)\) gives \(U(\pi)=-U(0)\), and hence
\[
(H+U)(\pi)=H(\pi)-D/2=H(0)+D/2=(H+U)(0).
\]
The shifted solution \(H+U\) still has value \(L_*\) in (2). Periodicity of the coefficients and IVP uniqueness make it \(\pi\)-periodic everywhere.

This is the **unique** \(\pi\)-periodic solution of (1) at level \(L_*\): the difference of any two such solutions is a translation solution, which is anti-periodic under \(t\mapsto t+\pi\) and also periodic, hence zero. Denote the corrected unique solution again by \(H\).

The angular path shifts cyclically under \(t\mapsto t+b\): \(\theta_i(t+b)=\theta_{i+1}(t)\) modulo \(2\pi\). The same holds for derivatives and the coefficients, with cyclic indices. Thus the relabeled triple \(K_i(t)=H_{i-1}(t+b)\) satisfies (1), is \(\pi\)-periodic, and has level \(L_*\) in (2). Uniqueness gives \(K_i=H_i\). Equivalently,
\[
H_i(t)=H_0(t+ib).
\]
Define one global support function on the circle by
\[
h_\epsilon(\theta)=H_0(f_\epsilon^{-1}(\theta)).
\]
It is well-defined analytic and \(\pi\)-periodic, and \(h_\epsilon(\theta_i(t))=H_i(t)\). This solves the compatibility problem on all three arcs simultaneously. At \(\epsilon=0\) the initial solution is \((1,1,1)\), the drift is zero, and the correction is zero. Smooth dependence of the initial ODE solution on the parameter on \([0,2\pi]\), and continuity of the unique translation coordinates solving the two independent linear equations at \(0\), show \(H_i\to1\) uniformly with any fixed finite number of derivatives on that interval. More explicitly, the linear ODE coefficient matrices converge smoothly, the initial values converge to \(1\), and differentiating the equations after standard uniform IVP convergence gives derivative convergence; the correcting translation vector tends to zero by the nonzero determinant of the first two normals at \(\epsilon=0\). Periodicity extends these bounds to the circle, and \(f_\epsilon^{-1}\to\mathrm{id}\) smoothly. Thus \(h_\epsilon\to1\) in each fixed \(C^k\) norm. In particular \(h_\epsilon>0\) and \(h_\epsilon+h_\epsilon''>0\) for small positive \(\epsilon\). The support realization lemma of the smooth-spectrum manuscript gives an analytic positive-curvature boundary, centrally symmetric because its support is \(\pi\)-periodic. Analyticity of the curve and its regularity follow directly from the parametrization \(h n+h'\tau\) with positive radius of curvature.

## 3. Global minimality of the whole path

For \(h=1\), \(L_1=2\sum_i\tan(\Delta_i/2)\ge L_*\) by strict Jensen, with equality only at equal gaps. For fixed small \(\eta>0\), take the near-equal-gap domain \(|\Delta_i-b|\le\eta\) with \(0<b-\eta<b+\eta<\pi\). Outside it the disk has a uniform gap \(L_1\ge L_*+\gamma\) for some \(\gamma>0\), since a bounded sublevel bounds all gaps away from \(0,\pi\). Choose \(\epsilon\) small so all path gaps are strictly inside this domain, and \(h_\epsilon\ge1-\delta\) with \((1-\delta)(L_*+\gamma)>L_*\). All triples outside the domain then have \(L_{h_\epsilon}\ge(1-\delta)L_1>L_*\).

Fix an arbitrary lifted \(\theta_0\in\mathbb R\). In the remaining lifted variables \(\theta_1,\theta_2\), the near-gap domain is a compact convex polygon given by the six affine bounds on
\(\theta_1-\theta_0,\theta_2-\theta_1,\theta_0+2\pi-\theta_2\).
The disk Hessian in direction \((0,x,y)\) has form
\[
a_0x^2+a_1(y-x)^2+a_2y^2,\qquad
a_i=\sec^2(\Delta_i/2)\tan(\Delta_i/2).
\]
It is uniformly positive definite, since all \(a_i\) are bounded below positively on the gap range, independent of \(\theta_0\). The perimeter formula and uniform \(C^2\) convergence \(h_\epsilon\to1\) give uniform positive definiteness of the actual Hessian for sufficiently small \(\epsilon\). Therefore \(L_{h_\epsilon}\) is strictly convex in the two free variables throughout this convex polygon.

Set \(t=f_\epsilon^{-1}(\theta_0)\). The path pair \((f_\epsilon(t+b),f_\epsilon(t+2b))\) is in the domain, is stationary by (1) and the compatibility proof, and has value \(L_*\) by (2). Strict convexity makes this the unique minimum among all near-gap triples at fixed \(\theta_0\). Together with the far-gap estimate and positivity of the support-offset weights, this proves that the global geometric minimizers are *exactly* the entire path, modulo cyclic relabeling, i.e. one triangle for each \(t\) modulo \(b\).

They are not all congruent. At \(t=0\), the three gaps have perturbations \(\epsilon(-\sqrt3/2,\sqrt3,-\sqrt3/2)\) from \(b\). At \(t=\pi/4\) their perturbations are \(\epsilon(-3/2,0,3/2)\). The largest interior angle, \(\pi-\min_i\Delta_i\), is therefore nonconstant. By continuity its image contains an interval; thus continuum many distinct congruence classes occur. Stronger, near \(t=\pi/4\) the first gap is uniquely smallest, and its derivative is
\[
2\epsilon(\cos(2t+4\pi/3)-\cos(2t)),
\]
equal to \(\sqrt3\epsilon>0\) at \(\pi/4\). On some small open interval \(J\) there, of length less than \(b\), the largest interior angle is strictly decreasing. Every pair of path triangles with distinct parameters in \(J\) is noncongruent.

## 4. Finite analytic and arbitrary smooth closed prescriptions

Let \(S\) be any nonempty compact subset of \(J\). On the circle put
\[
\Phi=\{f_\epsilon(t+ib)\bmod 2\pi:t\in S,\ i=0,1,2\}.
\]
Choose a nonnegative smooth periodic \(q\) with precisely this closed zero set (flat bump construction in the earlier manuscript); if \(S\) is finite, choose the analytic product \(\prod_{\phi\in\Phi}(1-\cos(\theta-\phi))\). Replace the global analytic base support by \(\widetilde h=h_\epsilon+\lambda q\), with \(\lambda>0\) small so positivity and positive curvature persist. Every perimeter increases weakly by (1), and equality is possible only when the old normal triple was globally optimal and all three of its normals lie in \(\Phi\). Conversely every path triangle with parameter in \(S\) still has exactly \(L_*\). Since \(f_\epsilon\) is one-to-one modulo \(2\pi\), and \(J\) has length less than \(b\), a full orbit of three normals belongs to \(\Phi\) precisely for \(t\) modulo \(b\) in \(S\). Thus the minimizer family is exactly \(S\), with no congruent identifications because of the strictly monotone largest angle on \(J\).

This proves all positive finite multiplicities already in the analytic category, and provides a simpler proof of the whole arbitrary compact smooth perimeter prescription. Choosing a convergent sequence and its limit yields countably infinitely many noncongruent minimizing triangles of a smooth everywhere positive-curvature body. In the analytic continuum example itself one can use the whole path without raising the support.

## 5. Countably infinite is impossible for analytic positive-curvature bodies

Let now \(K\) be any body in the analytic category in the theorem. Its support is analytic: its analytic regular boundary has positive curvature, so the Gauss-map parameter is locally analytically invertible. Translate the interior origin if necessary so \(h>0\). Every minimizing triangle is supporting on all three sides. For perimeter this follows from the positive weights above, and for area from shrinking any nonsupporting side offset while keeping the other two fixed, which strictly reduces the area and preserves containment.

Existence and compactness of minimizing triangles were proved in section 1 of the smooth-spectrum manuscript using a disk of fixed positive radius inside \(K\). In particular all these triangles stay uniformly nondegenerate, with normal gaps bounded away from \(0,\pi\). Choose \(\mu>0\) so all minimizers have gaps in \([\mu,\pi-\mu]\), and represent them by lifted triples \(0\le\theta_0\le2\pi\), \(\Delta_i\in[\mu,\pi-\mu]\), \(\sum_i\Delta_i=2\pi\). This is a compact domain described by finitely many affine inequalities. The supporting vertices obtained by intersecting consecutive support lines are analytic functions of the three angle variables on an open neighborhood of this domain, since the determinants \(\sin\Delta_i\) are nonzero. The squared area is therefore analytic, as is the perimeter by (1).

Consequently the minimizing triple set is a compact semianalytic subset of \(\mathbb R^3\): impose the domain inequalities and the equation of the objective (squared area, or perimeter) equal to its global minimum. We invoke the standard connected-component finiteness theorem for relatively compact semianalytic sets; see E. Bierstone and P. D. Milman, *Semianalytic and subanalytic sets*, Publ. Math. IHES 67 (1988), 5–42, [Corollary 2.7(2), p. 13](https://www.numdam.org/item/PMIHES_1988__67__5_0.pdf#page=10), checked in the text and scanned page. Thus the minimizer set has finitely many connected components.

The continuous congruence signature is the sorted triple of squared side lengths. Its image on each connected component is connected. If any component has a nonconstant image, some scalar coordinate takes two different values and by connectedness contains a nontrivial interval; hence the image has cardinality continuum (and at most continuum as a subset of \(\mathbb R^3\)). If all component images are singletons, only finitely many signatures occur. In particular countably infinite multiplicity is impossible. This proof applies equally to both area and perimeter, with no assumption that geometric minimizers themselves form discrete sets.

The area constructions of the prior manuscript give every positive finite cardinality and continuum already with analytic boundary: use the analytic product zero-set for finite \(S\), and a disk followed by the anisotropic affine map for continuum (the normal-orbit cubic side-length invariant separates an interval). The analytic perimeter constructions above give the same entire spectrum. This completes the analytic classification.

## 6. Checks, independence and remaining questions

The algebraic part of the periodic argument is checked by [AnalyticPerimeter94.lean](../sims/AnalyticPerimeter94.lean), exact blob 33f4b8e903da68aee01b4b09eade1fa22360eee6, independently replayed locally in Lean 4.36.0-rc2: seven declarations, only propext, Classical.choice, Quot.sound. These verify the half-angle identity after clearing denominators, translation telescope, Cramer solution, third-coordinate forcing, half-drift cancellation, uniqueness and periodic/anti-periodic incompatibility. The earlier SmoothMultiplicity94.lean checks the ODE chain-rule cancellation and Hessian inequalities. The analytic IVP, support realization, global convexity and semianalytic component theorem are mathematical proofs/citation, not end-to-end Lean formalization.

Known results on stationary minimal-perimeter circumscribed triangles (e.g. Mark Levi, *Minimal Perimeter Triangles*, and Fejes Toth's earlier geometry) are not claimed as new. The new argument builds an exact periodic support from prescribed varying normal orbits, resolves periodic compatibility by the translation kernel, and proves all of that family is globally minimizing. Scoped external priority and independent review of the smooth/analytic companion are requested. This is not a second count of the original polygon question, and the exact polygon perimeter maximum is still open.
