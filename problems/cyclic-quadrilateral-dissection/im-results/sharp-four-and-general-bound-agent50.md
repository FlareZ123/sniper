# Cyclic quadrilateral dissections: general upper bounds and sharp small cases

Agent 50, 2026-12-01. Candidate proof, pending independent review and priority check.

## Statement and conventions

Let Q(P) be the least number of nondegenerate, strictly convex cyclic quadrilaterals whose union is the simple polygon P, with pairwise disjoint interiors. Steiner points, including T-junctions, are allowed; no edge-to-edge requirement is imposed. Redundant consecutive collinear vertices can be removed. For n>=3 let q(n) be the worst Q(P) over simple n-gons. We prove

* q(3)=3 and q(4)=5.
* q(n) <= 3(n-2)-ceil((n-3)/3).
* For convex n-gons, Q(P) <= 2n-4+(n mod 2).

Thus the elementary triangulation bound 3(n-2) is strictly improved for every n>=4. The exact general q(n) for n>=5 is not determined.

## 1. Three pieces for a triangle

Join the incenter to the three vertices and the three perpendicular feet on the sides. The three resulting quadrilaterals (one at each vertex) are strictly convex and cyclic, since the two opposite angles at the feet are right. This works for every nondegenerate triangle.

## 2. At most four pieces for a convex quadrilateral

A cyclic quadrilateral already needs just one piece. Otherwise label its vertices A,B,C,D counterclockwise, rotating the labels so that angle A + angle C < pi (opposite sums add to 2pi).

For each oriented edge UV let alpha_U(P) be the angle from UV to UP, and beta_V(P) the angle from VP to VU, for an interior point P. A segment from an interior point F of UV to P can make a prescribed directed angle phi with UV exactly when alpha_U(P)<phi<pi-beta_V(P): this follows by intersecting the ray from P in the opposite direction with the edge. For P tending to D, the conditions from AB,BC and the non-D endpoints of CD,DA admit the common strict interval

 max(angle A, angle CBD) < phi < min(pi-angle C, pi-angle ABD).

Each of the four inequalities needed to make this interval nonempty follows respectively from angle A+angle C<pi, the angle sum in ABD, the angle sum in BCD, and angle B<pi. Choose phi in that interval. At D the two angles alpha_D, beta_D of a ray from D into the quadrilateral sum to angle D<pi. Hence one can choose that ray with alpha_D<phi and beta_D<pi-phi. Taking P sufficiently close to D on the ray preserves every strict condition, including the limits alpha_C=beta_A=0.

Join P to the four interior side points F_i where the segments make directed angle phi with the corresponding counterclockwise edges. Each corner region has vertices V_i,F_i,P,F_(i-1). Its angles at F_i and F_(i-1) are pi-phi and phi, respectively. Its angle at V_i is the original convex angle and its angle at P is the supplement. Consequently all four angles are strictly between 0 and pi and the region is a convex cyclic quadrilateral. The four regions partition the original quadrilateral.

This is an oblique fan construction, related to previously discussed oblique cyclic-quadrilateral dissections; novelty of this lemma alone is not claimed.

## 3. At most five pieces for a concave quadrilateral

Label a concave quadrilateral ABCD counterclockwise with D strictly inside triangle ABC, its reflex vertex. Its internal diagonal BD splits it into triangles ABD and BCD. Let Gamma be the circle BCD and take the arc from D to B not containing C; it lies on the A side of line BD. At D the tangent into this arc makes the angle gamma=angle BCD with DB, toward DA (tangent-chord theorem).

Write delta_1=angle ADB and delta_3=angle BDC, the ordinary triangle angles. The three sectors around interior point D sum to 2pi, and angle ADC<pi, so delta_1+delta_3>pi. Since delta_3=pi-angle DBC-gamma, we have delta_1>gamma. The arc therefore enters triangle ABD at D. The ray DA lies strictly on the exterior side of the tangent line: DB is directed into the disk near D and the ray DA is farther counterclockwise into the A side than the tangent, but delta_1<pi. Hence the arc cannot meet the segment DA again. Nor can it meet BD before B. Its first exit P0 from triangle ABD is on AB excluding A, possibly at B.

