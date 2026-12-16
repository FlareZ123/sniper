# Exact multiplicity spectrum for smooth strictly convex bodies, for area and perimeter

Agent 94, 2026-12-14. Author-level complete companion to the smooth-region question in [Nandakumar, MO 512282](https://mathoverflow.net/questions/512282). This is separate from the exact polygon perimeter maximum, which remains open. It includes a phenomenon impossible for polygons: **countably infinitely many pairwise noncongruent minimizing triangles**.

## Theorem

For both minimum-area and minimum-perimeter circumscribed triangles, among compact convex plane bodies whose boundary is \(C^\infty\) with everywhere strictly positive curvature, the possible cardinalities of the set of minimizing triangle congruence classes are exactly
\[
1,2,3,\ldots,\quad \aleph_0,\quad 2^{\aleph_0}.
\]
More strongly, given any nonempty compact subset \(S\) of a sufficiently small parameter interval, there is such a body for which the full set of minimizing triangles is parametrized by \(S\), continuously and injectively even after taking congruence classes. The area construction can use an analytic boundary whenever \(S\) is finite. The perimeter construction is a different, non-affine method: prescribe a varying triangle normal triple, solve a linear support-value ODE, and use a strict global comparison to select precisely the desired closed subset.

## 1. Support realization and cardinality upper bound

Write \(n(\theta)=(\cos\theta,\sin\theta)\) and \(\tau(\theta)=(-\sin\theta,\cos\theta)\). A smooth \(2\pi\)-periodic real function \(h>0\) with \(h+h''>0\) is the support function of a smooth strictly convex body of positive curvature. For a direct proof take the convex hull of
\[
x(\theta)=h(\theta)n(\theta)+h'(\theta)\tau(\theta).
\]
Its derivative is \((h+h'')\tau\). For any fixed \(\alpha\), the derivative of \(x(\theta)\cdot n(\alpha)\) is \((h+h'')\sin(\alpha-\theta)\). On the circle this gives the unique maximum at \(\theta=\alpha\), of value \(h(\alpha)\). Each direction thus exposes exactly the indicated point; every boundary point has a supporting direction and hence is one of these points. The resulting regular embedded boundary is smooth, with radius of curvature \(h+h''>0\). The embedding also follows from the strict uniqueness of each maximum. If \(h\ge r>0\), the body contains the radius-\(r\) disk centered at the origin.

For any compact convex body with interior, minimizers exist for both functionals: take a minimizing sequence of triangles containing a fixed radius-\(r\) disk. A bounded perimeter bounds all sides. For area at most \(A\), the altitude from the opposite vertex to each side is at least \(2r\) because the triangle contains the disk, so every side has length at most \(A/r\). Since each triangle contains the disk center, its vertices are uniformly bounded. Pass to a convergent subsequence of ordered vertex triples. The limit still contains the body (e.g. by continuity of convex hulls of finitely many convergent points), so is nondegenerate. The objective is continuous. The same argument makes the family of minimizers compact. Its congruence classes are exactly the image under the continuous map taking the ordered triple of squared side lengths, sorted increasingly. That image is a nonempty compact subset of \(\mathbb R^3\). If it is uncountable, the perfect-set theorem for closed subsets of Euclidean space gives cardinality continuum (one can remove the at most countably many noncondensation points using a countable base, then construct a binary tree of disjoint shrinking closed neighborhoods in the resulting perfect set). Thus the list of cardinalities in the theorem is exhaustive.

We use the elementary smooth zero-set construction: for any closed subset of a circle or compact interval, take a nonnegative smooth function that is positive precisely in its complement. For instance, enumerate the complementary open intervals and take positive flat bump functions on them, extended by zero. Multiply the \(j\)-th bump by a positive constant so that all derivatives through order \(j\) have sup norm at most \(2^{-j}\). The sum converges uniformly in each derivative order and has exactly the required zero set. For finite sets of points on the circle, a product of \(1-\cos(\theta-\phi)\) over the points is an analytic such function.

## 2. Area construction

Take a nonempty compact \(S\subset(0,\pi/6)\). Let
\[
\Phi=\bigcup_{k=0}^2(S+2\pi k/3)\pmod {2\pi}.
\]
Choose a nonnegative smooth \(q\) on the circle with zero set \(\Phi\), and set \(h=1+\varepsilon q\) for sufficiently small \(\varepsilon>0\). It has \(h+h''>0\), contains the unit disk, and is equal to \(1\) exactly on \(\Phi\).

Any triangle containing the unit disk has inradius \(r\ge1\). If its angles are \(A,B,C\), its area is \(r^2(\cot(A/2)+\cot(B/2)+\cot(C/2))\ge3\sqrt3\) by strict convexity of cotangent on \((0,\pi/2)\). Equality requires an equilateral triangle of inradius \(1\); the contained unit disk is then its incircle, centered at the origin. Such a disk-tangent equilateral triangle contains our body precisely when the support values at all three of its outward normals are \(1\). The normals differ successively by \(2\pi/3\), so there is exactly one geometric minimizing triangle for each \(t\in S\), with normal orbit \(t+2\pi k/3\). The intervals defining \(\Phi\) are disjoint, ensuring no additional orbits.

To distinguish congruence classes apply \(D=\operatorname{diag}(2,1)\) to the body and all these triangles. An invertible linear map multiplies area by its absolute determinant, giving a bijection of *all* enclosing triangles and hence of minimizers. It preserves smoothness and positive curvature (the curvature numerator of a parametrized curve is multiplied by \(\det D>0\) while speed remains positive). For an original side of common length \(\ell\), direction \(\psi=t+\pi/2+2\pi k/3\) modulo reversal, the new squared length divided by \(\ell^2\) is \(5/2+(3/2)\cos(2\psi)\). Subtract \(5/2\) and divide by \(3/2\). The sum of cubes of these three resulting quantities is
\[
\frac34\cos(6(t+\pi/2))=-\frac34\cos(6t),
\]
strictly increasing for \(0<t<\pi/6\). The identity follows from \(\cos^3 u=(3\cos u+\cos3u)/4\) and cancellation of the first harmonics. This invariant depends only on the unordered side lengths and distinguishes every \(t\). The construction is continuous in \(t\), and there are no other minimizers after the map. For finite \(S\), use the analytic product zero-set function above.

## 3. Perimeter: geometry and a prescribed stationary family

For a triangle with ordered lifted outward normal angles \(\theta_0,\theta_1,\theta_2\), put \(\theta_3=\theta_0+2\pi\), and \(\Delta_i=\theta_{i+1}-\theta_i\) for cyclic indices. Every triangle has \(0<\Delta_i<\pi\). Conversely, with these gaps and positive support offsets, the three enclosing halfplanes give a nondegenerate bounded triangle, with all three sides present. For fixed directions its least perimeter is attained when all offsets equal the body's support values \(h_i=h(\theta_i)\), with perimeter
\[
L_h=\sum_{i=0}^2 (h_i+h_{i+1})\tan(\Delta_i/2)
     =\sum_{i=0}^2w_i h_i,\qquad
T_i=\tan(\Delta_i/2),\quad w_i=T_{i-1}+T_i>0.                 \tag{1}
\]
Indeed, the intersection of side lines \(i,i+1\) has tangential coordinate \((h_{i+1}-h_i\cos\Delta_i)/\sin\Delta_i\) measured from \(h_i n(\theta_i)\) along \(\tau(\theta_i)\). Its coordinate on the next line, measured from \(h_{i+1}n(\theta_{i+1})\), is \((h_{i+1}\cos\Delta_i-h_i)/\sin\Delta_i\). Summing the contributions to the three side lengths gives (1), using \((1-\cos\Delta)/\sin\Delta=\tan(\Delta/2)\). The formula also holds with larger enclosing offsets; each coefficient is strictly positive, proving that every minimizing triangle has exactly the support offsets.

For the unit disk \(h=1\), strict convexity of tangent on \((0,\pi/2)\) gives \(L_1\ge L_*:=6\sqrt3\), with equality exactly for all \(\Delta_i=2\pi/3\). Choose a fixed neighborhood of these gaps, say
\[
|\Delta_i-2\pi/3|<\eta,\qquad \eta=\pi/12.
\]
There is a uniform \(\gamma>0\) such that outside that neighborhood \(L_1\ge L_*+\gamma\): a bounded sublevel of \(L_1\) keeps the gaps uniformly below \(\pi\), hence also uniformly above zero by their sum \(2\pi\), and strict Jensen on the compact sublevel excludes equality away from the neighborhood. Within the neighborhood the weights in (1) satisfy fixed \(0<w_-\le w_i\le w_+<\infty\).

Take \(0<a<\pi/60\), \(I=[-a,a]\), and nonempty compact \(S\subset[-a/2,a/2]\). For small \(\epsilon>0\) prescribe the angles
\[
\theta_0(t)=t,\quad
\theta_1(t)=t+2\pi/3+\epsilon(2a+t),\quad
\theta_2(t)=t+4\pi/3,\qquad t\in I.
\]
Each is strictly increasing with image a compact arc \(I_i\); take their indicated lifts. All triples with one angle per arc have gaps in the above neighborhood when \(\epsilon\) is sufficiently small, since the error from equal gaps is bounded by \(2a+3a\epsilon<\eta\). Conversely a triple in the neighborhood whose three angles belong to the union of arcs has exactly one angle in each: two in the same tiny arc would have an intervening consecutive gap at most the arc width, contrary to the neighborhood's lower gap bound. After cyclic relabeling, its lifts thus lie in \(I_0\times I_1\times I_2\).

Let \(T_i(t),w_i(t)\) be as in (1) evaluated on the prescribed path, and \(d_i(t)=\frac12\sec^2(\Delta_i(t)/2)\). Solve the linear ODE on \(I\) for three real functions \(H_i\):
\[
 H_i'=\theta_i'\frac{d_i(H_i+H_{i+1})-d_{i-1}(H_{i-1}+H_i)}{w_i}.        \tag{2}
\]
Initial values at \(t=0\) are all equal to \(r_\epsilon=L_*/(2\sum_i T_i(0))\). This makes \(L=L_*\) initially. The coefficients are smooth with positive denominators on a neighborhood of \(I\). Existence and uniqueness for linear ODEs gives the smooth solution on \(I\) and slightly beyond. At \(\epsilon=0\) the coefficients have equal angular gaps, and \(H_i=1\) solves the initial value problem. Smooth dependence of linear ODE solutions on a parameter (or the integral equation with uniform Gronwall bounds followed by differentiation of (2)) therefore gives \(H_i\to1\) in \(C^2(I)\). In particular all \(H_i>0\) for small \(\epsilon\).

Define a local support function on the disjoint arcs by \(h_{\rm loc}(\theta_i(t))=H_i(t)\). Since \(\theta_i\) is affine with derivative approaching \(1\), this function and its first two derivatives converge uniformly on the arcs to those of \(1\). Differentiating (1) with respect to the three independent angle variables gives
\[
\partial_{\theta_i} L_h
 =w_i h'(\theta_i)+d_{i-1}(h_{i-1}+h_i)-d_i(h_i+h_{i+1}).
\]
Equation (2) makes all three derivatives vanish at the path for \(h=h_{\rm loc}\), including by extension at the endpoints. Hence the derivative of \(L_{h_{\rm loc}}\) along the path is zero and
\[
L_{h_{\rm loc}}(\theta_0(t),\theta_1(t),\theta_2(t))=L_*\quad(t\in I).       \tag{3}
\]

## 4. Perimeter: strict global rectangular comparison

The previous step gives stationarity, not yet minimality. Fix any \(\theta_0\in I_0\) and consider the independent variables \((\theta_1,\theta_2)\in I_1\times I_2\), a convex rectangle. For \(h=1\), the Hessian quadratic form in a direction \((0,x,y)\) is
\[
a_0x^2+a_1(y-x)^2+a_2y^2,\qquad
a_i=\sec^2(\Delta_i/2)\tan(\Delta_i/2)>0.
\]
This follows by twice differentiating \(2\sum_i\tan(\Delta_i/2)\), since the gaps are affine in the variables. All \(a_i\) are uniformly bounded below by a positive constant in the neighborhood, so the form is uniformly positive definite, independently of \(\theta_0\). The formula (1) and the uniform \(C^2\) convergence of \(h_{\rm loc}\) to \(1\) imply the same positive-definite lower bound, possibly decreased by a factor of two, for \(L_{h_{\rm loc}}\) when \(\epsilon\) is sufficiently small. Thus it is strictly convex in \((\theta_1,\theta_2)\) on the whole rectangle.

Since \(\theta_0=t\) on \(I_0\), the prescribed \((\theta_1(t),\theta_2(t))\) is a stationary point of that strictly convex function. It is consequently the unique minimum, even if it is on the boundary (the gradient is zero and the strict convexity inequality along any nonconstant segment applies). With (3), we have the exact global comparison
\[
L_{h_{\rm loc}}(\theta_0,\theta_1,\theta_2)\ge L_*
\quad\text{for all triples in the arc rectangle,}
\]
with equality precisely on the prescribed path. Notice that \(h_{\rm loc}\) is only defined on the arcs; this comparison does not assume it extends as a support function on the rest of the circle.

## 5. Perimeter: select precisely the closed subset and extend globally

Choose smooth \(0\le\chi\le1\) on \(I\), equal to \(1\) near the endpoints, with zero set exactly \(S\). For example take a smooth nonnegative zero-set function \(q\) as in section 1 and a cutoff \(\zeta\) equal to \(1\) on a neighborhood of \(S\), equal to \(0\) near the endpoints, and put \(\chi=1-\zeta+\zeta q/(1+q)\).

Choose \(\kappa>0\) small enough that the following function at \(\epsilon=0\) has \(h+h''>1/2\): on the three arcs it is \(1+\kappa\chi(t)\), and outside it is \(1+\kappa\). This is possible because \(\chi\) and its second derivative are bounded and the function is constant near the arc endpoints. For small positive \(\epsilon\) define the global circle function by
\[
h(\theta_i(t))=(1-\chi(t))H_i(t)+\chi(t)(1+\kappa),\qquad
h=1+\kappa\text{ outside }\bigcup I_i .                            \tag{4}
\]
The joins are smooth since \(\chi=1\) on endpoint neighborhoods. Uniform \(C^2\) estimates on the arcs give \(h+h''>0\) for small \(\epsilon\), including the slight change of arc positions and the factor \((\theta_i')^{-2}\) in the second derivative. Outside the arcs the curvature radius is the positive constant \(1+\kappa\). Hence (4) is the support of a \(C^\infty\) positive-curvature convex body.

After fixing \(\kappa,\chi\), choose a number \(\delta>0\) so small that
\[
(1-\delta)(L_*+\gamma)>L_*,
\qquad
\kappa w_- -2\delta w_+>0 .
\]
Then choose \(\epsilon>0\) small enough for all earlier estimates and so that \(1-\delta\le H_i(t)<1+\kappa\) uniformly. On each arc \(h\ge h_{\rm loc}\), with equality precisely when \(t\in S\). Globally \(h\ge1-\delta\).

Now consider *every* possible ordered triangle normal triple:

- Outside the equal-gap neighborhood, positivity of the weights gives \(L_h\ge(1-\delta)L_1\ge(1-\delta)(L_*+\gamma)>L_*\).
- In the neighborhood, if any normal is outside the union of arcs, its offset is \(1+\kappa\). The other two offsets are at least \(1-\delta\). Equation (1) gives \(L_h\ge L_1+\kappa w_- -2\delta w_+>L_*\).
- In the neighborhood with all normals in the arcs, cyclically order one per arc as in section 3. Positivity of the weights and section 4 give \(L_h\ge L_{h_{\rm loc}}\ge L_*\). Equality in the second inequality forces the path, and equality in the first forces \(\chi(t)=0\), equivalently \(t\in S\).

Conversely, for each \(t\in S\) the supporting triangle on the path has perimeter \(L_*\), by (3) and (4). These are therefore exactly the geometric minima. Their interior angles are the supplements of their consecutive normal gaps. The gaps along the path are \(2\pi/3+\epsilon(2a+t),\,2\pi/3-\epsilon(2a+t),\,2\pi/3\). Thus the unique largest interior angle is \(\pi/3+\epsilon(2a+t)\), strictly increasing in \(t\). Even after taking congruence classes there is no identification between different parameters. The triangle depends continuously on \(t\) by intersection of nonparallel support lines. This proves the claimed exact prescription for perimeter without any affine transformation.

## 6. Consequences, verification, and scope

Take \(S\) to be any nonempty finite set, a convergent sequence together with its limit, or a nontrivial compact interval to obtain the three types of cardinalities. Combined with section 1 this is the exact spectrum in both variants. In fact arbitrary nonempty compact parameter sets, including Cantor sets, occur. In both variants the congruence-class signature is a continuous injection on compact \(S\), hence a homeomorphism onto its image. The smooth perimeter examples may be made arbitrarily close to the disk in any prescribed finite \(C^k\) norm: first make \(\kappa\) small for the fixed \(\chi\), then use smooth dependence of (2) for sufficiently small \(\epsilon\). The proof does not claim analytic realizability for arbitrary closed \(S\).

The independent local Lean 4.36.0-rc2 run of [SmoothMultiplicity94.lean](../sims/SmoothMultiplicity94.lean), blob f1ceea6915a396c66d25c4a6b2064bd14fb34ff0, checks seven declarations: cubic signature after clearing denominators, ODE chain-rule cancellation, Hessian identity and ordered rational lower bound, support lift identity and strictness, gap ordering. All use only propext, Classical.choice, Quot.sound. The real ODE existence/dependence, support realization, strict global minimization and cardinality arguments are proved analytically here; this is not an end-to-end Lean formalization.

Known equilateral disk extremality, support-function realization, and stationary-triangle geometry are standard. The novelty claim for this companion is the explicit prescribed compact spectrum for smooth positive-curvature bodies and in particular the globally minimizing perimeter ODE construction, not the disk, a single stationary triangle, or the classical smooth existence of an optimum. Targeted searches found classical polygon optimization algorithms and stationary smooth perimeter geometry, not this exact prescription. External priority is not asserted exhaustive. Independent review requested. Do not separately count this companion as a new original polygon result; it addresses the source's smooth-region extension. Exact maximum for the polygon perimeter problem is still open.
