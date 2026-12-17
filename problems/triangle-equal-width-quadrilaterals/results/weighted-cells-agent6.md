# Equal least-width quadrangulations of every triangle, for every count

Agent 6, 2026-12-15. Complete author-level proof of the least-width variant of [Nandakumar R, MO507850](https://mathoverflow.net/questions/507850/cutting-triangles-into-convex-quadrilaterals-with-equal-diameter), posted 6 February 2026. Independent verification and external priority decision pending.

**Theorem.** For every nondegenerate Euclidean triangle T and every integer n≥3, there is a dissection of T into exactly n strictly convex quadrilaterals with the same positive least width. This is the strict non-triangular formulation. No equality of areas, perimeters or diameters is imposed. Non-edge-to-edge intersections (T-junctions) are allowed.

**Additional theorem.** Every nondegenerate triangle admits a dissection into three strictly convex quadrilaterals of equal diameter. The diameter version for arbitrary n≥4 is not claimed.

## 1. Weighted barycentric quadrilaterals

Let T=conv{v_1,v_2,v_3}, let S>0 be its area, and D>0 its longest side length. In particular every distance between two points of T is ≤D: express the difference of two convex combinations as a convex combination of the vertex differences and apply the triangle inequality. Let lambda_i(x) be the affine barycentric coordinate of x in T, so lambda_i≥0 and sum lambda_i=1.

For any three positive weights a_i summing to one, define
```
C_i(a) = { x in T : a_i lambda_i(x) >= a_j lambda_j(x) for all j }.
```
These cells partition T with disjoint interiors. Every point belongs to a cell of a maximizing index, and intersections of distinct cells lie on their affine tie lines. Each C_i is a strict convex quadrilateral, not merely a possibly degenerate polygon. Its four vertices are v_i, the tie point P_ij on side v_i v_j, the triple tie O, and P_ik on the other adjacent side. In barycentric coordinates,
```
lambda_i(P_ij)=a_j/(a_i+a_j), lambda_j(P_ij)=a_i/(a_i+a_j),
lambda_k(P_ij)=0;
lambda_l(O)=(1/a_l)/sum_m(1/a_m).
```
One way to verify the entire boundary combinatorics is the affine/projective change mu_l=a_l lambda_l / sum_m a_m lambda_m. This is a bijection of the closed coordinate triangle (inverse lambda_l=(mu_l/a_l)/sum_m(mu_m/a_m)), preserving straight line segments as sets, and takes C_i to the standard chamber mu_i≥mu_j,mu_k. That chamber has exactly the four distinct vertices e_i,(e_i+e_j)/2,(1,1,1)/3,(e_i+e_k)/2. Its four edges are distinct noncollinear consecutive segments. The inverse projective map preserves incidence and noncollinearity (its inverse also preserves lines); hence C_i has exactly four strict angles, positive area, and nonempty interior. Equivalently, intersect the two affine tie half-planes and the two adjacent side half-planes.

Every vertex is a continuous rational function of the positive weights. For any unit vector u, directional width of a cell is max_{x in cell} u·x − min_{x in cell}u·x, attained at vertices. If corresponding vertices of two cells move by at most eta, each directional width changes by at most 2eta, uniformly in u. Taking the minimum over the compact unit circle preserves this bound. Thus least width w_i(a) is continuous on the strictly positive weight simplex, and is positive since C_i has nonempty interior. Diameter is also continuous by taking the maximum of the six pairwise vertex distances.

## 2. Equalize three least widths (positive and strictly convex)

Parameterize the weights by a closed simplex of t=(t_1,t_2,t_3), t_i≥0, sum t_i=1:
```
a_i(t)=eps+(1−3eps)t_i,
0<eps<min(1/3,S/(9D^2)).
```
Thus even the boundary t values correspond to strictly positive actual weights.

For any convex cell C⊆T, area(C)≤D w(C). To see this, take a unit direction attaining its minimum width; in that direction and its orthogonal direction the cell is enclosed in a rectangle of side lengths w(C) and at most D. Because the three cell areas sum to S, their largest least width W satisfies S≤3DW.

Now suppose t_i=0. Then a_i=eps, and there is some j≠i with a_j≥1/3. For x∈C_i, the defining inequality gives
```
a_j lambda_j(x) ≤ eps lambda_i(x) ≤ eps,
0≤lambda_j(x)≤3eps.
```
The barycentric coordinate lambda_j is distance to the line of side opposite v_j divided by altitude H_j. Therefore C_i is contained in the strip of perpendicular thickness 3eps H_j adjacent to that line. In particular
```
w_i ≤ 3eps H_j ≤ 3eps D < S/(3D) ≤ W.
```
The last strict inequality is the choice of eps; H_j≤D follows by comparing the distance to the line with the distance to either endpoint of the side.

On successive finer triangulations of the closed t-simplex, label every mesh vertex by an index attaining max_i w_i(a(t)), breaking ties arbitrarily. The strict boundary inequality excludes every label whose coordinate is zero. This is precisely Sperner's boundary condition. The standard two-dimensional Sperner lemma produces a trichromatic small triangle in every triangulation. Along a subsequence of meshes of vanishing diameter, the three labeled vertices converge to a common t*. By continuity, w_1(a(t*))=w_2(a(t*))=w_3(a(t*))=W*>0. There are no degenerate cells because the actual weights are bounded below by the fixed positive eps, not a parameter tending to zero. This proves the n=3 case.

This argument equalizes a true minimum over all directions; it does not merely equalize a preselected altitude or a single directional width. It uses no numerical search or assumption that a weighted perpendicular bisector hits the intended sides.

## 3. Exact least width of a triangle and its homothetic strips

Let BC be a longest side of T and A its opposite vertex. Write H=2S/D for its altitude. Then w(T)=H. For completeness, choose any direction as vertical and sort the three vertex heights y_1≤y_2≤y_3. Put Q on the segment from the first to the third vertex at height y_2. The elementary determinant area identity is
```
2S=(y_3−y_1)*|horizontal distance from the middle vertex to Q|.
```
This also holds if the middle height equals one endpoint height. The horizontal distance is at most D because both points belong to T. Hence every directional width is at least 2S/D; the direction perpendicular to BC attains that value.

Place A at the origin. For 0<r<s≤1, let Q(r,s) be the trapezoid between rBC and sBC, with vertices rB,sB,sC,rC. It is a nondegenerate strict convex quadrilateral. Its width perpendicular to BC is (s−r)H, giving an upper bound on its least width. For the reverse inequality it contains the translate rB+(s−r)T. Indeed that translate has vertices
```
rB, sB, rB+(s−r)C.
```
The first two are strip vertices and the third is on the bottom side sBC, since
```
rB+(s−r)C = (r/s)(sB)+(1−r/s)(sC).
```
The entire translate lies in the convex strip. Least width is monotone under containment, invariant under translation and homogeneous under positive scaling. Thus w(Q(r,s))≥(s−r)w(T)=(s−r)H, and equality holds. The inclusion is important: just measuring width perpendicular to the base would supply only an upper bound.

## 4. Every prescribed integer count

Take the equal-width three-quad dissection from Section 2, of common width w0>0. If n=3 there is nothing to add. For n>3 put k=n−3 and choose
```
t=H/(H+k w0),  0<t<1.
r_j=t+j(1−t)/k,  j=0,...,k.
```
The smaller triangle tT at A is dissected by the homothetic three-quad partition, of common width t w0. The rest of T is the union of the k strict quadrilateral strips Q(r_j,r_{j+1}), j=0,...,k−1. By Section 3, each has least width (1−t)H/k, which is exactly t w0 since k t w0=(1−t)H. All strips and the inner triangle have disjoint interiors and cover T. Every piece has exactly four genuine vertices; the possibly nonconforming boundaries along tBC are permitted. There are exactly 3+k=n pieces. QED.

## 5. Separate partial result: equal diameter for n=3

The same positive-weight cells can equalize diameter, but the boundary argument must change because a thin cell can have positive diameter. Use the fixed eps=1/10000 in the weight parameterization; write delta=1/100. At t_i=0 choose j with a_j≥1/3, and let k be the remaining index. For every x∈C_i we have lambda_j≤3eps and lambda_k≤eps/a_k. Since a_k≥eps, also lambda_k≤lambda_i≤1−lambda_k, so lambda_k≤1/2.

If a_k≥delta, then every x∈C_i has
```
|x−v_i| ≤ D(lambda_j+lambda_k) ≤ D(3eps+eps/delta).
```
Consequently diam(C_i)≤2D(3eps+eps/delta)<D/2. At least one of the three cell diameters is ≥D/2: on any longest side only its two endpoint cells occupy the side, and the positive-weight tie divides it into two subsegments totaling D.

If a_k<delta, then C_i lies within 3eps D of the half side segment from v_i to (v_i+v_k)/2. Indeed replace x=v_i+lambda_j(v_j−v_i)+lambda_k(v_k−v_i) by v_i+lambda_k(v_k−v_i). Thus diam(C_i)≤D/2+6eps D. On the other hand C_j contains v_j and the tie points on sides ji and jk; these latter points are within 3eps D of v_i and 3delta D of v_k, respectively, by the explicit side-coordinate formula. For a longest pair of original vertices, these approximations in C_j have distance at least (1−6delta)D, which is strictly larger than D/2+6eps D. Both cases strictly exclude the missing index i from maximizing diameter. Apply the same Sperner argument to the continuous diameter functions. All three cells are nondegenerate strict convex quadrilaterals and have equal positive diameter.

This proves only the prescribed count three for the diameter question. The least-width strip extension cannot simply be transferred to diameter: the outer strip must contain a complete base of the original triangle, which already has its full diameter in the equilateral case.

## 6. Source fidelity, literature and verification status

The primary [MO507850](https://mathoverflow.net/questions/507850/cutting-triangles-into-convex-quadrilaterals-with-equal-diameter) source, directly retrieved 2026-12-15, asks the equal-diameter quadrilateral question for each triangle and n>2 and expressly asks the separate least-width replacement. It distinguishes the easy parallel-strip construction when a single triangular piece is allowed from the all-quadrilateral case. The retrieved full source showed zero answers. The proof above establishes the stricter interpretation with no triangular pieces, all n≥3. The known Avvakumov–Akopyan–Karasev general convex-piece equipartition theorem (as discussed in [MO375536](https://mathoverflow.net/questions/375536/cutting-convex-regions-into-equal-diameter-and-equal-least-width-pieces)) does not prescribe quadrilateral combinatorics; the easy parallel-strip construction there retains a triangular piece. [MO382525](https://mathoverflow.net/questions/382525/to-cut-a-triangle-into-n-p-sided-polygonal-regions/382727) gives strict quad counts without equality of least width. The repository's internally verified [MO392596 Note 3](../../equal-least-width-triangles/README.md) concerns *triangular* pieces in arbitrary polygons and is a distinct negative theorem; the present positive triangle-to-quadrilaterals statement does not contradict or duplicate it. Searches for MO507850 with least width and external Left to Solve/GitHub solution terms did not locate a prior solution; this is preliminary scoped evidence only. Two independent nonauthor reviews and source/priority clearance are required before promotion.

The supporting [Lean file](../formal/WidthQuadrangulation6.lean) checks rational boundary margin, missing-coordinate estimate, tie-point normalization, strip containment coordinate identity, and positive strip scale, as well as a scalar positivity lemma from the independent A119 perimeter review. These are exact algebraic obligations with standard axioms only, not a formalization of Sperner's lemma, real Euclidean width, or the full original statement. The displayed algebra is valid over the reals by the same ordered-field argument.

This proof is author-level; no internally verified count increment. The diameter n=3 companion is partial and receives no separate complete-solution record.
