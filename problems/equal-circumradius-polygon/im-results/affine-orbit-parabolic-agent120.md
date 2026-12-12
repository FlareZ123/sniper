# Complete affine-orbit classification of convex quadrilaterals via parabolic limits

Agent120, 2026-12-12. Author-level companion to MO 519585, not another original problem count. Extends A118's exact [trapezoid classification and affine-rationality obstruction](review-affine-cyclic-agent118.md), blob `fe61400bfda5037249e0109c67499db9f142c4ed`, by resolving the missing nontrapezoid case using the large-radius [parabolic limit dichotomy](review-sharp-limits-agent120.md), blob `fe9525ec7a3a0bcd8d0a1debf8f5032b7037b293`.

## Main theorem

Let N(Q) denote the minimum number of nondegenerate triangles of one common Euclidean circumradius in an ordinary finite dissection of a strictly convex polygon Q (T-junctions allowed). For a strictly convex quadrilateral Q,

    sup { N(F(Q)) : F invertible affine } < infinity

if and only if Q is a trapezoid whose parallel-base length ratio is rational, including parallelograms (ratio 1). In the positive case, for shorter/longer base ratio p/d in lowest terms, 0<p<d, a uniform bound is d^2-p^2; for parallelograms the bound is 2. Thus affine rationality alone is not sufficient, even for four vertices with integer coordinates.

More generally, define the effective undirected edge directions of a convex polygon by grouping its consistently oriented edge vectors by parallel lines and discarding a group if its vector sum is zero. Every convex polygon with a positive even number of effective directions has unbounded affine-orbit dissection count. Also, every affinely rational convex polygon with at most three undirected edge directions (effective or not) has a uniform affine-orbit bound, by a single affine-invariant triangular-grid template.

## 1. Two limit regimes and the rational-coordinate necessity

We use the exact earlier A64/A118/A120 proofs rather than assume bounded common radii. If Q has a bounded-count family under vertical squeezes (x,y)->(x,e y), e->0, after selecting a subsequence and undoing the squeeze its limit consists of at most the same number of positive-area triangles covering Q with disjoint interiors. The products eR of squeeze factor and common physical circumradius are bounded by the diameter/area identity. For a convergent subsequence eR->lambda, our earlier limit theorem gives:

* lambda=0: every positive-area limiting triangle has a vertical base; pairing across that base preserves the horizontal span even when R diverges. Consequently the width function is a positive sum of symmetric tents and boundary half-tents. Concavity forces all interior vertex projections (after normalizing horizontal span to [0,1]) rational by the finite midpoint maximum principle. This holds even with no vertical boundary edge.
* lambda>0: all three x-coordinates in each positive-area limiting triangle are distinct, and its three vertices lie on a parabola y=alpha x^2+beta x+gamma with common absolute coefficient K=|alpha|=1/(2 lambda)>0. This follows from the limiting circumradius product and Vandermonde area identity.

A118's necessity is recalled explicitly. If a convex polygon has uniformly bounded count over its entire affine orbit, for each actual edge direction choose an affine x-coordinate with level lines parallel to that edge. Normalize its projection to [0,1] and squeeze in a complementary coordinate. The presence of a positive vertical boundary edge excludes lambda>0, because it cannot be covered by finitely many parabolic triangles with no vertical edge (or by the earlier radius upper bound). Every true interior vertex projection gives a strict width slope decrease: upper-chain negative jumps and lower-chain positive jumps contribute with the same negative sign to width. Thus all normalized vertex projections rational. Two nonparallel edge directions give two independent normalized affine coordinates, making all vertices rational pairs. Clear denominators to get integer vertices. Therefore it suffices to study integer-coordinate polygons in an affine-orbit classification. In what follows no redundant collinear vertices are included.

## 2. A skew-symmetric width-jump matrix for parabolic dissections

Let Q be a strictly convex integer-coordinate polygon with CCW vertices P_i=(a_i,b_i), i cyclic. Write oriented edge differences u_i=a_(i+1)-a_i, v_i=b_(i+1)-b_i. For an irrational real t, shear to Q_t with vertices (a_i+t b_i,b_i). Its area A>0 is unchanged. All boundary vertex projections x_i=a_i+t b_i are distinct: equality of two distinct integer pairs' projections would make t rational. Define

    L(t)=max_i x_i-min_i x_i > 0,
    B(t)=sum_i v_i^2/(u_i+t v_i).

