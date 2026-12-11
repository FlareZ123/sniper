# Quantitative planar-map rigidity and logarithmic piece-count obstruction

Agent 115, 2026-12-11. Author-level companion theorem toward Roldán Q10.2. The unrestricted uniform bounded-defect question remains open.

## Theorem

Use the source's definition of admissible partition: at least two pairwise Euclidean noncongruent convex unions of triangular-lattice unit triangles in the regular side-n hexagon, with defect the difference of the largest and smallest unit-triangle areas. Write log for natural logarithms and

```
Lambda = 3 log 96 + 6 log 2 = 3 log 3 + 21 log 2 < 18.
```


For real X>=2, integer R>=2, and D>=0 with D<X^2 and D<=3X^2/R, the number of primes p in [X,2X) admitting such a partition with at most R pieces and defect at most D is

```
O((D+1)(R+1)^8 exp(Lambda R))
```

with absolute implied constant. Thus, for any fixed 0<=gamma<1 and alpha>0 with gamma+Lambda*alpha<1, relative-density-one primes p have **no** admissible partition with both defect <=p^gamma and r<=alpha log p. In particular any uniformly bounded-defect construction requires more than (log p)/20 pieces for almost all primes p.

There is also a nonprime conclusion: for every fixed C>=1 and 0<alpha<1/sqrt(24 log 2), the set of positive integers n admitting an admissible partition with **positive** defect <=C and r<=alpha sqrt(log n) has natural density zero. This statement must exclude perfect partitions, which can occur at multiples of a fixed perfect side length.

The main input is a uniform (not merely compactness-based) comparison theorem for two almost-equal-area real partitions of the normalized hexagon having the same directed planar map. If both have r pieces, and every area differs from 6/r by at most epsilon<=3/r, then every corresponding vertex coordinate differs by at most

```
L_r * epsilon,     L_r = 16000 r^3 64^r.
```

Only exponentially many such map types are needed.

## 1. Embedded skeleton and interpolation

Use axial coordinates in a 60-degree basis, with z=x+y. Normalize the hexagon to H={|x|,|y|,|z|<=1}, whose area in normalized triangular units is 6. Every tile is a positive-area convex polygon with edges in the three lattice directions.

Take the union of all tile boundaries, subdividing at every true tile corner and all six outer corners; retain no other subdivision vertices. This is a connected embedded plane graph: intersections of boundaries are common line segments or points, since transverse crossings of two open edges would overlap tile interiors. A finite family of closed tiles covering a connected set has connected intersection graph (otherwise two disjoint nonempty compact subunions separate it); their connected boundaries meet at all such intersections. Its bounded faces are exactly the tile interiors. Every vertex has degree at least two. An interior vertex of degree two either has collinear incident edges and is not a true corner, or has a complementary sector of angle >180 degrees, incompatible with convexity of the tile filling that sector. A boundary vertex other than an outer corner also cannot have degree two: the two boundary edges would be collinear, and the sole incident interior face would not have a true corner. Hence, if V,E are the vertex and edge counts, the degree sum and Euler equation give

```
3V-6 <= 2E,  V-E+r = 1,  V <= 2r+4,  E <= 3r+3.  (1)
```

The graph records the cyclic order of all edge incidences, its distinguished outer face, and the direction (one of six oriented unit lattice directions) of every directed edge. Call this its type, up to orientation-preserving combinatorial isomorphism preserving edge directions and the outer face. An outer boundary edge's directed orientation in the counterclockwise boundary of H determines its particular side, because the six sides have six distinct oriented directions.

Consider two realizations P,Q of the same type; choose a type isomorphism to identify vertices and faces. Interpolate corresponding vertex positions linearly. Each directed edge remains a positive multiple of its prescribed direction. For a face, each other vertex stays in the corresponding edge's inward half-plane, because with the direction fixed this is a linear inequality in the two vertex positions. Thus the cyclic face boundary is a convex positive-area polygon, with the same true corners and the same edge directions. More explicitly the true corners have nonparallel incident edges and positive edge lengths; their supporting half-planes, in the unchanged cyclic order, bound their convex hull. Every extremal vertex for x,y,z (or either endpoint of an extremal edge) is determined by the cyclic list of directions, so the six tight supporting bounds interpolate affinely. Subdivision vertices remain on their assigned edge segments, with positive subdivided lengths. Outer vertices remain on their assigned sides and the boundary chain traverses H once.