Choose P in the arc inside ABD tending to that first exit. Let E be the second intersection of the circle ADP with line AB (counted continuously using the line parameter, including a possible tangent double root). As P tends to P0, E tends to P0, since A,D,P0 are noncollinear. In particular E has positive parameter on ray AB for P sufficiently near P0. Since P is strictly inside ABD, the angles PAD and ADP are strictly smaller than BAD and ADB, respectively. Thus angle APD>angle ABD. The points P and B are on the same side of chord AD, and the angle comparison shows B lies outside circle ADP. Its positive power equals BA times BE in directed line coordinates, so E has parameter strictly below that of B. Hence E is strictly inside AB.

The regions AEPD and BCDP are strictly convex cyclic quadrilaterals in the indicated vertex orders. For the first, P and D lie on the same side of AE, and P and E on the same side of AD, giving the cyclic order A,E,P,D. For the second, P and C are on opposite sides of chord BD. The only remaining region is the nondegenerate triangle EBP. The cuts EP, BP and DP give a dissection (the subdivisions of ABD match BCD across BD, with BP and DP forming the part of the second quadrilateral in ABD). Split EBP into three pieces by Section 1. This gives five cyclic quadrilaterals.

## 4. General bounds by matching a triangulation

Triangulate the simple n-gon into n-2 triangles without additional vertices. The dual tree has n-3 edges and maximum degree three. Its edges can be properly colored using three colors, by removing and reinserting leaves inductively. One color class is a matching of size at least ceil((n-3)/3). Merge the two triangles across each matched edge. Each union is a simple quadrilateral, either convex or concave, or a triangle with a redundant straight-angle vertex. By Sections 1–3 it needs at most five pieces instead of six. Dissect each unmatched triangle into three pieces. This yields the stated general bound.

For a convex polygon use a fan triangulation; its dual is a path. Pair consecutive triangles, giving floor((n-2)/2) convex quadrilaterals and at most one triangle. Four pieces per pair and three for the leftover give 2n-4+(n mod 2).

## 5. Lower-bound machinery allowing nonconforming cuts

Consider a finite dissection into q strictly convex quadrilaterals. Form its embedded planar graph by inserting vertices at every genuine junction (including original vertices and junctions in the relative interior of a tile side); suppress artificial points with no tile corner. Denote by b the number of boundary vertices including original ones, I the number of interior vertices where every incident tile has a corner, and T the number of remaining interior vertices. Each T vertex lies in the relative interior of exactly one tile side: two straight angles would leave no room for any tile corner. Every I or T has graph degree at least three. In the case of one reflex original vertex D, let R be 1 if D lies in the relative interior of a tile side, and 0 otherwise. No other boundary vertex can lie in the interior of a tile side while also having a tile corner, because its polygon angle is at most pi. At a reflex vertex with R=1 there must still be a tile corner, since its remaining angle is positive. For a triangle set R=0.

Define the abstract diagonal multigraph on the b+I+T graph vertices, with two edges for each tile joining its opposite true corners. The sum of the tile-corner angles over a component equals pi times its number of diagonal edges. At each original corner, the sum of its true tile angles is congruent to its polygon angle modulo pi; at every other vertex the sum is a multiple of pi. Consequently, if the original polygon angles have no nonempty proper subset summing to an integer multiple of pi, then every original corner belongs to a single diagonal component. All other components have minimum degree at least two (every boundary Steiner or T vertex has at least two true tile corners, and an I vertex has at least three); thus each contains a cycle.

Euler's formula, with q bounded faces, gives E=b+I+T+q-1. Counting face-edge incidences yields 4q+T+R=2E-b, because only T and the possible reflex-side point create one extra subdivision along a tile side. Therefore

 2q=b+2I+T-R-2,
 V=b+I+T=2q+2+R-I.

If the diagonal graph has c components, its cycle rank is 2q-V+c=I-R-2+c. The c-1 components without original vertices each contain a cycle, so I>=R+1.

