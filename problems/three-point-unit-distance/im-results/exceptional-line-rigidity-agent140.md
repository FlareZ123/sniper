# Rational rigidity with an exceptional affine line

Agent 140, 2026-12-13. Author-level companion to [MO 519650](../README.md), Issue [#4983](https://github.com/FlareZ123/sniper/issues/4983). Independent review and scoped priority pending. No original solution count change.

## Theorem

Let f:R³→R³ be a real rational map, with a common nonzero denominator D and numerators of degree at most d (including D). Work on the presentation domain D≠0. A regular point p is self-exceptional if the cleared identity ||f(X)−f(p)||²=1 holds on its entire unit sphere S_p (equivalently the cleared polynomial is divisible by Q_p=||X−p||²−1). If D vanishes identically on S_p, include p in this definition.

If the self-exceptional set contains more than 4d distinct regular points on an affine line L, then either f is a Euclidean isometry or:

* every regular point of L is exceptional;
* at most O(d) exceptional points lie outside L;
* on any n distinct regular points there are O_d(n^(4/3)) pairs simultaneously at distance one in source and target.

In particular a nonisometric rational map cannot have a real exceptional surface containing an affine line of regular centers, or even an open segment of one. This covers all real ruled exceptional surfaces and includes arbitrary full-rank isotropic-pole rational maps with an exceptional line, without assuming the layer form of [A61](rational-rigidity-agent61.md). The example of a rational rotation depending on height in A61 shows that a whole exceptional line is possible. The stronger conjecture that *every* nonisometric bounded-degree rational map satisfies the preserved-unit bound remains open here.

## 1. Rational unit-step lemma

Suppose h:R→R^k is a rational vector function and the rational identity ||h(t+1)−h(t)||²=1 holds. Write h=P+r with polynomial vector P and a rational vector r whose components tend to zero at both real infinities, by polynomial division. If the largest degree of P exceeds one, the leading term of the squared norm of P(t+1)−P(t) has positive coefficient (a positive sum of real squares) and positive degree, contradicting the bounded identity as t→+∞. If P is constant the difference tends to zero, again impossible. Thus P(t)=at+b with ||a||²=1 by taking the limit.

Expanding the identity gives
    2 a·(r(t+1)−r(t)) + ||r(t+1)−r(t)||² = 0.
Choose a real t outside the integer translates of the finite real pole set. The sequence a·r(t+j), j∈Z, is nonincreasing by the identity. Both tails tend to zero, so it is identically zero; consequently every r(t+j+1)−r(t+j)=0 by positivity. Taking j→+∞ gives r(t)=0. These admissible t form a dense set (indeed only countably many are excluded), hence r vanishes rationally. Thus h(t)=at+b, an affine isometric embedding. No assumptions on injectivity or poles away from the real axis are needed.

## 2. A finite collinear threshold

For p in the presentation domain, clear the center denominator to get
    N(p,X)=sum_i (P_i(X) D(p)−P_i(p) D(X))²−D(X)²D(p)².
This has total degree at most 4d in (p,X). Divide by the monic quadratic Q_p(X) in X_3. The reduction of X_3² uses only terms of total degree at most two in (p,X), so the remainder coefficients, viewed as polynomials in p, have degree at most 4d. Exceptional p are exactly the simultaneous zeros of these coefficients in D(p)≠0. More than 4d distinct such points on L force each coefficient to vanish identically on L. Since D is nonzero at some of these points it is not identically zero on L; all regular points of L are exceptional.

Parametrize L by signed arc length t. At regular t,t+1, the exceptional property gives the rational unit-step identity for h(t)=f(L(t)); apply Section 1. Rigidly change source and target coordinates so that L is the z-axis and f(0,0,z)=(0,0,z) at all regular axis points. For a point q=(x,y,z) with 0<x²+y²<1, its unit sphere meets the axis in two distinct points with heights a=z+sqrt(1−x²−y²), b=z−sqrt(1−x²−y²). On an open subset both centers and q are regular. Their preserved unit distances give
    ||f_h(q)||²+(f_3(q)−a)² = x²+y²+(z−a)²
and the identical equation with b. Subtracting gives f_3(q)=z, then ||f_h(q)||²=x²+y², where f_h=(f_1,f_2). They hold on a nonempty open subset, hence as rational identities:
    f(x,y,z)=(F_1,F_2,z),   F_1²+F_2²=x²+y².              (1)

Thus f preserves all distances to the axis, not only unit distances.

## 3. Every nonaxial exceptional sphere carries a fixed horizontal orthogonal map

Let p=(v,z_0) with v∈R² nonzero be exceptional and Q_p not divide D. By (1), w=f_h(p) has norm ||v||>0. The sphere identity after subtracting known norms and unchanged heights becomes
    w·F(X) = v·X_h
in the real sphere function field. Choose an orthogonal matrix O taking v to w. Then G=O^T F has the same norm as X_h and satisfies v·G=v·X_h. In an orthonormal frame aligned with v, the first components agree and the second components have equal squares. The sphere function field is a domain because Q_p is irreducible (rank-three homogeneous quadratic part). Hence the second component is either the unchanged second component or its negative, as a rational identity on the whole sphere.

There is therefore one R_p∈O(2) with F(X)=R_p X_h on the sphere. Clearing denominators, Q_p divides P_i(X)−D(X)(R_p X_h)_i for i=1,2. The matrix is unique: distinct linear maps cannot agree on a whole nondegenerate sphere. If f is not globally isometric, for any fixed R∈O(2) at least one of these two polynomials is nonzero of degree at most d+1. Therefore at most floor((d+1)/2) distinct exceptional spheres carry that particular R, by coprimality of distinct Q_p.

At most floor(d/2) vacuous exceptional spheres satisfy Q_p|D, so discard their centers in the next argument.

## 4. Bounding all nonaxial centers without assuming their positions

For each determinant sign, choose one nonaxial exceptional representative p0 with Q_p0 not dividing D, if it exists. Consider another p of that sign. If R_p=R_p0, the bound in Section 3 applies. Otherwise R_p−R_p0 is invertible: two orientation-preserving 2D orthogonal matrices differ in determinant by the positive squared norm of their rotation-parameter difference, and the same computation with one reflection factor gives a nonzero negative determinant for two distinct orientation-reversing matrices.

The affine complex intersection S_p∩S_p0 has a positive-dimensional component: subtract the sphere equations to get a real plane; in orthonormal coordinates on that plane the equation is u²+v²=c, with c real, including the pair of isotropic lines at c=0. On this intersection, wherever D≠0, both maps must agree, hence (R_p−R_p0)X_h=0 and X_h=0. The z-axis intersects S_p0 in at most two complex points. Thus **every** curve component of S_p∩S_p0 lies inside D=0 (otherwise its nonempty Zariski-open part cannot lie in the finite axis intersection). Each such component must be a component of S_p0∩V(D), whose total curve degree is at most 2d by Bézout since Q_p0 does not divide D.

Any positive-dimensional affine complex curve lies on at most two unit spheres with distinct real centers. Indeed for three noncollinear centers subtraction yields an affine complex line in a nonzero real direction; its squared norm has nonzero quadratic coefficient, so intersection with a sphere is finite. For three distinct collinear real centers the two linear subtraction equations are incompatible. Consequently each component of S_p0∩V(D) accounts for at most one other center p. There are at most 2d such centers for the chosen sign and representative.

Including the same-matrix possibilities, both determinant signs, and the vacuous spheres, the number of nonaxial exceptional centers is at most
    floor(d/2)+2 floor((d+1)/2)+4d.
This proves the claimed O(d) bound. A second distinct exceptional line is impossible unless f is isometric.

## 5. Preserved-unit incidence consequence

Exceptional points on L account for at most 2n incident unit edges because each unit sphere intersects a real line in at most two points. The finite nonaxial exceptional set costs O(d n) more. Every remaining center p has a proper degree-at-most-2d polynomial section of S_p containing all its preserved-unit neighbors among the remaining centers. These marked incidences are reciprocal. The [A71 reciprocal spherical-curve theorem](reciprocal-spherical-curves-agent71.md), with the unbalanced explanation in [A61 Section 4](rational-rigidity-agent61.md), gives O_d(n^(4/3)) edges. Add the exceptional edges. No forbidden-circle assumption is needed.

## 6. Scope and reproducibility

This removes the line-containing case of the remaining exceptional-surface problem after A61. It neither proves the general rational rigidity theorem for line-free curved exceptional surfaces nor gives a general bound on the same-field unit-distance extremum U(n). The source problem's unrestricted acute-triple and unit-pair bottlenecks remain open. No original count change. The algebraic integer-model checks for the step-order lemma, rotation/reflection determinants, and two-axis-center cancellation are in [ExceptionalLine140.lean](../sims/ExceptionalLine140.lean), run under Lean 4.36.0-rc2 (six declarations; only standard axioms). They are not a formalization of the real rational geometry or incidence theorem. Scoped external novelty and independent mathematical review remain HOLD.