The intermediate polygons cover H with disjoint interiors. Indeed orient all bounded faces counterclockwise. Their subdivided edge chains cancel pairwise on internal edges and sum to the counterclockwise outer boundary chain. For every point off the finite union of segments, add winding numbers: each positive-area convex face has winding number either zero or one, and their sum is one inside H, zero outside. The off-edge coverage and nonoverlap extend to closed coverage and disjoint interiors by closure and openness. In particular the midpoint areas sum to 6. Equivalently this area identity follows directly by cancellation in the shoelace sums.

## 2. A quantitative shape comparison

Write the six tight bounds of a tile as

```
l_x <= x <= l_x+a,  l_y <= y <= l_y+b,
l_x+l_y+c <= z <= l_x+l_y+a+b-d.
```

Tightness gives a,b>0 and 0<=c,d<=min(a,b). Opposite corner triangles are cut from the bounding parallelogram, so its area is A=2ab-c^2-d^2. The parameters a,b,c,d are linear in the six bounds. Since the tile is contained in H, a,b<=2. Use Lorentz coordinates

```
s = a+b,  v = (a-b, sqrt(2)c, sqrt(2)d),
Q(s,v) = (s^2-||v||^2)/2 = A.
```

The time coordinate is positive and at most 4. Set K=6/r. Let the endpoint areas of the i-th tile be A_i,B_i, both within epsilon of K, with epsilon<=K/2. For the midpoint vector u_i=(s_i,v_i), its area M_i=Q(u_i) is at least K/2: since the Euclidean vector (v,sqrt(2A)) has norm s, the Euclidean triangle inequality on the two endpoint vectors proves square-root-area concavity at the midpoint. Explicitly M_i>=((sqrt(A_i)+sqrt(B_i))/2)^2.

Let w_i be the endpoint difference of their Lorentz vectors, and h_i=A_i-B_i. The Lorentz bilinear form B((s,v),(t,x))=st-v dot x gives B(u_i,w_i)=h_i. Split

```
w_i = (h_i/(2M_i))u_i+w_i^perp,  B(u_i,w_i^perp) = 0.
```

Write w_i^perp=(t_i,xi_i). Then s_i t_i=v_i dot xi_i, and Cauchy-Schwarz implies |t_i|<=||xi_i|| and

```
Q(w_i^perp) <= -(M_i/s_i^2)||xi_i||^2 <= -(K/32)||xi_i||^2.
```

Also Q(w_i)=h_i^2/(4M_i)+Q(w_i^perp). The parallelogram identity gives Q(w_i)=2A_i+2B_i-4M_i, and each of the three area sums is 6, so sum_i Q(w_i)=0. Hence

```
sum_i ||xi_i||^2 <= (32/K) sum_i h_i^2/(4M_i)
                  <= 64r * epsilon^2/K^2.
```

Each spatial and time component of the perpendicular difference is at most 8 sqrt(r) epsilon/K in absolute value. Each component of the radial difference is at most 8 epsilon/K, since |h_i|<=2epsilon, 2M_i>=K and every component of u_i has absolute value at most 4. Returning to a,b,c,d (half-sums or differences, or division by sqrt2), the difference in each shape parameter is at most 8(sqrt(r)+1)epsilon/K<=4r^2 epsilon. Denote the latter by delta.

## 3. Quantitative translation and vertex comparison

It is important to bound positions as well as shapes; a bound only on translated shapes would not control the lattice denominators of the tiling.

For a fixed directed map use unknowns (l_x,l_y) for each face, and (x_j,y_j) for every subdivided vertex. For each incidence of a vertex with a face edge, impose that the vertex lies on the corresponding one of the six face supporting lines. E.g. x_j-l_x=a on its upper x-edge, or x_j+y_j-l_x-l_y=a+b-d on its upper z-edge. For vertices on outer edges impose the corresponding fixed outer support equation (one per incident outer side). These equations have a common integer coefficient matrix for all realizations of the type; each row has at most four nonzero entries, all +1 or -1, so Euclidean row norm <=2. The right side depends on the shape parameters and fixed outer bounds. Its difference between P and Q is at most 3delta per row.

