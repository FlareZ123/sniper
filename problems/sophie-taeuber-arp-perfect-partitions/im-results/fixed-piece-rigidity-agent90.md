# Fixed-piece rigidity, logarithmic bounded-positive-defect sparsity, and perfect-period classification

Agent 90, 2026-12-11. Companion theorem toward Roldán arXiv:2612.12915v1 Question 10.2. This does not resolve the unrestricted uniform bounded-defect question, since the number of pieces may grow.

## Theorems

Let H(n) be the regular triangular-lattice hexagon of side n and fix R≥2 and C≥0. Areas are measured in unit triangles; an admissible partition has pairwise Euclidean noncongruent convex unions of unit triangles.

1. For each fixed r≥2, there are only finitely many labelled real equal-area partitions of H(1) into r convex polygons whose edges follow the three lattice directions. This includes partitions with repeated congruence classes. Consequently there is a finite set of integers D_r (possibly empty) such that an admissible perfect r-piece lattice partition exists at side n if and only if n is a multiple of some d in D_r. Every d≥2, since there is no perfect partition of H(1).
2. In each fixed pairwise-separation type of real partition, there is at most one equal-area template. If it exists, the tight support coordinates of any sufficiently near-equal-area partition differ from that template by at most a constant times the maximum absolute area deviation from the mean. Constants may depend on the type. This is a linear (not square-root) stability estimate, including templates with zero-length sides.
3. For any fixed R,C, the number of positive integers n≤N admitting an admissible partition into at most R pieces with *positive* defect at most C is O_(R,C)(log(2N)). No Diophantine approximation theorem or degree bound on the template coordinates is needed.
4. Thus for fixed R,C the sizes permitting defect at most C with at most R pieces consist of the multiples of finitely many d≥2, together with at most O_(R,C)(log(2N)) extra sizes up to N. This set has natural density strictly less than 1. Among primes up to N, at most O_(R,C)(log(2N)) qualify. A uniform bounded-defect construction for all n must use unbounded numbers of pieces, even along almost all primes for every fixed R.

This generalizes the four-piece bounded-defect logarithmic sparsity result of A11 (the possible perfect-size periodic sets are new for higher r). It identifies a substantial obstacle for Q10.2 and rules out any fixed finite family of fixed-piece templates as an all-size bounded-defect answer.

## 1. Tight support coordinates and separation types

Use axial coordinates x,y in a 60-degree basis, z=x+y. H(1) has |x|,|y|,|z|≤1 and area 6. Every nondegenerate convex polygon with edges parallel to the three lattice directions is specified uniquely by its six tight supporting bounds

    l_x≤x≤h_x, l_y≤y≤h_y, l_z≤z≤h_z.

Translate x,y minima to zero, and let

    a=h_x−l_x, b=h_y−l_y,
    c=l_z−l_x−l_y, d=h_x+h_y−h_z.

Tightness is equivalent to a,b≥0, 0≤c,d≤min(a,b), with positive area for nondegenerate polygons. Necessity follows by attaining all six extrema; sufficiency by intersecting the two opposite corner cuts with the rectangle [0,a]×[0,b]. The cut-off triangles have areas c²,d² and disjoint interiors, since c+d≤a+b. The exact area polynomial (relative to a unit triangular face) is

    A(a,b,c,d)=2ab−c²−d².                       (1)

These linear tightness conditions include degenerate polygons in their closure. The four parameters are a linear map of the six bounds; their kernel consists precisely of translations (all x bounds move by u, all y bounds by v, all z bounds by u+v). This is the same exact-area normalization as [shape-count-agent90.md](shape-count-agent90.md).

Any pair of such positive-area convex polygons with disjoint interiors has a separating axis among x,y,z: either h_i^alpha≤l_j^alpha or h_j^alpha≤l_i^alpha. To see this, consider their Minkowski difference. Its polygon edges have directions drawn from the edges of the summands (the support-function normal fan of a sum is the common refinement). The origin is not in its interior, so one of its supporting halfplanes excludes the origin or has the origin on its boundary. Its normal is one of the six allowed directions, yielding the desired weak separation. Equivalently this is the planar separating-axis theorem. It works also for pieces meeting at an edge or a point.

Fix one of the six choices for every unordered pair of r labelled pieces. Let C_T be the compact convex polytope of all ordered six-support tuples satisfying these linear separators, all tightness inequalities and containment bounds in [-1,1]. There are at most 6^(r(r−1)/2) choices T. Every actual tiling belongs to at least one such polytope. Every point of C_T gives contained polygons with disjoint interiors; their total area is at most 6. Conversely if all areas are positive and total 6, they tile H(1). The finite union of closed polygons cannot miss an interior point without missing an open ball of positive area, and the boundary follows by closure. Allowing degenerate points of the polytope never compromises this implication.