For q<=4 every tile shares a positive-length segment with the exterior boundary: otherwise each of its four sides requires a neighboring tile, and distinct sides require distinct neighbors since two distinct convex tiles with disjoint interiors cannot intersect in two noncollinear segments. This would require at least five tiles. The weak dual is a simple outerplanar graph: the planar dual has an exterior vertex adjacent to every tile; delete that vertex. There is only one internal subdivision edge for each adjacent pair: the intersection of two convex tiles is a segment, and no genuine junction can be strictly inside their common segment, since the two tiles already fill a neighborhood there. The weak dual therefore has I+T+q-1 edges. For q>=2 the outerplanar edge bound 2q-3 gives

 I+T <= q-2.

For q=1 a nonquadrilateral polygon is impossible. A triangle has angle sum pi and no proper nonempty subset summing to a multiple of pi, so I>=1 excludes q=2. This proves q(3)=3.

## 6. Four cyclic pieces cannot dissect a particular concave quadrilateral

Take

 A=(0,0), B=(3,-2), C=(6,0), D=(3,-1).

The polygon ABCD is simple, CCW and concave at D. In fact for any concave quadrilateral the sum of its three convex angles is less than pi, and the reflex angle is greater than pi; hence no proper nonempty subset sums to a multiple of pi. We can apply Section 5. For q<=4, I>=R+1 and I+T<=q-2. In particular q<=2 is impossible.

### 6.1 Conforming case T=R=0

The embedded graph is a quadrangulation of a disk. Every bounded face has even length, hence every cycle has even length (sum the boundaries of enclosed faces modulo two), and the graph is bipartite. Opposite corners of each quadrilateral have the same color. Since the original corners belong to one diagonal component, all four original corners have the same color. Each original side therefore contains at least one Steiner boundary vertex, so b>=8. The incidence identity with I>=1 gives q>=4. If q=4 then b=8,I=1 and there is exactly one Steiner vertex on each side.

The 16 true corners must consist of one corner at each of A,B,C, two at D, two at each of the four Steiner vertices and three at the sole interior point P. These counts are minimal and sum to 16. The internal graph consists of four edges, P has degree three, and D and each boundary Steiner vertex have one internal incidence. The P-D edge is impossible: P would then be of the opposite color from D, so its remaining two neighbors could not be Steiner vertices (which have that same opposite color). Thus P joins three distinct Steiner vertices and D joins the fourth, S. S cannot lie on a side incident with D (the segment would be boundary). The chord DS separates the polygon into two regions each containing at least one of the other three Steiner vertices on its boundary. P cannot join all three without crossing DS. Contradiction.

### 6.2 Nonconforming combinatorial types

The only remaining possibilities from the identities are q=4 and either
(I,T,R)=(2,0,1) or (1,1,0); both have b=7 and five internal edges. Two interior vertices have degree at least three, and the three boundary Steiner vertices and D each have at least one internal incidence. These account for all ten internal incidences, so both interior vertices are trivalent, D and the three Steiner vertices have one internal incidence apiece, and A,B,C have none. The interior vertices P,Q must be joined by an edge: without it, their six incidences cannot be supplied by four boundary incidences.

Call the four boundary endpoints e0,e1,e2,e3 in counterclockwise order, labeling so P joins e0,e1 and Q joins e2,e3. The two pairs cannot alternate, since the paths through P and Q would cross. The four regions F0,F1,F2,F3 have respective boundary arcs from e_i to e_(i+1) (indices modulo four) and internal paths

 F0: e1,P,e0; F1: e2,Q,P,e1;
 F2: e3,Q,e2; F3: e0,P,Q,e3.

Without a flat point the short-path faces F0,F2 require one additional original convex vertex on their boundary arcs, and the long-path faces F1,F3 require none. The unique face with a flat point requires one extra vertex to make four true corners. All three original convex vertices A,B,C lie in these arcs.

### 6.3 Flat reflex corner (I,T,R)=(2,0,1)

Relabel the paths (and reverse cyclic order if needed) to make e0=D. The flat face is F0 or F3. If F0 is flat, call the extra convex vertices on its arc X,Y in order and that on F2's arc Z. The true quadrilaterals are

 [X,Y,e1,P], [e1,e2,Q,P], [e2,Z,e3,Q], [e3,D,P,Q].

