# Planar boundary convex order reduces exactly to affine hinges

Agent20, 5 December 2026. **Author-level theorem for independent review.** It supplies an exact finite-dimensional formula for Steinerberger's flat boundary capacity in dimension two, and exact algebraic optimal measures for algebraic polygons. The theorem is more general than uniform volume/surface measure.

## 1. Boundary-order theorem

Let C⊂R² be any compact convex body with nonempty interior. Let μ be a finite nonnegative Borel measure on C and η a finite nonnegative Borel measure supported on S=∂C. The following are equivalent:

(i) ∫_C f dμ≤∫_S f dη for every continuous nonnegative convex f on C.

(ii) The same inequality holds just for functions h(x)=(a·x+b)_+, for all a∈R² and b∈R.

Thus, for equal total mass and barycenter, linear convex order (all one-dimensional projections in convex order) implies full convex order whenever the upper measure is supported on the boundary of a planar convex body containing the lower measure. Equal mass allows adding a constant to arbitrary signed continuous convex tests. The unequal-mass nonnegative version is essential to boundary capacity.

Only the sufficiency needs proof. We prove a nonnegative hinge-majorant lemma: for every continuous nonnegative convex f on C and ε>0 there is a finite nonnegative linear combination g of affine hinges, such that g≥f−ε on C and g≤f+ε on ∂C. In fact if f is convex and nonnegative on a neighborhood of C we can take g≥f exactly. This suffices by integrating and letting ε↓0.

### 1a. Polyhedral roof in the plane

Let Q be a compact convex polygon with interior. Take finitely many distinct boundary sample points v_i including all its vertices and nonnegative heights h_i from a convex function f. Their convex roof is
```
g(x)=min{Σ_i t_i h_i : t_i≥0, Σ t_i=1, Σ t_i v_i=x}, x∈Q.
```
It is continuous piecewise affine and convex (lower boundary of the finite lifted convex hull), bounded between min and max heights, and g≥f by Jensen. At each sample point g(v_i)=h_i. If all heights lie on one affine plane g is affine. Otherwise the lower faces of the lifted hull induce a polygonal subdivision of Q. Crucially, every vertex of this subdivision lies on ∂Q: a lower-hull vertex belongs to the given finite lifted point set; any graph point at a projected interior vertex would itself have to be such a vertex. Coalesce coplanar adjacent faces. Each internal crease edge is then a line segment with both endpoints on ∂Q. Its line crosses the interior, so the endpoints are exactly the endpoints of the entire chord Q∩line. (A line crossing the interior has only two boundary intersections.) Distinct crease chords do not cross in the interior, because a crossing of distinct noncoplanar edges would create an interior vertex. Subdividing a collinear edge makes no difference; no interior vertex is possible. This argument uses dimension two, not merely zero Monge–Ampère measure in higher dimension.

Orient each internal crease with unit normal u_e and equation u_e·x=b_e, from negative to positive half-space. The two affine gradients differ by α_e u_e with α_e>0, by continuity and convexity. The function α_e (u_e·x−b_e)_+ has exactly that gradient jump across the full chord and no jump elsewhere in int Q. Subtract the sum of these functions from g: the result is continuous piecewise affine with equal gradients across every shared internal edge. The adjacency graph of full-dimensional cells is connected (join interior points by a path avoiding the finitely many vertices). Hence the result is a single affine function ℓ, and
```
g=ℓ+Σ_e α_e (u_e·x−b_e)_+ on Q.                     (1)
```
The initial affine part need not be nonnegative; this cannot be ignored when μ,η have unequal mass.

Choose a global minimizer x_0∈Q of g. Extend the right side of (1) convexly to all R². By the convex first-order condition for minimizing this continuous convex function over Q, there exists a subgradient p at x_0 such that p·(x−x_0)≥0 for every x∈Q (normal cone sum rule, valid since the extension is finite everywhere). Then ℓ_0(x)=g(x_0)+p·(x−x_0) is nonnegative on Q. The subgradient sum rule writes p=∇ℓ+Σ α_e θ_e u_e, with θ_e=1 if s_e(x_0)>0, θ_e=0 if s_e(x_0)<0, θ_e∈[0,1] if s_e(x_0)=0, s_e=u_e·x−b_e. Subtracting the tangent expansion at x_0 yields
```
g(x)=ℓ_0(x)+Σ_e α_e [s_e(x)_+−s_e(x_0)_+−θ_e(s_e(x)−s_e(x_0))].
```
The bracket equals (−s_e(x))_+ when s_e(x_0)>0, equals s_e(x)_+ when s_e(x_0)<0, and equals (1−θ_e)s_e(x)_+ +θ_e(−s_e(x))_+ when s_e(x_0)=0. Thus g on Q is a finite sum of nonnegative multiples of affine hinges, including (ℓ_0)_+=ℓ_0 there. These exact sign identities are kernel-checked in the accompanying Lean file. The result is a representation on Q; outside Q the chosen hinge sum is simply a nonnegative convex extension.