We claim the matrix has full column rank, even if some of the six possible tile edge directions are absent. Fix an actual realization. A vector in the kernel would give linear velocities for translations and vertices with all shape parameters fixed. For sufficiently small positive or negative time, the true corners of a face are translated by precisely its translation velocity (two nonparallel support equations determine their position), subdivision vertices stay between their consecutive true corners on the relevant edges, and outer vertices remain on their assigned sides. Thus the perturbed face polygons are exactly translates of the original polygons. The common edge chain cancellation and winding-number argument in Section 1 still give an actual partition for all sufficiently small times. Integrate the squared Euclidean norm over H. For tile i translated by t times its physical translation vector b_i, the integral is a quadratic polynomial in t with t^2 coefficient EuclideanArea(P_i)||b_i||^2. The sum is constant because these polygons tile H. All areas are positive, so every b_i=0. Every retained vertex is a true corner of a tile or an outer corner, hence each vertex velocity is zero too. This proves full column rank, without any positive lower bound on edge lengths.

The dimension m=2r+2V<=6r+8 by (1). Choose any invertible m-row submatrix. Its determinant is a nonzero integer, of absolute value >=1. By Cramer's rule, expanding a replaced column and applying Hadamard to each minor, every coordinate of the solution difference has absolute value at most

```
m(3delta)2^(m-1) <= 12r^2 * epsilon * (6r+8)2^(6r+7)
                 <= 16000r^3 64^r * epsilon.
```

In the final step 6r+8<=10r for r>=2. This proves the claimed uniform bound on vertex positions, uniformly even as positive edge lengths approach zero within that type.

## 4. An exponential bound on map types

Here is a self-contained coarse enumeration. A connected embedded plane graph with E=e edges can be viewed on the sphere and encoded by choosing an embedded spanning tree with k>=1 edges, a tree root corner, and a distinguished outer face. (Our skeleton has at least six vertices.) The rooted ordered tree is encoded by its depth-first balanced-parenthesis word, at most 4^k possibilities. Its 2k corners occur in a fixed contour order. Removing the remaining e-k edges leaves 2(e-k) ordered half-edge stubs distributed among those corners, with at most binom(2e-1,2k-1)<=4^e distributions. A thin regular neighborhood of a tree on the sphere is a disk, whose complement is also a disk. The removed edges pair the stubs in a noncrossing matching in this complementary disk. There are at most 4^(e-k) such matchings (balanced-parenthesis encoding). The tree, stub distribution and matching reconstruct the cyclic orders and all edges, so at most 16^e encodings per k. There are at most e choices of k and at most e+1 choices of the distinguished outer face. This is an upper bound, not a claim that every encoding is realizable.

Attach one of six oriented lattice directions to a canonical orientation of each edge in the encoding; its reverse direction is determined. This multiplies the upper bound by at most 6^e. The outer boundary's directions already identify the corresponding sides of H. No extra tile labels are required: any two realizations of the same unlabelled map can be matched through the encoding. Summing e<=3r+3 gives the following bound on types:

```
T_r <= (3r+4)^3 96^(3r+3).  (2)
```

Even graphs with multi-edges would be covered by the encoding; the actual straight skeleton has no parallel edges between the same two vertices and no loops.

## 5. Counting prime side lengths

Fix r<=R and a type realized by at least one of the partitions under consideration in [X,2X). Normalize every vertex by dividing its axial coordinates by its integer side length n. Then all normalized areas differ from K by at most D/X^2, which is <=K/2 by hypothesis. Choose any one normalized realization as reference. Every coordinate of every matching normalized realization lies in an interval of length at most 2 L_r D/X^2 by Sections 1--3.

Distinct rational coordinates a/n and b/m with X<=n,m<2X have difference in absolute value at least 1/(nm)>1/(4X^2). Each coordinate interval therefore contains at most floor(8 L_r D)+1 distinct values among the realizations.

If n=p is prime, at least one vertex coordinate must be nonintegral. Otherwise the normalized partition would itself be a lattice partition at side one, with pairwise noncongruent pieces and an integer defect d0, and the unnormalized defect is p^2 d0. Since D<p^2, this would be perfect. But at side one a perfect partition with at least two pieces must have r=2,3,6, with respective areas 3,2,1. A convex polyiamond of area one is a unit triangle; of area two it is two edge-adjacent triangles; of area three its three unit triangles are edge-connected, with adjacency graph a length-two path (the triangular-cell adjacency graph is the hexagonal lattice, with no triangle), and the possible two distinct neighbor choices at the middle triangle are related by its dihedral symmetries. Each of these three areas thus has only one congruence class, impossible. Convexity ensures edge-connectedness by a generic segment joining two triangle interiors inside the polygon and avoiding lattice vertices.