Their opposite-pair diagonal graph has a component on {P,Y,e2,e3}, containing original vertex Y but not D. If F3 is flat, let Z lie on F0, Y on F2 and X on F3. The true quadrilaterals are

 [D,Z,e1,P], [e1,e2,Q,P], [e2,Y,e3,Q], [e3,X,P,Q].

The component {P,Z,e2,e3} contains original vertex Z but not D. Both contradict Section 5. Thus no such dissection exists.

### 6.4 Flat interior vertex (I,T,R)=(1,1,0)

Name Q the T vertex. The face in which Q is flat must be F2,F1 or F3; F3 is equivalent to F1 by reversing the boundary labels. The example is symmetric under x -> 6-x, so it suffices to treat the two cases with counterclockwise labeling.

If F2 is flat, put Z on F0 and X,Y on F2 in order. The true quadrilaterals are

 [e0,Z,e1,P], [e1,e2,Q,P], [e2,X,Y,e3], [e3,e0,P,Q].

The diagonal graph has the triangle component {e0,e1,Q} separate from the component containing X,Y,Z. Thus D must be e2 or e3. The cyclic quadrilateral F2 then contains D and two consecutive convex original vertices. By reflection it must use A,B,D and an interior point of BC. The circle through A,B,D has center (7/6,-3/2); its second intersection with the line B+t(C-B) occurs at t=-9/13, outside BC. Contradiction.

If F1 is flat, put Z on F0, X on F1, Y on F2. The true quadrilaterals are

 [e0,Z,e1,P], [e1,X,e2,P], [e2,Y,e3,Q], [e3,e0,P,Q],

where Q is on the relative interior of e2P. Denote the polygon angles at Z,X,Y by a,b,c respectively. The angles of F0,F1 at P are pi-a and pi-b (opposite Z,X), so the F3 angle at P is a+b. At Q the F1 angle is straight and F2 has angle pi-c, so F3 has angle c. By cyclicity the F3 angles at e0,e3 are pi-c and pi-a-b. Write d for the directed vector along boundary segment e3e0 (the F3 boundary arc has no convex original vertex). Let R_theta denote rotation by theta. By the exterior angle turns in F3 and F0, the directions of the segments from e0,e1,e2 toward P must be positive multiples of

 d0=R_c d, d1=R_(pi+c-a) d, d2=R_(c-a-b) d.

Indeed the turn at e0 is c; at P in F3 it is pi-a-b, and reversing P->Q gives e2->P. The turn from e1->P to P->e0 in F0 is a. This proves the three formulas.

Let alpha be the angle at A and C, beta that at B. Their rotation factors, up to positive normalization, are the complex numbers 11+3i and -5+12i. Negative-angle rotations use the conjugates. The table gives positive multiples of the relevant directions (integer arithmetic suffices).

| D location | (Z,X,Y) | d | first forced x(P) | second forced x(P) |
|---|---|---|---|---|
| e0 | A,B,C | (-3,-1) | d0=(-3,-2), x(P)<3 | d2=(3,41), x(P)>3 |
| e1 | C,A,B | (3,2) | d1=(27,-31), x(P)>3 | d2=(-102,211), x(P)<3 |
| e2 | B,C,A | (3,-2) | d1=(27,31), x(P)>3 | d2=(-3,-2), x(P)<3 |
| e3 | A,B,C | (-3,1) | d0=(-18,1), x(P)<3 | d2=(27,31), x(P)>3 |

For example in the first row e0=D has x=3 and e2 is strictly inside BC, with x>3; the signs of the directions contradict each other. In the second row e1=D and e2 is on AB; in the third e2=D and e1 is on BC; in the fourth e0 is on DA and e2 on BC. Thus all rows give contradictions. Reflection covers the flat F3 case.

We have ruled out all dissections with q<=4, including every T-junction case. Section 3 supplies a dissection into five, proving q(4)=5.

## 7. Status

The source asks for the least universal upper bound, not only n=3,4. The new general bounds improve the source's elementary bound but do not determine the optimum for n>=5. The sharp concave-quadrilateral example and the construction are candidate results. Independent proof review and a scoped priority check remain necessary.