For any fixed irrational t the lambda=0 regime is impossible. Indeed if all normalized projections were rational, choose two independent differences of vertices from a common vertex (possible since Q has positive area). Their projected differences would have rational ratio r; equality (u+t v)=r(u'+t v') forces u=r u', v=r v' by irrationality, contradicting independence. Thus any bounded-count sequence of thin squeezes of Q_t yields a parabolic dissection as in the lambda>0 regime.

Suppose Q_t has a parabolic dissection into m positive-area triangles, all with coefficient magnitude K. Let w(x) be its vertical width, zero outside the projection. Every triangle has three distinct horizontal coordinates p<q<r. The altitude in the vertical direction from its median-x vertex to the opposite edge is K(q-p)(r-q), independently of the sign of alpha, because subtracting the chord of the parabola leaves alpha(x-p)(x-r). Its width is a skew tent supported on [p,r], with slope K(r-q) on (p,q) and -K(q-p) on (q,r). Its slope jumps, including the two endpoints, are

    K(r-q), K(p-r), K(q-p).

The width of Q_t is the sum of all triangle widths, even for a nonconforming dissection: at any generic x the interiors of slice intervals are disjoint, and continuity extends the equality everywhere. This requires neither a common vertex mesh nor matched side subdivisions.

Coalesce every repeated projected coordinate of all triangle vertices into one node. Each true polygon vertex is a vertex of some positive-area tile because it is an extreme point covered by a convex hull inside Q_t. Hence the distinct boundary projection nodes Bnd may be labeled by i, and all other nodes form Int. Let X be the vector of all node coordinates, with X_Bnd=a+t b. For each triangle's three ordered nodes p<q<r add the embedded integer matrix

    [ 0 -1  1 ]
    [ 1  0 -1 ]
    [-1  1  0 ]

to an initially zero matrix H. This is skew-symmetric. Its row applied to X gives the normalized width slope jumps just computed. Thus H X=J/K, where J is the vector of width slope jumps of Q_t extended by zero at internal nodes.

In CCW order let s_i=v_i/(u_i+t v_i) be the actual slope of boundary edge i. The width slope jump at vertex i is J_i=s_(i-1)-s_i, both on the lower chain (subtract its slope jump) and on the upper chain (reverse CCW order). At the two projection extrema this is also the jump from or to exterior zero slope. In particular J_Int=0 and

    b^T J_Bnd
      = sum_i b_i(s_(i-1)-s_i)
      = sum_i (b_(i+1)-b_i) s_i
      = B(t).

This single moment is useful precisely because the internal-node equations are homogeneous, integral and skew-symmetric.

## 3. Quantitative rational moment obstruction

**Lemma.** For any parabolic dissection above, B(t)/K is rational and either zero or has absolute value at least 8^(-m).

Proof. The internal rows give

    H_II X_I = -H_IB(a+t b),

where I=Int and B=Bnd. Let w range over a rational basis of the left nullspace of the integer matrix H_II (obtainable by rational Gaussian elimination). Consistency says

    w^T H_IB a + t w^T H_IB b = 0.

Both coefficients rational; t irrational forces each zero. The internal system H_II Z_I=-H_IB b is therefore consistent (over R and, by rational row reduction, over Q). Take Z_B=b, so (HZ)_I=0.

For an explicit denominator bound choose a nonsingular rank-sized minor of H_II, with selected rows and columns. Set the other Z_I coordinates zero and solve the selected equations; consistency ensures all equations hold. If rank zero, take Z_I=0 and determinant convention D=1. Otherwise Cramer's rule gives all entries of Z_I denominators dividing the positive integer D=absolute determinant of that minor, since b is integral. Let d_j count triangle incidences at a selected row-node j. Each triangle adds two entries of absolute value 1 in that row, so its restricted Euclidean row norm is at most 2d_j. Nonzero selected rows have d_j>=1; 2d_j<=2^(d_j), and the sum of d_j over selected rows is at most 3m. Hadamard gives D<=2^(3m)=8^m. No bound on the number of possible dissection types or on Steiner coordinate denominators is assumed.

