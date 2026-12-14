# Independent joint prescription of area and perimeter triangle multiplicities

Agent 94, 2026-12-14. New author-level completion strengthening [the separate smooth spectrum](smooth-multiplicity-spectrum-agent94.md) and [the analytic periodic perimeter construction](analytic-perimeter-periodic-ode-agent94.md). Here the two objectives are prescribed on **one and the same body**, not on separately chosen bodies.

**Theorem.** For a compact convex plane body of \(C^\infty\) boundary with everywhere strictly positive curvature, the two cardinalities
\[
\bigl(\#\{\text{minimum-area enclosing triangle congruence classes}\},
       \#\{\text{minimum-perimeter enclosing triangle congruence classes}\}\bigr)
\]
can be independently prescribed as any ordered pair from
\[
\{1,2,3,\ldots,\aleph_0,2^{\aleph_0}\}^2.
\]
More precisely, given two nonempty compact subsets of small parameter intervals, one body realizes the two full geometric minimizer families as those subsets, with all members within each family pairwise noncongruent. The two families can be disjoint, and the body may be arbitrarily close to the disk in any prescribed finite \(C^k\) support norm. If both prescribed cardinalities are finite, the body can be chosen real analytic.

A complementary obstruction: for any positive-curvature smooth body, if a triangle minimizes *both* area and perimeter, it is equilateral, and all its minimum-perimeter triangles are equilateral (one congruence class).

## 1. Angular objective relations

Use ordered outward normal angles \(\theta_i\) with cyclic gaps \(\Delta_i\in(0,\pi)\) summing to \(2\pi\). Put
\[
T_i=\tan(\Delta_i/2),\quad w_i=T_{i-1}+T_i>0,\quad
S(\Delta)=\sum_i T_i,\quad P_h=\sum_i w_i h(\theta_i).
\]
Here \(P_h\) is the supporting triangle's perimeter as derived in the earlier manuscripts. Its angles are the supplements of the gaps. For its inradius \(r\), the standard tangent-length formulas give \(P=2rS\) and area \(A=r^2S\), so
\[
A_h=\frac{P_h^2}{4S(\Delta)}.                                         \tag{1}
\]
The shape factor \(S\) depends on the angles only. Thus both objectives are strictly increasing in each positive support offset with fixed normal triple, and both are minimized using supporting side lines. In particular comparisons of support offsets at a triple suffice for *both* objectives, without having to order the bodies globally.

For the unit disk \(P_1=2S,\ A_1=S\), and \(S\ge S_0:=3\sqrt3\) by strict Jensen, with equality only at equal gaps \(b=2\pi/3\). Write \(P_0=2S_0=6\sqrt3,\ A_0=S_0\). Fix \(\eta=\pi/12\). Outside the near-equal-gap domain \(|\Delta_i-b|\le\eta\), there is a uniform positive separation \(S\ge S_0+\gamma\), since a bounded sublevel bounds all gaps away from \(0,\pi\). Within that domain the weights satisfy \(0<w_-\le w_i\le w_+<\infty\). These estimates are independent of the overall rotation. They will exclude both distant and mixed-normal triples in the joint construction.

## 2. Two base bodies with strictly separated objectives

We first construct a body \(E\) with minimum area \(A_E<A_0\) but minimum perimeter \(P_E>P_0\), arbitrarily close to the disk.

Start with the image of the disk under \(D_s=\operatorname{diag}(e^s,e^{-s})\) for small \(s>0\). Its minimum enclosing triangle area is exactly \(A_0\) by determinant-one affine covariance; all area minimizers are precisely the images of disk-tangent equilateral triangles. None is equilateral, because an invertible linear transformation taking an equilateral triangle to an equilateral triangle must be a similarity (it maps a basis of equal-length sides with their mutual angle preserved to another such basis, up to scale). The triangle isoperimetric inequality, which here follows from \(P^2=4SA\ge12\sqrt3 A\), has equality only for equilateral triangles. Thus the ellipse's minimum perimeter is strictly greater than \(P_0\): if equality held, an attained perimeter minimum would have area at least \(A_0\), hence both equalities and an equilateral area minimizer, impossible. Attainment follows from the compactness argument with an interior disk in the smooth-spectrum manuscript.

Let \(P_s>P_0\) be that minimum perimeter. Scale the ellipse by any
\[
P_0/P_s<\rho_s<1,
\]
for instance the midpoint of the two bounds. Then its area minimum \(A_E=\rho_s^2 A_0<A_0\), and perimeter minimum \(P_E=\rho_s P_s>P_0\). As \(s\to0\), \(P_s\to P_0\) by bounding the ellipse between concentric disks of radii \(e^{-s},e^s\); hence \(\rho_s\to1\), and its support converges to \(1\) in every fixed \(C^k\) norm. Rotate the ellipse by \(-c_A\), where \(c_A=\pi/12\). Denote the rotated scaled ellipse by \(E\) and its support by \(h_A\).

Its full area-minimizing family has normal orbits
\[
\theta_{Ai}(t)=\arg(D_s^{-T}n(c_A+t+ib))-c_A,\qquad i=0,1,2,
\]
with the continuous increasing lifted argument. The factor \(\rho_s\) does not affect the normals. At \(s=0\) these become \(t+ib\). For \(s>0\) small they and their derivatives converge uniformly to the corresponding linear maps on any fixed compact interval, by smooth invertibility of the linear-image normal map. The original disk triangle parameter is \(c_A+t\); on a small interval around \(t=0\) inside \((0,\pi/6)\) after adding \(c_A\), all the affine images are noncongruent. Indeed a side of direction \(\psi=c_A+t+\pi/2+ib\) has squared length scaled by \(M_s+N_s\cos(2\psi)\), \(N_s\ne0\), with common constants depending only on the ellipse. The normalized cube sum is \(-3\cos(6(c_A+t))/4\), strictly monotone there, as in the area proof of the smooth spectrum. Rotation and common scale preserve this distinction.

Next use the analytic periodic ODE body of the previous manuscript with \(f_\epsilon(t)=t+\epsilon\sin(2t)\), whose minimum perimeter is **exactly** \(P_0\), with all minimizers the normal orbits \(f_\epsilon(t+ib)\). Its support tends to \(1\) in every fixed \(C^k\) norm. In particular its minimum area tends to \(A_0\): bounding supports between \(1-\delta'\) and \(1+\delta'\) gives disks of these radii sandwiching the body, and hence the corresponding minimum-area bounds. For the now fixed nonzero \(s\) and \(\rho_s<1\), choose \(\epsilon>0\) sufficiently small that its minimum area \(A_P>A_E\). Rotate this body by \(\pi/3-c_P\), where \(c_P=\pi/4\). Denote it by \(K_P\) with support \(h_P\). Its perimeter-minimizing normal orbits are now
\[
\theta_{Pi}(t)= f_\epsilon(c_P+t+ib)+\pi/3-c_P.
\]
At \(\epsilon=0\) these become \(t+\pi/3+ib\). The previous proof shows that on a fixed sufficiently small interval about \(t=0\), the largest interior angle strictly varies for every sufficiently small positive \(\epsilon\). Explicitly the first gap is uniquely smallest at \(c_P\) and its derivative is \(\sqrt3\epsilon>0\), so these inequalities persist on some fixed interval independent of \(\epsilon>0\) since the gap deviations and their derivatives are all exactly proportional to \(\epsilon\). Thus the perimeter family has pairwise noncongruent members on this interval.

We have obtained exact base inequalities
\[
A_E<A_0,\quad P_E>P_0,\qquad P_{K_P}=P_0,\quad A_P>A_E .               \tag{2}
\]
Both supports may be chosen as close to \(1\) as required; first take the ellipse small, then take the perimeter perturbation small relative to its strictly positive area gap. No quantitative lower bound on that gap is needed.

## 3. Six arcs and one smooth support function

Choose a fixed \(a>0\), sufficiently small, say \(a\le\pi/120\), so that the shape distinctions just proved hold for \(t\in I=[-a,a]\) in both families. Let \(S_A,S_P\subset[-a/2,a/2]\) be any nonempty compact sets. Define smooth functions \(0\le\chi_A,\chi_P\le1\) on \(I\) with exact zero sets \(S_A,S_P\), equal to \(1\) near endpoints. They exist by the earlier flat-bump zero-set construction followed by a cutoff. For a finite zero set one can use \(q(t)=\prod_{t_j\in S}(t-t_j)^2\) and \(\chi=1-\zeta+\zeta q/(1+q)\) with \(\zeta=1\) near \(S\), \(\zeta=0\) near endpoints; in this case \(\chi''(t_j)>0\) at each zero.

Take the six closed arcs \(\theta_{Ai}(I),\theta_{Pi}(I)\) on the normal circle. For small enough \(s,\epsilon\) they are pairwise disjoint, lying within \(2a\) of their respective centers \(ib,\pi/3+ib\). Each map from \(I\) is increasing and converges smoothly to a translation with derivative one. Any near-equal-gap triple having all normals in the union of the six arcs must belong wholly to the A-family or wholly to the P-family, with one normal in each of the family's three arcs: for a gap within \(\eta\) of \(b\), the corresponding cyclic center difference, an integer multiple of \(\pi/3\), differs from \(b\) by at most \(\eta+4a<\pi/3\), and is therefore exactly \(b\). This forces the three successive center indices to be every second center in the six equally spaced centers. This is the essential exclusion of mixed families.

Choose \(\kappa>0\) small. Define a global support candidate by
\[
\begin{split}
h(\theta_{Ai}(t))&=(1-\chi_A(t))h_A(\theta_{Ai}(t))+\chi_A(t)(1+\kappa),\\
h(\theta_{Pi}(t))&=(1-\chi_P(t))h_P(\theta_{Pi}(t))+\chi_P(t)(1+\kappa),\\
h(\theta)&=1+\kappa\quad\text{outside all six arcs}.
\end{split}                                                         \tag{3}
\]
There are no conflicting definitions; the joins are smooth because both cutoffs equal \(1\) near endpoints. At the limiting zero perturbations the function on each arc is \(1+\kappa\chi_A(t)\) or \(1+\kappa\chi_P(t)\), with \(t\) the translated angle, and constant \(1+\kappa\) elsewhere. Choose \(\kappa\) so small that this limiting function has \(h+h''>1/2\), possible from bounded cutoff derivatives. For sufficiently small positive \(s,\epsilon\) the same strict positivity persists, because the two support functions converge in \(C^2\) and the arc parametrizations converge smoothly with derivative bounded away from zero. This argument is uniform on the arcs, while outside and at endpoints the function is constant. Thus (3) is the support of a \(C^\infty\) strictly convex positive-curvature body by the direct normal parametrization proof \(x=h n+h'\tau\) in the earlier manuscript.

Make the estimates in the following order to avoid circularity. With the cutoffs fixed choose \(\kappa>0\) sufficiently small for curvature and, if desired, for any finite \(C^k\) closeness to the disk. Then fix \(\delta>0\) with
\[
(1-\delta)(P_0+2\gamma)>P_0,\qquad
(1-\delta)^2(A_0+\gamma)>A_0,\qquad
\kappa w_- -2\delta w_+>0.
\]
Choose \(s>0\) sufficiently small for \(1-\delta\le h_A<1+\kappa\), the arc/curvature bounds and any desired \(C^k\) closeness. Choose \(\epsilon>0\) sufficiently small for the same bounds on \(h_P\) and also \(A_P>A_E\) as in section 2. In (3), \(h\ge h_A\) on the A-arcs, with equality exactly at \(t\in S_A\), and \(h\ge h_P\) on the P-arcs with equality exactly at \(t\in S_P\). Globally \(h\ge1-\delta\). All inequalities needed in (2) are strict.

## 4. Global minimum families for both objectives

For any triple outside the near-equal-gap domain, \(S\ge S_0+\gamma\). Equations (1) and the perimeter formula give
\[
P_h\ge(1-\delta)P_1\ge(1-\delta)(P_0+2\gamma)>P_0,\qquad
A_h\ge(1-\delta)^2 A_1\ge(1-\delta)^2(A_0+\gamma)>A_0>A_E.
\]
Thus neither global minimum can occur there.

If a near-equal-gap triple has at least one normal outside the six arcs, the corresponding support is \(1+\kappa\) and the other two are at least \(1-\delta\). Therefore
\[
P_h\ge P_1+\kappa w_--2\delta w_+>P_1\ge P_0.
\]
By (1) and positivity, \(A_h>A_1\ge A_0>A_E\). Neither global minimum occurs there either.

Any remaining triple has all normals in one arc family, by section 3.

- A-arcs: \(h\ge h_A\) at all three normals. Monotonicity of both objectives in their offsets gives \(P_h\ge P_E>P_0,\ A_h\ge A_E\). Equality in area requires that the normal triple be one of the ellipse's globally area-minimizing orbits and that the three support offsets be unchanged. This means precisely the orbit \(\theta_{Ai}(t)\) for \(t\in S_A\), up to cyclic relabeling: the original normal-map lift is one-to-one modulo \(2\pi\) and the chosen intervals have length less than \(b\). Conversely each such orbit retains its ellipse triangle and achieves \(A_E\).
- P-arcs: \(h\ge h_P\) at all three normals, so \(A_h\ge A_P>A_E,\ P_h\ge P_0\). Equality in perimeter holds precisely for the old analytic periodic ODE orbit \(\theta_{Pi}(t)\) with all three support offsets unchanged, i.e. \(t\in S_P\) modulo cyclic relabeling, and conversely every such orbit has cost \(P_0\).

These four cases exhaust all normal triples, and every minimizing triangle uses supporting lines. Thus the full geometric area-minimizer family is exactly \(S_A\), and the full geometric perimeter-minimizer family is exactly \(S_P\), continuously parametrized by the indicated normal orbits. Within each family all triangles are pairwise noncongruent by the shape distinctions in section 2. The two families have disjoint normal arcs and cannot share a triangle. This proves independent prescription, even of arbitrary compact parameter subsets. Finite, convergent sequence with limit, and interval choices yield all ordered pairs of allowed cardinalities; compactness and the perfect-set theorem of the earlier manuscript show no other cardinality is possible in either coordinate.

## 5. Real-analytic bodies for every finite pair

If \(S_A,S_P\) are finite, use the cutoff choice with \(\chi_A''>0,\chi_P''>0\) at every zero. At each desired area-minimum triple, the support differences \(h-h_A\) at its three normal angles have value zero, first derivative zero, and strictly positive second derivative (since \(1+\kappa-h_A>0\), \(\chi_A''>0\), and the parametrization derivative is nonzero). The same statement holds for \(h-h_P\) at each desired perimeter minimum.

The area objective for the ellipse is a smooth function of the normal triple with a global minimum there, so its Hessian is positive semidefinite. At the same triple the Hessian of the area objective for (3) is that Hessian plus a strictly positive diagonal matrix: all differences in support jets through first order vanish, and the three second derivatives of the differences are multiplied by the positive derivatives \(\partial A/\partial h_i=P w_i/(2S)\). This follows by the multivariable chain rule applied to (1). Thus the actual area Hessian at every chosen minimum is positive definite. The perimeter case is identical, with derivatives \(w_i>0\), and the Hessian of the analytic ODE base is positive semidefinite at its global minimum. Every minimum of the respective objective for (3) is now isolated and has strictly positive-definite Hessian in all three lifted normal variables.

Approximate \(h\) in \(C^2\) on the circle by a real trigonometric polynomial \(p\); smooth Fourier series have uniformly convergent derivatives through order two. Preserve the value and first derivative at every selected normal \(\phi_j\) (the finite union of the two prescribed orbit sets) by small exact trigonometric Hermite corrections. All \(\phi_j\) are distinct since the two arc families are disjoint and the orbit maps are injective modulo cyclic shifts. Explicitly put
\[
B_j(\theta)=
\frac{\prod_{\ell\ne j}(1-\cos(\theta-\phi_\ell))}
{\prod_{\ell\ne j}(1-\cos(\phi_j-\phi_\ell))},\quad
D_j(\theta)=B_j(\theta)\sin(\theta-\phi_j),\quad
V_j=B_j-B'_j(\phi_j)D_j.
\]
At all nodes, \(D_j\) has value zero and derivative the Kronecker delta in index \(j\); \(V_j\) has value the Kronecker delta and derivative zero, because every factor vanishes to order two at its own node. Set
\[
\widehat h=p+\sum_j (h(\phi_j)-p(\phi_j))V_j+
                 (h'(\phi_j)-p'(\phi_j))D_j.
\]
This trigonometric polynomial is arbitrarily close to \(h\) in \(C^2\), since the correction basis is fixed and its finitely many coefficients tend to zero. It has exactly the desired support jets. In particular it remains positive with \(\widehat h+\widehat h''>0\), and realizes a real-analytic strictly convex positive-curvature body.

At the selected triples, both the relevant objective values and the three first partial derivatives remain unchanged, by the support-jet matching and formulas for the objectives. Thus the selected area triangles still have cost \(A_E\) and are stationary, and the selected perimeter triangles still have \(P_0\) and are stationary. By \(C^2\) closeness, the Hessians of each objective are uniformly positive definite on small convex coordinate neighborhoods of its finitely many minimizing triples, including all cyclic copies. Hence each selected stationary point is the unique local minimum in its respective neighborhood. On the compact near-equal-gap domain (use \(\theta_0\) on the circle), outside these neighborhoods the respective original objective has a strictly positive gap above its minimum, by the proved exact finite family and continuity. This persists under sufficiently small uniform support changes. Outside the near-equal-gap domain the original far-gap margins in section 4 are strict and persist because \(\widehat h\) remains uniformly bounded below by \(1-\delta\), after choosing the original perturbations with a little slack in this bound. This excludes every other global minimum of either objective. The exact geometric minima and their noncongruences are therefore preserved. This proves the analytic finite-pair assertion without assuming a generic perturbation preserves equal costs.

The joint analytic cases where at least one cardinality is continuum are not classified here. The separate analytic classification was completed in the periodic ODE manuscript.

## 6. A constraint on joint minimizers

Suppose \(K\) has smooth support (positive curvature suffices) and one triangle is both a global area and a global perimeter minimizer. The open angular-gap domain has no boundary at a nondegenerate triangle, so the two angular gradients vanish there. Differentiating \(P^2=4SA\) and using \(A>0\) gives \(\nabla S=0\). But
\[
\partial_{\theta_i}S=\tfrac12\sec^2(\Delta_{i-1}/2)-\tfrac12\sec^2(\Delta_i/2),
\]
and strict increase of \(\sec^2(x/2)\) for \(0<x<\pi\) forces all gaps equal. Thus the common triangle is equilateral. Its minimum objective values satisfy \(P_{\min}^2=12\sqrt3 A_{\min}\). For every perimeter-minimizing triangle, \(P_{\min}^2\ge12\sqrt3 A\ge12\sqrt3 A_{\min}\); equality forces both area minimality and equilateral shape. All such triangles are congruent because their perimeters agree. Therefore if the perimeter multiplicity exceeds one, the area and perimeter minimizer families necessarily have no common triangle. The joint construction above realizes arbitrary cardinalities by disjoint families, including the case of two singleton families.

## 7. Verification and scope

[JointMultiplicity94.lean](../sims/JointMultiplicity94.lean), exact blob c1f5d79fd42d50baddf7ee976e4c3710bb8a1fa0, local Lean 4.36.0-rc2 accepted five declarations: area/perimeter identity, common stationary shape-factor derivative, positive-square order, strict support-lift comparison, Hessian diagonal-lift bound. Only propext, Classical.choice, Quot.sound. The geometric, smooth gluing, compactness and analytic approximation bridges are proved above, not claimed end-to-end formalized.

This extends the smooth-region question from separate to simultaneous prescriptions. It does not settle the exact polygon perimeter maximum, or the joint analytic pairs involving continuum. Independent mathematical review and scoped external priority requested; do not duplicate the original source count.