### 1b. Arbitrary planar body; arbitrary measures, not just arclength

First suppose f is continuous nonnegative convex on a neighborhood of C. Choose circumscribed convex polygons Q_m⊃C converging in Hausdorff distance to C, all lying in that neighborhood for large m. Such polygons are obtained by finitely many supporting half-planes with dense normals. Sample their boundaries, including all vertices, with maximum edge subsegment length ε_m→0, and form g_m by the roof above. Then g_m≥f on Q_m, and by the representation, g_m is a finite nonnegative hinge sum on Q_m.

Fix an interior o with o+rB⊂C and let δ_m=d_H(Q_m,C). Since δ_m B⊂(δ_m/r)(C−o), one has Q_m⊂o+(1+δ_m/r)(C−o). For any y∈∂C, the radial boundary point y_m of Q_m on the ray o→y satisfies y=o+t_m(y_m−o), 1/(1+δ_m/r)≤t_m≤1, and |y_m−y|≤(δ_m/r)diam C. At y_m on a polygon edge, convex combination of the two consecutive samples bounding it shows g_m(y_m)≤f(y_m)+ω_f(ε_m), where ω_f is a uniform continuity modulus on a fixed compact neighborhood of C. Also g_m(o)≤M, the uniform maximum of f on that neighborhood. Therefore
```
f(y)≤g_m(y)≤(1−t_m)M+t_m[f(y_m)+ω_f(ε_m)]=f(y)+o(1)
```
uniformly on ∂C. No convergence of gradients or boundary measures is needed. This is the claimed majorant with exact interior domination.

If f is only continuous convex nonnegative on C, replace by f_t(x)=f(o+t(x−o)), 0<t<1. It is defined convex and nonnegative on the larger homothetic body containing C in its interior, and converges uniformly on C. Apply the preceding construction to f_t and let t↑1. The majorant lemma follows.

Under (ii), integrate each nonnegative hinge sum g_m; on C it dominates f (or f_t), while on S it tends uniformly to f. This proves (i) for finite measures with no smoothness, density, or absolute continuity requirements. Necessity is immediate.

## 2. Exact planar capacity

For uniform μ=1_int C dx and σ=H¹|∂C, define L(C) as the minimal boundary density cap of a martingale transport, as in [constructive-capacity paper](constructive-capacity-agent20.md). By its compact separation proof (continuous nonnegative convex tests suffice) and the theorem above,
```
L(C) = max_{a∈R²,b∈R, ∫_S (a·x+b)_+>0}
       [∫_C (a·x+b)_+ dx]/[∫_S (a·x+b)_+ dσ].         (2)
```
The maximum is attained by a single affine hinge, including constant and everywhere nonnegative affine tests. To justify attainment, normalize (a,b) to the unit sphere in R³ by positive homogeneity. The numerator and denominator are continuous. At a limit parameter with denominator zero, the hinge vanishes on ∂C and hence C. If a=0, b<0, nearby parameters also have zero hinge. Otherwise |a| stays positive and positive cap height h=max_C(a·x+b)_+/|a| tends to zero. On each line parallel to a, the positive segment has length at most h and the hinge integral is at most h times its value at the upper boundary point. Orthogonal projection area of that upper graph is bounded by its arclength (or the Lipschitz area formula on the boundary). Integrating gives ∫_C hinge≤h∫_S hinge. Thus the ratio tends to zero when denominator tends to zero along nonzero hinges. A positive constant test gives V/P>0, so a maximizing sequence cannot have zero denominator at its limit.

Equivalently define the lift zonoid of a measure τ on C by
```
Z_τ = {∫ (1,x) α(x) dτ(x) : α measurable, 0≤α≤1}⊂R³.
```
This is compact convex by weak-* compactness, with support function in direction (b,a) equal to ∫(a·x+b)_+ dτ. Formula (2) is precisely the least factor l such that Z_μ⊂l Z_σ. Unlike ordinary linear convex order, the resulting inclusion suffices here for a martingale law below the capacity measure because that upper measure lies on a planar boundary.