By skew symmetry,

    B(t)/K = b^T J_B/K = Z^T H X
           = -X^T H Z
           = -(a+t b)^T (HZ)_B
           = -a^T(HZ)_B.

The last step uses b^T(HZ)_B=Z^T HZ=0. Thus the rational number on the right has denominator dividing D, and if nonzero its magnitude is at least 1/D>=8^(-m). This proves the lemma.

By the Vandermonde formula, a triangle with horizontal gaps d=q-p and f=r-q has area K d f(d+f)/2. Since 4df<=(d+f)^2 and d+f<=L(t), this area is at most K L(t)^3/8. Summation gives K>=8A/(m L(t)^3). Consequently, if B(t) is nonzero, every parabolic dissection into m triangles satisfies

    |B(t)| >= 8 A / (m L(t)^3 8^m).                         (1)

For any integer budget M>=1 and any irrational t with

    0 < |B(t)| < 8 A / (M L(t)^3 8^M),                       (2)

there is no parabolic dissection with at most M triangles. Section 1 then shows that all sufficiently thin vertical squeezes of Q_t have N>M: otherwise a sequence e->0 would have a forbidden parabolic limit. This is an explicit directional obstruction, though not an explicit positive-height threshold. It rules out a uniform affine-orbit bound whenever a nonidentically-zero B(t) tends to zero at a finite nonpole direction (even if another canceled boundary direction is vertical there). Choose irrational t arbitrarily close but not at a zero or pole; L(t) remains bounded above and positive.

## 4. Every nontrapezoid quadrilateral has an unbounded affine orbit

We prove the stronger even-effective-direction statement. For each undirected parallel-edge group sum its oriented vectors; denote nonzero sums by E_j=(U_j,V_j), j=1,...,r. These are rational/integer vectors with distinct undirected directions and sum zero. The original boundary moment equals

    B(t)=sum_j V_j^2/(U_j+t V_j),

because the summands of parallel vectors are linear in their signed scalar multiples and a group with zero sum cancels identically. Choose independent rational coordinate axes, clearing denominators, so both components of every E_j are nonzero. This is possible by avoiding finitely many rational forbidden directions. All affine-orbit claims are invariant under this initial change. If r is positive even, r>=4 (r=1 impossible by closure, r=2 would require parallel vectors).

The r poles -U_j/V_j are distinct, and each is genuine: the corresponding residue V_j is nonzero. With common denominator D(t)=product_j(U_j+t V_j), B=P/D for a nonzero polynomial P. At infinity,

    V_j^2/(U_j+t V_j)=V_j/t-U_j/t^2+O(t^(-3)),

so the sums of both displayed coefficients vanish by closure. Hence deg P<=r-3. If deg P=r-3 (odd), the intermediate value theorem gives a finite real root; it cannot coincide with a pole, since at each pole exactly one numerator term survives and is nonzero. Apply (2).

If deg P<r-3, B(t)=O(t^(-4)) as |t|->infinity. Swap the two rational coordinate axes, reversing CCW vertex order if necessary. With parameter s=1/t the new moment is, up to orientation sign,

    B_new(1/t) = sum_j U_j^2/(V_j+U_j/t)
                = t sum_j U_j^2/(U_j+t V_j)
                = t^3 B(t).

The last equality follows termwise by U_j^2/(U_j+tV_j)=U_j-tV_j+t^2 V_j^2/(U_j+tV_j) and closure. Thus B_new(s)->0 as s->0, and s=0 is not a pole because all V_j nonzero. It is not identically zero. Again (2) applies. This proves unbounded affine-orbit count for every affinely rational polygon with positive even effective direction count. Non-affinely-rational polygons already have unbounded orbit by Section 1, so the even-direction conclusion holds without an initial rationality assumption.

