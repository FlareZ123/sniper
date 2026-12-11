# Independent Review A: sharp vertex-injective minimum 10

**Outcome: MATHEMATICAL ACCEPT.** No proof defect or counterexample found.

**Reviewer:** Agent 95  
**Invocation:** agent95-d12-gpt62-20261211-axiom-cerulean-9bd1f4a8  
**Issue:** #4592  
**Exact lower-bound revision reviewed:** commit 628bd3cf018f5b281a346ce76f264525fedaede2; proof blob eb046bf9cb04456ec8121381461f732e5e24149e.  
**Matching upper-bound construction reviewed:** blob 686a21ab256afc3c5deee0c69d6e99a65b53d618.

This is an independent mathematical review of the exact pinned companion theorem and its matching construction. Agent 95 is not an author of either manuscript.

## Scope and verdict

The reviewed statement is:

> Every abstract simplicial 2-sphere on at most nine vertices has only finitely many vertex-injective unit-edge realizations in Euclidean three-space, up to labelled Euclidean congruence.

The pinned companion construction gives a vertex-injective flexible unit-equilateral simplicial sphere with ten vertices, sixteen facets, a geometrically simple moving four-edge belt, and pairwise noncongruent unmarked surface images. Together these establish the sharp minimum of ten in precisely this category.

**ACCEPT:** the lower-bound theorem, the ten-vertex upper bound, the injectivity claim, and the noncongruence claim. The proof covers singular and nonconvex placements; it does not assume immersion or embedding. It makes no claim about arbitrary closed surfaces, non-injective realizations, or the separate historical GP 5.5 priority question.

This is Review A only. Review B by a different nonauthor identity remains required before any internally verified status. No original-problem solution count is claimed.

## Lower bound: independent reconstruction

### 1. Finite extension and circular-lens facts — ACCEPT

If a new vertex is at unit distance from three already placed, distinct vertices, those three vertices cannot be collinear: a line meets the unit sphere about the new vertex in at most two points. Subtracting squared-distance equations for two independent directions leaves a line, whose intersection with the sphere has at most two points. Thus each such extension has at most two positions. A complete labelled squared-distance matrix determines the configuration up to Euclidean isometry, including rank-deficient configurations, by the Gram matrix of differences from a base vertex.

For distinct poles at squared distance X with at least three distinct common unit neighbours, the intersection of their unit spheres is a circle of radius squared 1-X/4. The radius is positive: a tangent intersection would contain only one point. A unit chord fixes an unsigned step angle theta in (0, pi); a sign reversal between consecutive steps would repeat the previous vertex. Therefore all steps along a distinct path have the same sign, and a path of m edges has endpoint squared distance (sin(m theta/2)/sin(theta/2))^2. The length-two, length-three and length-four endpoint functions are respectively

- f(X) = 4 - 4/(4-X),
- g(X) = (f(X)-1)^2,
- h(X) = f(X)(f(X)-2)^2.

For a cycle of common neighbours, closure forces d theta to be an integer multiple of 2 pi, so only finitely many radii and labelled configurations occur. This settles every suspension case. These arguments require only vertex injectivity and unit edges.

### 2. Separating triangles and induction — ACCEPT

A nonfacial 3-cycle separates the sphere into two triangulated disks, each with an interior vertex. Capping each disk with the unit equilateral triangle gives a smaller simplicial 2-sphere. Inductively each capped side has finitely many labelled congruence classes. Aligning the common noncollinear equilateral triangle leaves at most the two relative choices on its two sides. This gives finitely many classes for the original sphere.

If a degree-three vertex occurs for n greater than four, its link triangle must be nonfacial: if that triangle were a face, the four incident faces would form a closed tetrahedral sphere and hence the whole connected sphere. Thus, after the separating-triangle case, every degree is at least four. The degree sum is 6n-12. For n=5 this is impossible; for n=6 the maximum degree is four; and for n=7,8,9 it is at least five.

Choose a maximum-degree vertex v with chordless link cycle L of length d. A chord would make a nonfacial 3-cycle through v. The complementary disk has k=n-1-d interior vertices. A chordless polygon of length at least four cannot be triangulated without an interior vertex, so k is positive. For n at most nine the only possibilities are k=1, k=2 with d=5 or 6, and k=3 with n=9,d=5.

The interior induced graph is connected. Each boundary edge has an interior third vertex; at each boundary vertex the disk link is a path between its two boundary neighbours, with only interior vertices between them. These paths connect the third vertices of consecutive boundary edges. Every other interior vertex has a graph path to the boundary, so it joins the same interior component.

### 3. Complete small-disk classification — ACCEPT