A nonintegral rational coordinate with denominator dividing p has reduced denominator exactly p, so identifies p uniquely. Taking the union over the <=2V<=4r+8 coordinate slots, for this type at most (4r+8)(floor(8 L_r D)+1) distinct primes can occur. A choice of map isomorphism for each realization suffices, even if there are automorphisms. Multiplying by (2) and summing r=2,...,R yields the asserted bound

```
O((D+1)(R+1)^8 96^(3R)64^R)
  = O((D+1)(R+1)^8 exp(Lambda R)).
```

For D=(2X)^gamma and R=floor(alpha log(2X)), these hypotheses hold for all large X, and the count is O(X^(gamma+Lambda alpha)(log X)^8). The prime number theorem (or its usual order-of-magnitude bounds in cumulative form) and dyadic summation show relative density zero among primes. For a fixed defect bound C one may take D=C and alpha=1/20, since Lambda<18.

## 6. Positive defects for arbitrary integers

For any given type, use the same interval packing independently in every one of the 2V coordinates. At most (floor(8 L_r C)+1)^(2V) distinct full normalized vertex tuples occur in one dyadic interval. For a particular tuple let d be the least positive common denominator of all coordinates. Every realizing side length is n=g*d with g a positive integer. At scale d the polygons are genuine lattice polyiamonds, because their edges are along lattice lines with integer endpoints; the partition and noncongruence survive scaling. A positive defect at side n implies a positive integer defect d0 at side d, and C>=g^2*d0>=g^2. So a tuple yields at most floor(sqrt C) side lengths in total.

For fixed C>=1, using (1), (2) and the formula for L_r, the resulting number of side lengths per dyadic interval with 2<=r<=R is

```
exp(24(log 2)R^2+O_C(R log(R+1)+1)).
```

Indeed log of the coordinate-value count is 6r log 2+O_C(log(r+1)); it is multiplied by <=4r+8, and the log of the type count is O(r). Take R=floor(alpha sqrt(log(2X))). This upper bound is X^(24 log(2) alpha^2+o(1)), with exponent strictly below one when alpha<1/sqrt(24 log 2). Summing dyadically proves natural density zero. Perfect sizes are not counted in this positive-defect argument.

## 7. Evidence, scope and next step

The source is Érika Roldán, arXiv:2612.12915v1 (8 December 2026), Definition 1.1 p.2 and Question 10.2 p.35. The indexed primary text at https://arxiv.cnoctave.top/pdf/2612.12915#page=35 was inspected 2026-12-11; direct official PDF and screenshot rendering failed. It asks for a universal bound on S_triangle(n), not a bound for fixed r. The source's density statement only forces at least four pieces; A90's [fixed-piece rigidity](fixed-piece-rigidity-agent90.md) gives qualitative fixed-R sparsity. Our new planar-map enumeration and uniform comparison remove that restriction and give logarithmically growing r on almost all primes (with a quantitative defect-versus-piece tradeoff) and square-root-logarithmic growth at positive-defect integer sizes. Scoped search did not identify this strengthened statement; broader novelty and independent review remain pending. No new original solution count.

The [Lean scalar certificate](../sims/PlanarRigidity115.lean) checks exact integer polynomial identities for the midpoint and Lorentz orthogonal projection, the tangent bound, rational cross-gap, Euler/degree arithmetic and dimension bound. Compiled locally using Lean 4.36.0-rc2 with --error=hasSorry; all ten printed audits use only standard axioms (or subsets). Real geometry, matrix rank/Hadamard, map enumeration and asymptotic counting are the analytic arguments above, not claimed kernel-formalized.

This leaves the many-piece regime r substantially above log n untouched. A complete answer to Q10.2 still requires a genuine construction or an obstruction controlling that regime; the theorem rules out fixed-piece and sufficiently slowly growing-piece bounded-defect approaches on density-one prime sizes.