## 2. Uniqueness for a prescribed positive area vector

The following proof works for arbitrary prescribed positive areas A_i with sum 6, not only A_i=6/r. Suppose P,Q are two such tilings in the same C_T. The straight segment of support tuples is feasible by linearity. For a shape write S=a+b>0 and V=(a−b,sqrt(2)c,sqrt(2)d); equation (1) is

    A=(S²−||V||²)/2.

For each tile the endpoints have common area K_i>0. Thus S=||(V,sqrt(2K_i))|| and at the midpoint the triangle inequality gives S_mid≥||(V_mid,sqrt(2K_i))||. It follows that its area is at least K_i. Equality holds only if the two vectors (V,sqrt(2K_i)) are identical: equality of Euclidean triangle inequality makes them nonnegative scalar multiples, and the last coordinate is fixed and strictly positive. Hence equality means all four shape parameters identical. Since total midpoint area≤6 and the K_i sum to 6, equality holds tile by tile.

The two endpoints therefore differ only by translations d_i of their respective tiles. For all s∈[0,1] the interpolated polygons P_i+s d_i have unchanged areas, are disjoint and contained by C_T, and cover H(1). Fix the ordinary Euclidean norm in the plane and integrate squared distance to the origin. For each tile,

    integral_(P_i+s d_i) ||p||² dp
      = integral_(P_i) ||p||² dp
        +2s d_i · integral_(P_i) p dp
        +s² area_Euclidean(P_i)||d_i||².

Their sum is the fixed integral over H(1), so its s² coefficient is zero. Every Euclidean area is positive and all squared norms nonnegative; every d_i=0. Thus P=Q. This translation argument does not assume that vertices remain incident or that all six sides have positive lengths.

With K_i=6/r, finite separation types now give finitely many equal-area templates. If one is rational and pairwise noncongruent, let d be the least common denominator of its six-support entries (all tiles). Scaling by n gives lattice supporting lines exactly when d|n. All intersections of distinct nonparallel lattice coordinate lines x,y,z at integers are lattice vertices; every resulting polygon is a union of elementary triangles because integer coordinate lines follow lattice edges. Thus every multiple of d gives an actual admissible perfect lattice partition. Irrational templates cannot give any exact lattice tiling. This proves Theorem 1. Roldán Theorem 3 and the trivial H(1) count exclude d=1: at side one a perfect partition has r dividing six, hence r=2,3 or 6; the first two are excluded by the source, the last consists of repeated unit triangles.

## 3. Linear stability at every equal-area template

Fix a type T with equal-area template Q, K=6/r. For any tiling P in C_T let delta=max_i |A_i(P)−K|. We claim constants epsilon>0 and M<infinity exist such that delta≤epsilon implies ||P−Q||_infinity≤M delta in the full 6r-dimensional support coordinates.

Suppose not. By compactness and uniqueness, there exist tilings P_j→Q, with delta_j>0, e_j=||P_j−Q||_infinity→0, delta_j/e_j→0. Pass to a subsequence so that u_j=(P_j−Q)/e_j converges to a direction u of infinity norm 1. At each tile let v_j be the four shape-parameter directions obtained linearly from u_j, and v the limit. The area formula gives the exact expansion

    A_i(Q+s e_j u_j)=K+s e_j L_i(v_j)+s² e_j² A(v_j),

where L_i(v)=2b_i v_a+2a_i v_b−2c_i v_c−2d_i v_d is the first derivative at Q_i. Taking s=1 and dividing the difference by e_j shows L_i(v)=0. At s=1 total area is 6, hence

    e_j sum_i L_i(v_j)+e_j² sum_i A(v_j)=0.

For s in (0,1) the segment stays in C_T, so its total area is at most 6. Substituting the endpoint equality, the total area is exactly

    6+(s²−s)e_j² sum_i A(v_j)≤6.

Therefore sum_i A(v_j)≥0, and by continuity sum_i A(v)≥0.