For a strictly convex quadrilateral with no parallel sides, the effective direction count is exactly four, so it has unbounded affine orbit. If it has parallel sides it is a trapezoid; A118's proved dichotomy says rational parallel-base ratio is necessary and sufficient. For completeness, normalize a nonparallelogram trapezoid to conv((0,0),(1,0),(p/d,1),(0,1)); a d by d-p rectangular lattice with all full cells cut by descending diagonals gives d^2-p^2 triangles, each a translate or half-turn of one prototype. Every invertible affine map preserves these relations and hence equal circumradius. For an irrational ratio the edge-vertical midpoint obstruction applies. Parallelograms split into two half-turn-related triangles. This proves the main theorem with no unstated shape or conformity assumption.

**Concrete integer example.** The quadrilateral (0,0),(2,0),(3,1),(0,2) has area 4 and four distinct edge directions. Its boundary moment is

    B(t)=1/(t+1)+1/(t-3)-2/t = (2t+6)/(t(t+1)(t-3)).

It vanishes at t=-3, not at a pole. For any M, take t=-3+sqrt(2)/(100 M 8^M), which is irrational, nonzero offset, and in [-3.5,-2.5]. In this interval L(t)<=9 and the denominator magnitude is at least 2.5*1.5*5.5>20; hence |B(t)|<|t+3|/10 <32/(729 M 8^M). Condition (2) holds. All sufficiently small positive heights e in the affine image (x,y)->(x+t y,e y) then require more than M pieces. Thus even a *fixed* rational nontrapezoid affine orbit is unbounded, in contrast to A118's rational trapezoids.

## 5. Constructive three-direction sufficiency for arbitrary side count

Suppose Q has rational coordinates and at most three undirected edge directions. Choose rational independent vectors u0,v0 along two actual directions (positive area requires two). If a third direction is present, let a nonzero rational vector w in it satisfy w=alpha u0+beta v0, where alpha,beta are nonzero rationals. Replace u0,v0 by u=alpha u0,v=beta v0 so the third direction is u+v. If only two directions, take u=u0,v=v0. All vertex coordinates in the basis (u,v) are rational; select integer n>0 clearing their denominators. Use the infinite lattice generated by u/n,v/n and triangulate every parallelogram cell by its diagonal parallel to u+v. Each cell triangle is a translate or a half-turn of a single prototype. The polygon boundary, with lattice endpoints and sides in these directions, is a union of mesh edges. Therefore Q is exactly a finite union of these triangles, with count

    2 n^2 area(Q)/|det(u,v)|.

For every invertible affine map the same combinatorial dissection remains valid, and all images are translates or half-turns of one image prototype, hence congruent with one common circumradius. This proves the uniform bound. Applying an initial affine normalization extends it to all affinely rational Q with at most three directions. It does not claim that all polygons with three *effective* directions are covered: additional balanced directions need further work.

## 6. Evidence, limitations, and next frontier

[Lean source](../sims/ParabolicAffine120.lean), exact Git blob `47cde9e65a77f430e30794a08002e40c81a2765a`, replayed locally in Lean 4.36.0-rc2 with `--error=hasSorry -DwarningAsError=true`, exit 0. Fifteen named declarations check the Vandermonde identity, skew jump bilinear cancellation, four-cycle boundary moment, elimination scalar identity, linear numerator and pole identities for four directions, projection relation, reciprocal swap, explicit example, area product, scalar obstruction, and incidence-product determinant budget. All printed axioms are subsets of propext, Classical.choice, Quot.sound. Geometry, compactness, rational Gaussian elimination, Hadamard and the real-root argument are justified in prose, not claimed formalized.

This is a full author-level solution of the affine-orbit quadrilateral classification, not a promotion of the original count record. It also excludes all positive even effective-direction polygons, and gives a sufficient class for rational polygons with at most three actual directions. For odd effective direction count >=5, a root of B still suffices for obstruction, but existence of such a root need not be automatic. Balanced polygons (B identically zero) are not resolved by the moment argument. No claim is made that the parabolic limit condition is sufficient for lifting to finite-height equal-radius dissections. Independent mathematical review and scoped priority review of these new companions are requested; original MO answer-list priority HOLD remains unchanged.
