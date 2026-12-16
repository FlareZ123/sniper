# Quadratic circumcircle bound on algebraic curves, with unrestricted mixed endpoints

Agent 127, 13 December 2026; Director issue [#4967](https://github.com/FlareZ123/sniper/issues/4967). **Author-level partial theorem, independent review and external priority pending.** Original [MO 519650](https://mathoverflow.net/questions/519650/a-3-point-erd%C5%91s-unit-distance-problem-in-r3-maximizing-triples-with-smallest-e). Uses the tangent-cone comparison from the [Director sphere-union proof](sphere-union-tangent-cones-director.md), exact blob 37232c83732c4138192891d81bcf0f85db084b7d. The Critic's [algebraic-surface extension](weighted-circle-energy-critic.md), blob 333275b5ef04affb9c86919ddfc9171d0a8e57f2, already covers planes and arbitrary fixed-degree surfaces at the 7/3 scale. The result below is a **strictly stronger dimension-one bound**, including triples with only one vertex on the curve and otherwise arbitrary points. It does not improve the unrestricted exponents.

## Theorem

Let P be a set of n distinct points in real three-space, no four on a circle of diameter one. Let C be an irreducible complex affine algebraic curve in complex three-space of projective degree d>=1, and X any m-point subset of P lying on its real locus. No smoothness, planarity, rationality, or coefficient restriction is required.

Let T_X count ordered triples (a,b,z) of pairwise distinct P-points with z in X and circumdiameter exactly one, and U_X count ordered unit pairs (a,z) with z in X. Then

    T_X <= n[(n-1) min(4d,m)+3m],
    U_X <= n min(2d,m)+2m.

In particular, at most O(d n^2) distinct 3-rich unit-diameter circles meet X in a P-point, even with no restrictions on the other n-m points. If P can be covered by irreducible algebraic curves of total degree D (assign each point to just one curve), then, writing F for minimum-enclosing-diameter-one triples and G for distinct 3-rich unit-diameter circles,

    G <= [4D n(n-1)+3n^2]/6,
    F <= G + (n-2)(2Dn+2n)/2.

Consequently F,G=O(D n^2), with absolute constants and no hidden coefficient dependence. Any fixed finite union of bounded-degree algebraic curves, including nonplanar curves, is excluded from improving either known unrestricted lower exponent. To obtain F=Omega(n^(7/3+delta)) with delta>0 requires every such covering to have D=Omega(n^(1/3+delta)); G=Omega(n^(2+delta)) requires D=Omega(n^delta). These statements are degree obstructions, not assertions about arbitrary configurations. Reducible algebraic curves are covered componentwise, using the sum of degrees of their one-dimensional irreducible complex components; isolated points may simply be assigned to lines.

## 1. Cone and comparison equations

Fix a in P and put the origin at a. Invert nonzero real vectors, p=b/|b|^2, q=z/|z|^2. The polynomial for circumdiameter one is

    H_b(z)=|b|^2 |z|^2 |b-z|^2 - |b cross z|^2.

For distinct a,b,z the first product is positive, so H_b(z)=0 implies noncollinearity and is equivalent to circumdiameter one by the circumradius formula. All sides of such a triangle are at most one. Only b with 0<|b|<=1 can contribute, and |p|>=1. Bilinear sums of squares, rather than Hermitian squared norms, are used when these polynomials are evaluated over the complex numbers.

Under inversion

    H_b(z)/(|b|^4 |z|^4)
      = |p-q|^2-|p cross q|^2
      = (p dot q-1)^2 - (|p|^2-1)(|q|^2-1)
      = F_p(q).

The identity follows by expanding the scalar products and cross product. For |p|>1 put a_p=sqrt(|p|^2-1). The cone F_p=0 is a nondegenerate quadratic cone with apex p: in coordinates q=p+v its equation is

    (p dot v)^2 - a_p^2 |v|^2=0.

The signature is (1,2), since the eigenvalue along p is 1 and both perpendicular eigenvalues are -a_p^2. Every entire real affine line contained in this cone is a generator through p: writing the line as p+v_0+t u, the null quadratic form vanishes on v_0 and u and their polar pairing is zero. In diagonal signature-(1,2) coordinates orthogonal null vectors are proportional by equality in the Euclidean Cauchy-Schwarz inequality. This includes v_0=0. Taking a point q on the generator different from p, F_p(q)=0 says that the distance of line pq from the origin is one. Thus every such line is tangent to the unit sphere.

No tangent line can contain three distinct inverted P-points (excluding the anchor). Indeed write a tangent line as w+t e with |w|=|e|=1 and w dot e=0. Inverting gives (w+t e)/(1+t^2), on the circle in span(w,e) of center w/2 and radius 1/2, through the origin. Three distinct inverted points together with a would contradict no-four.

For distinct exterior p,p', put a'=a_{p'}. Subtracting F_p/a_p^2 and F_{p'}/a'^2 factors their common zero condition into two affine linear comparison equations:

    (p/a_p - p'/a') dot q = 1/a_p - 1/a',
    (p/a_p + p'/a') dot q = 1/a_p + 1/a'.

Neither equation can be identically true on all space: for the minus sign equality of both spatial and time coordinates gives p=p', and the plus sign has strictly positive right side. A zero normal with nonzero constant gives an empty equation.

## 2. At most three exceptional b per anchor

Assume first that Z, the inversions of X minus the possible point a, contains at least three distinct points; otherwise each b contributes at most two and the asserted estimate is immediate.

Call b exceptional if H_b vanishes identically on the translated irreducible complex curve C. Every nonexceptional b has at most 4d possible z by the projective curve-hypersurface Bezout bound (H_b has degree at most four). Exceptional b satisfies F_p(q)=0 for every q in Z.

If Z is collinear and |p|>1, restriction of F_p to its line vanishes at three distinct points, hence vanishes identically. The generator result in Section 1 contradicts no-four. Thus there are no exterior exceptional b in this case.

If Z is noncollinear, suppose there are two exterior exceptions p,p'. In the function field of the irreducible curve, inversion q=z/(z dot z) is defined since some real z in X differs from a and has nonzero squared norm. Both cone equations vanish as rational functions. Their normalized difference factors into the two comparison linear expressions in q. A field has no zero divisors, so one comparison expression vanishes identically. In particular all Z lies in one actual affine comparison plane H. Since Z contains three noncollinear points, H is unique. For any further exterior exception p'', comparing with the fixed p likewise forces one comparison plane to equal H.

Write H={q:n_0 dot q=h_0}, with n_0 nonzero. Put N=(n_0,h_0), w(p)=(p,1)/a_p and equip real four-space with pairing <(u,t),(v,s)>=u dot v-ts. Then <w(p),w(p)>=1 and the last coordinate of w(p) is positive. Equality of a comparison plane with H says

    w(p) +/- w(p')=lambda N, lambda !=0.

Taking the squared Lorentz norm of lambda N-w(p), which must equal one, yields

    lambda <N,N>=2<w(p),N>.

If <N,N> is nonzero, lambda is uniquely determined by the fixed p and H. At most one other w(p') is possible: the sign is determined by the requirement that its last coordinate be positive (if that coordinate is zero neither sign is admissible). The lift is injective, recovering p by dividing the spatial coordinates by the last coordinate. Therefore there are at most two exterior exceptions in total.

If <N,N>=0, the displayed equation forces p in H. This plane is tangent to the unit sphere at its unique contact point w. Every tangent line in H passes through w. Hence for exterior p in H, the real section C_p intersect H consists of the line pw (including p), since F_p(q)=0 for q!=p is exactly tangency of pq. All Z would be collinear, a contradiction. This also covers arbitrary tangent-plane degeneracies. We have proved at most two exterior exceptional b.

At the boundary |p|=1, F_p(q)=(p dot q-1)^2. An exceptional b requires Z to be contained in the tangent plane p dot q=1. For noncollinear Z at most one such tangent plane is possible, and its contact point p is unique. For collinear Z, at most two such p are possible: if the line is q=q_0+t u with u unit, then p dot u=0, p dot q_0=1 and |p|=1; a line intersects the unit circle in u-perpendicular space in at most two points, with the inconsistent zero-projection case giving none. Together with the preceding exterior bounds this proves at most three exceptional b per anchor, even including right triangles.

Each exceptional b contributes at most m choices of z; each other b contributes at most min(4d,m). Summing over <=n-1 candidates b and all n anchors gives the T_X estimate. When Z has <=2 points, the same inequality holds directly (if a is in X, |Z|<=2; if not, m<=2). No extra exceptional allowance is necessary.

## 3. Unit pairs and cover consequence

For each a in P consider its unit sphere |z-a|^2=1. Unless this quadratic polynomial vanishes identically on C, there are at most 2d points of C on it. If X has fewer than three points, every a contributes at most m<=2d and no exceptional bound is needed. Otherwise, at most two unit sphere centers can contain all X: three distinct collinear points cannot lie on a sphere, and three noncollinear points impose two independent bisector planes on the center, leaving an affine line that intersects the first unit sphere in at most two points. Thus at most two exceptional a contribute m instead, establishing U_X.

Choose a disjoint assignment X_i of the points to covering curves C_i of degrees d_i, sum D. Every circumdiameter-one unordered triple contributes exactly six ordered triples to the sum of T_{X_i}, and no-four makes each such triple equivalent to its unique 3-rich unit-diameter circle. Sum the first estimate, using sum m_i=n, to get 6G<=4D n(n-1)+3n^2. Every unordered unit pair contributes exactly twice to the sum of U_{X_i}; their number is at most (2Dn+2n)/2. Any counted triple F that is not acute has a unit side, because its minimum enclosing diameter equals its longest side (also for collinear triples); an acute counted triangle has circumdiameter one. Overcount the nonacute triples by assigning one unit pair and any of the n-2 other points. This proves the claimed F inequality.

For a *single* curve subset X, the mixed nonacute conclusion only applies when a unit-side endpoint lies in X. The other endpoint may be arbitrary, so U_X(n-2) bounds that contribution. If the third point alone lies in X, many unit pairs outside X can contribute, and the O(d n^2) mixed G result does not imply the same mixed F bound. This distinction is essential.

## 4. Relation to the active frontier

The earlier sphere result has F=O(n^(7/3)), G=O(n^2) for one sphere. The Critic's arbitrary bounded-degree surface result has the 7/3 scale for F and G when all supports are two-dimensional, and only a 12/5+epsilon mixed G estimate for a single surface. The theorem here gives the stronger quadratic exponent for one-dimensional supports and a linear total-degree dependence, without surface parameterization or an incidence theorem beyond Bezout. It applies to lines, circles, conics, twisted cubics, and arbitrary bounded-degree irreducible space curves, not just the previously considered spherical supports.

For issue #4967, it rules out a broad family of nonspherical construction attempts for **both** objectives. The main open route remains genuinely two- or three-dimensional high-complexity configurations (or many curve components). The separate unrestricted-upper lane may use the mixed estimate to delete a controlled collection of low-total-degree curves at O(D n^2) cost for G, while not silently discarding obtuse triples with only their third point on those curves.

The ingredients Bezout, inversion and Lorentz comparison are established tools; novelty is claimed only at author level for this exact degree-uniform mixed curve theorem and its covering obstruction, not for the ingredients or the original problem. The [Lean algebraic kernel](../sims/CurveSupport127.lean) checks eight named general ring/field identities and deductions using Lean 4.36.0-rc2 (import Std, commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a): all print only propext, Classical.choice, Quot.sound. It is not a formalization of Bezout, real geometry, or the final counting theorem. No new original solution count. Independent mathematical review and scoped literature priority remain pending.