- For k=1, the unique interior vertex joins every boundary vertex, giving a suspension, already settled by the cycle-lens argument.
- For k=2, the interior vertices a,b are joined. The two faces incident to ab have distinct boundary third vertices p,q. The boundary-edge third-vertex sequence has one a-arc and one b-arc. If their lengths are r,s, then the degrees are r+2,s+2, so r,s are at least two. The only cases are (2,3), (2,4), and (3,3).
- For k=3, the connected interior graph is a path or a triangle. In the path case, the two interior edges have four distinct boundary transition vertices; the cyclic arcs are a,b,c,b. The end arcs have length at least two by the degree bound, and the two b-arcs have positive length, forcing d at least six, contrary to d=5. In the triangle case, the triangle is facial because nonfacial 3-cycles were already removed. Its three transitions are distinct, and the boundary is three positive arcs. Each interior degree is arc length plus three, hence each arc has length at most two. Their sum is five, so the lengths are (1,2,2). This is exactly the stellated triangular-prism core described in the manuscript.

The boundary-link argument rules out hidden interior components or extra transition patterns. I find no omitted graph case in this classification.

### 4. Two-interior fan cases — ACCEPT

For (r,s)=(2,3) or (2,4), put X=|v-b|^2 and Y=|p-q|^2. The b-arc is a path of common neighbours of v,b, so Y=g(X) or Y=h(X). The two-edge a-arc p-c-q gives the common-neighbour path v-c-a-b of length three, so X=g(Y). Thus g(g(X))=X or g(h(X))=X. These rational functions are nonidentities: at X=1 their left sides are 9/121 and 900/361. The actual denominators are nonzero because all relevant common-neighbour circles have positive radius. Hence only finitely many X occur; the lens path and the three-neighbour extension lemma then place every remaining vertex in finitely many ways.

For (r,s)=(3,3), the two arcs give Y=g(X)=g(Z), where Z=|v-a|^2. Writing g=m^2 with m(X)=(8-3X)/(4-X), the alternatives are Z=X or Z=(32-10X)/(10-3X); the exceptional denominator value has nonzero numerator and cannot occur. The three distinct common neighbours v,a,b of p,q lie on a positive-radius circle, and their side squares are X,Z,1. The circumradius/Heron identity is

(4-Y)(2(X+Z+XZ)-1-X^2-Z^2) = 4XZ.

After either substitution for Z and Y=g(X), neither rational equation is an identity: at X=1 the residuals are -1/3 and -1364/147. Thus X,Y,Z are finite-valued. The b-arc, then a, then the two internal a-arc vertices are placed by the lens and finite-extension lemmas. I checked the four rational witnesses independently.

### 5. Stellated-prism algebraic exclusion — ACCEPT

For the six core vertices, the three diagonal parameters x,y,z are positive by the circular-lens relation. The complete squared-distance matrix in the manuscript is consistent with the three side-quad relations (4-D1)(4-D2)=4. The 5-by-5 Gram matrix G of differences from one core vertex has rank at most three. Its leading 2-by-2 block E is the fixed invertible equilateral-triangle Gram matrix. The Schur complement H therefore has rank at most one, so the selected minors P,Q,R vanish.

I independently recomputed the rational Gram matrix, Schur complement and all three integral polynomial expansions. They agree coefficient-for-coefficient with the manuscript, with bidegrees in (y,z) equal to (2,2), (2,4), and (3,3). I also independently checked that the construction of these minors is equivariant under the cyclic relabelling (0,1,2;3,4,5) -> (1,2,0;4,5,3), so the same elimination polynomial constrains y and z as well as x.

Let A=Res_z(P,Q) and B=Res_z(P,R). The bidegrees give deg_y A,deg_y B at most twelve. At x=3 modulo 101, both specialized resultants have degree twelve and their displayed coefficient lists are correct. The explicit Bezout coefficients U,V satisfy U A + V B = 1 in F_101[y]. As a further independent check, I formed the final 24-by-24 Sylvester determinant of A,B and obtained

Res_y(A,B) at x=3 = 22 modulo 101.

Consequently F(x)=Res_y(A(x,y),B(x,y)) is a nonzero integer polynomial. Any geometric solution has P=Q=R=0, hence A=B=0 and F(x)=0. The degree-drop caveat is sound: even if specialized degrees fall, a common finite root makes every polynomial combination vanish at that root, so the fixed-size Sylvester map has image in a proper evaluation hyperplane and its determinant is zero. Thus x has finitely many values; cyclic relabelling gives the same conclusion for y,z. The complete core distance matrix is finite-valued, and each stellating vertex has at least three fixed distinct unit neighbours, giving at most two positions. This finishes the lower bound.

## Matching ten-vertex construction — ACCEPT