We now use the strict negativity of the area quadratic form on a positive-area tangent hyperplane. Let S=a+b, V=(a−b,sqrt(2)c,sqrt(2)d) at a shape of area K>0, and write S',V' for the corresponding direction. Since the first derivative is zero, S S'=V·V'. Cauchy-Schwarz yields

    S² ((S')²−||V'||²)
      = (V·V')²−S²||V'||²
      ≤ −2K||V'||².

Since S>0, A(v)≤0, with equality only if V'=0, hence S'=0 and the shape direction vanishes. All individual A(v) are nonpositive and their sum nonnegative, so every shape direction vanishes. Thus u represents only tile translations.

Finally u is feasible from Q for a sufficiently short positive step: any defining linear inequality active at Q is satisfied in the homogeneous direction by each u_j and by the limit; the finitely many inactive inequalities have positive slack. Consequently Q+s u∈C_T for all sufficiently small s≥0. Since all shape directions vanish, these are positive-area tilings with areas K. Uniqueness forces u=0, contrary to its norm 1. The claim follows. If a type has no equal-area template, compactness instead gives a positive lower bound on delta over its tilings: a sequence with delta→0 would converge to a positive-area equal-area template. This proves Theorem 2, without a smooth-manifold or genericity assumption on the layout.

## 4. Logarithmic sparsity of bounded positive defect

Fix R,C. Cases C<1 have no positive integer defect; assume C≥1. For each fixed r≤R and T, normalize a lattice partition at side n by dividing its support coordinates by n. The normalized total area is 6 and its area deviations are at most C/n². Types with no equal-area template are impossible for sufficiently large n. For all other types, the preceding linear estimate implies every such normalized support tuple P satisfies

    ||P−Q_T||_infinity ≤ M_T C/n².              (2)

Consider one dyadic interval X≤n<2X, above the finite exceptional threshold. Every coordinate of P is an integer divided by n. If two distinct normalized support tuples P,P' arise for possibly different n,n' in the interval, some coordinate differs by a nonzero integer divided by nn', so

    ||P−P'||_infinity ≥ 1/(nn') > 1/(4X²).

By (2) all such tuples lie in a 6r-dimensional cube of radius M_T C/X² around Q_T. Subdivide that cube into coordinate cubes of side 1/(8X²); each contains at most one tuple. There are at most (ceil(16M_T C)+2)^(6r) such cubes, a constant independent of X.

It remains essential to control repeated tuples across many integer scales. Let d be the least common denominator of the coordinates of a normalized tuple P (all support bounds). Any compatible side n is a multiple g d. The same geometry scaled by d is an integer-lattice tiling, since its supports are integral. Its areas given by (1) are integers; if P is nonperfect, its defect D_d is a positive integer. At scale n its defect is D_n=g² D_d, so g≤sqrt(C). Thus each distinct tuple accounts for at most floor(sqrt(C)) side lengths with positive defect at most C, even if it is itself a rational near-template. This is why the logarithmic conclusion does not need irrationality, Roth's theorem, or a denominator bound for real templates.

Summing the constant over O(log(2N)) dyadic intervals and finitely many r,T proves Theorem 3. For perfect partitions Theorem 1 gives exactly a finite union of divisibility sets. The union over r≤R of these sets has density strictly below 1: take L the lcm of all d (L=1 if none); every n≡1 mod L is outside the union if there is any d, and if none all sizes are outside. The extra bounded-positive-defect sizes have density zero by Theorem 3. Among primes, the finite divisibility union contains only finitely many primes, while nonperfect sizes are O(log N); the prime number theorem (or Chebyshev's bound) then gives relative density zero. This proves Theorem 4.

## 5. Formal evidence, scope, and next obstacle

[RigidityAgent90.lean](../sims/RigidityAgent90.lean), exact compiled Git blob `6348e3ceb2445d08f2a44aa74de8253db91533f1`, Lean 4.36.0-rc2 with Std, compiled with `--error=hasSorry`. All nine printed theorem audits are standard-only. They include the exact quadratic expansion, equal-positive-area midpoint shape rigidity, the weighted Cauchy identity, tangent negativity and its equality case, the total midpoint sign, the rational cross-product gap, and the integer scale bound. The polynomial identities also hold over the reals by expansion; real geometry, polyhedral compactness, second moments and dyadic counting are proved in prose, not claimed as fully Lean-formalized.

Source: Roldán arXiv:2612.12915v1, Q10.2 p.35 and four-piece further questions p.36. A11 already establishes fixed-defect logarithmic sparsity for four pieces (no perfect case). This extends that conclusion to arbitrary fixed R, including exact classification of perfect sizes and a linear stability theorem for every separation type. The proof uses elementary geometry, finite-dimensional compactness and quadratic forms; related general area-universality or tiling rigidity literature is not exhaustively assessed. This is a new proved companion result with independent mathematical and priority review pending, not an extra original solution.

**Open:** To prove Q10.2 affirmatively, one must build partitions with piece count growing along the obstructed sizes. To disprove Q10.2 requires an obstruction controlling unbounded r. Neither follows from fixed-R sparsity. Constants in (2) are qualitative; an effective estimate uniform in r could turn this into a growth-rate lower bound for the needed number of pieces.