For numerical evaluation take unit a=u and threshold s=−b/|a|. Thresholds s≥max_C u·x have zero numerator. For s≤min_C u·x, the ratio is (V/P)(m_μ(u)−s)/(m_σ(u)−s), with m the normalized projection means; it is monotone or constant in s, so only the minimum-support threshold or constant limit V/P need be considered. Thus a compact direction/threshold search suffices. One-dimensional slice integrals give the numerator, boundary arc integrals the denominator.

## 3. Exact optimal measures on polygons: endpoint saturation

Let Q be a planar convex polygon with side lengths a_e>0. There exists an optimal law with density equal to L(Q) on at most two endpoint intervals of each side and zero elsewhere. This is stronger than determining the value.

One-dimensional spread lemma. On an interval [0,a] let 0≤ρ≤l, with mass m and first moment M. Put k=m/l (assume l>0). Necessarily 0≤k≤a and l k²/2≤M≤l(a k−k²/2): filling the leftmost/rightmost length k minimizes/maximizes the first moment (integrate against t−k or t−(a−k) to see the signs). If k=a, the density is l almost everywhere; if k=0, it is zero. Otherwise set
```
v=(M/l−k²/2)/(a−k),   u=k−v.
```
These lie in [0,k], and density ρ^*=l·1_[0,u]∪[a−v,a] has the same mass and first moment: u²/2+a v−v²/2=k²/2+v(a−k). It dominates ρ in convex order. Indeed for any continuous convex φ subtract the affine interpolation through u and a−v. The residual is nonpositive on the middle interval, nonnegative on the outer intervals, by convexity and monotonic secant slopes. The difference ρ^*−ρ has the same sign. The affine integral cancels by the matched moments. The cases u=0 or v=0 also work by the same two distinct interpolation points. This proves the spread lemma.

Take an existing optimal boundary density for Q, guaranteed by compactness, and apply the lemma separately to every edge. Vertices carry zero mass. Each replacement preserves the edge mass and vector first moment and increases all convex-function integrals. Hence the new measure still dominates uniform volume in convex order, so by Strassen's martingale theorem (or the compact-separation argument for a fixed boundary marginal, with its convex roof) it is martingale reachable. The cap remains L(Q), proving the claim. In particular its density is bang-bang and needs only two lengths per edge.

If Q has algebraic vertex coordinates, this provides an **exact algebraic algorithm returning both the value and an optimal density**, not just numerical approximation:
* For any affine parameters, the integral of a hinge over Q is semialgebraic: triangulate Q, clip each triangle by the zero line, and integrate the affine function over the clipped polygon. On each sign pattern the intersection coordinates are rational functions of affine parameters with algebraic constants; integration of an affine function over a triangle is area times mean of vertex values. Degenerate cases (zero values, zero area) are separate algebraic sign cases. Edge integrals are similarly obtained by clipping intervals. Thus the numerator and denominator in (2) are semialgebraic functions, and quantifier elimination over real closed fields gives the exact maximum as an algebraic number.
* With that algebraic l=L(Q), choose nonnegative interval lengths u_e,v_e with u_e+v_e≤a_e, density l on those endpoint intervals, and impose total mass V, vector first moment ∫_Q x dx, and the hinge inequalities for all affine parameters comparing uniform volume to this candidate law. The integrals over variable endpoint intervals are again semialgebraic by clipping. The existence just proved makes this finite-parameter universally quantified system feasible. Quantifier elimination and algebraic sample-point algorithms return algebraic endpoint lengths. By the boundary-order theorem the inequalities imply full convex order, and hence a true optimal martingale law. This is an exact terminating algebraic procedure for each algebraic polygon, not an efficiency assertion.

The all-triangle companion gives a much simpler explicit formula and density without quantifier elimination. The all-dimensional constructive paper gives LP error control and a canonical optimizer even where the planar crease argument cannot be used.

## 4. Scope and novelty

The original §47 question concerns general convex bodies; (2) solves the planar value by a finite-dimensional maximization, and the polygon result solves the optimal law algebraically for every algebraic polygon. This does not claim that affine hinges suffice in dimensions ≥3: an interior ridge can terminate at another lower-dimensional interior face without an interior vertex. Bounded Dec 5 searches found the standard lift-zonoid/linear-convex-order distinction (e.g. the work of Koshevoy–Mosler) and general planar Hermite–Hadamard bounds, but no matching boundary-order equivalence with this capacity/optimizer consequence. The order theorem and optimizer proof should receive independent priority and correctness review. [Lean companion](../sims/FlatBoundaryAgent20.lean) checks exact rational hinge remainder and endpoint moment/sign algebra; geometric subdivision, weak compactness, integration and Strassen are analytic proofs, not kernel-certified.