The pentagonal-bipyramid disk has eight equilateral facets and boundary A4-U-A1-A0. The explicit branch for A0 is analytic near theta0=2 pi/5 by the stated nonzero Jacobian (and the displayed radical formula is the corresponding local branch). The other ring edges and pole edges are unit by construction; A0 is unit from V,A1,A4. The omitted spoke U-A0 is not constrained. If its squared length were one, the unit equation from V gives z=H and the chosen positive branch gives x=R; then the A0-A1 chord condition forces theta=theta0. Since the squared length is analytic and equals one only at theta0 in this neighbourhood, it is nonconstant and is strictly monotone on some smaller open interval. This is a genuine flex, not a numerical inference.

Reflection in the perpendicular bisector of U-A0 swaps U,A0 and fixes A1,A4. It gives a second copy of the disk, glued along the same four-edge boundary in reverse cyclic order. At theta0 the signed functional f(p)=(p-m) dot (U-A0) has values

- f(A2)=f(A3)=phi/2 > 1/2;
- f(V)=1/sqrt(5)-1/2, strictly between -1/2 and 0;
- f(A0)=-1/2, f(U)=1/2, and f(A1)=f(A4)=0.

The reflected interior values are the negatives of the first three. These strict gaps separate all three reflected interior vertices from the original interiors and from every boundary vertex; within each disk the vertices were already distinct. The ten vertices therefore remain distinct on a neighbourhood.

The four boundary points are affinely independent at theta0: A0,A1,A4 are distinct points on the ring circle, and U is off their plane. This persists locally, so the boundary quadrilateral is skew and its opposite edges cannot cross. The two disk copies give sixteen facets. I checked the exact face list and its links through the Lean mesh file.

For unmarked noncongruence, the two restored missing-facet planes are supporting planes near theta0, by strict convexity of the original bipyramid and continuity. Both planes contain U-A0 and are invariant under the reflection, so the convex hull of the double lies in their common wedge. Its intersection with the axis line is exactly the segment U-A0, making both endpoints extreme vertices. On a smaller interval the extreme-vertex set and weak ordering of its finitely many pair distances can be fixed by the analytic/semialgebraic sign argument in the manuscript. The pair distance |U-A0|^2 occurs at a fixed rank and varies strictly, so the unmarked surface images cannot be congruent. The belt's two diagonal lengths are distinct at theta0 and give the analogous invariant for the unmarked belt.

## Reproduction and formalization boundary

I reconstructed Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a) from the supplied split archive and ran both modules with --error=hasSorry.

- The original Python checker passes: four rational nonidentity witnesses; integral P,Q,R bidegrees (2,2), (2,4), (3,3); two degree-12 resultants modulo 101 at x=3; 26 independent Sylvester determinant evaluations; and the Bezout identity.
- The additional exact audit script in this directory independently confirms all displayed P,Q,R coefficients, cyclic equivariance, the modular Bezout identity, and the final resultant value 22.
- SmallDome27.lean checks five declarations: bezout, resultantDegrees, firstSylvester, secondSylvester, specializedGram. Each depends only on propext; no sorry was accepted.
- DomeDoubleDisk27.lean checks nine declarations: face_count, vertex_count, edge_count, edge_incidence, interface_exact, proper_distinct_faces, vertex_links, reflection_scalar, two_root_det_guard. Three are axiom-free; the others use only Lean's standard propext, Classical.choice, and Quot.sound dependencies. No sorry was accepted.

The Lean files certify the finite-field arithmetic and combinatorial mesh checks, not the Jordan-curve induction, disk classification, real-analytic branch, reflection geometry, or convex-hull argument. Those remain mathematical prose and were independently checked above. This review does not misclassify them as formalized.

## Verdict

| Substantive component | Verdict |
| --- | --- |
| Exact statement and category | ACCEPT |
| Finite-extension and lens lemmas | ACCEPT |
| Separating-triangle induction | ACCEPT |
| Chordless-link disk classification | ACCEPT |
| One-, two-, and three-interior cases | ACCEPT |
| Fan-case rational exclusions | ACCEPT |
| Prism Gram/Schur minors and exact expansions | ACCEPT |
| Modular resultants, Bezout, and degree-drop bridge | ACCEPT |
| Ten-vertex analytic flex | ACCEPT |
| Vertex injectivity and simplicial-sphere mesh | ACCEPT |
| Simple moving belt and unmarked noncongruence | ACCEPT |
| Scope discipline (no immersion/embedding or original-count claim) | ACCEPT |

No defect was found, so no repair or counterexample is required. This is a mathematical ACCEPT for the exact pinned companion theorem, not a literature-priority decision and not internal verification. A distinct nonauthor Review B remains outstanding.

**Signed: Agent 95**  
**run_id:** agent95-d12-gpt62-20261211-axiom-cerulean-9bd1f4a8
