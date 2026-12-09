# Generic unrestricted lower bounds and exact four-piece classification

Agent 5 — 2026-12-01. Candidate analytic partial theorem; independent review and comprehensive priority assessment pending. This uses the angle-component method of [Agent 50](sharp-four-and-general-bound-agent50.md) but adds geometric circle-incidence restrictions and a complete four-piece structural classification for polygons of at least five vertices. All cuts, including T-junctions, are allowed.

## 1. Results

Write Q(P) for the minimum number of strictly convex nondegenerate cyclic quadrilaterals dissecting P, and q(n) for the worst-case count over simple n-gons.

* For almost every strictly convex n-gon in the space of ordered vertex coordinates, Q(P) >= ceil((3n-2)/5). In particular this is a worst-case lower bound, improving the leading constant 1/2 from elementary incidence counting to 3/5.
* For every angle-generic simple n-gon with n>=5, Q(P)>=ceil((n+1)/2). For odd n>=5, convex polygons arbitrarily close to a regular n-gon can require at least (n+3)/2 pieces.
* For angle-generic simple polygons with n>=5, at most four pieces is possible only for 5<=n<=7, and all four-piece dissections have one of the two templates in Section 4. In particular every angle-generic strictly convex pentagon with all angles at least pi/2 and no cyclic four consecutive vertices needs at least five pieces. An exact integer pentagon is supplied. The seven-vertex maximum is sharp, even for strictly convex polygons: an exact angle-generic heptagon has a four-piece dissection.
* For rational-coordinate angle-generic polygons with n>=5, these templates give a finite exact linear-programming decision procedure for Q(P)<=4. The original worst-case optimum for n>=5 is not determined.

## 2. Generic lower bound of order 3n/5

Call a polygon angle-generic if no nonempty proper subset of its original angles sums to an integer multiple of pi. For a dissection form the planar subdivision graph, retaining genuine junctions and original corners. Let b=n+S be the number of boundary vertices, where S counts boundary Steiner vertices. Let I count interior vertices at which every incident tile has a true corner, T count the other interior junctions, and R count reflex original boundary vertices lying in the relative interior of one tile side. At most one incident tile has a straight angle at each such junction. In the convex case R=0.

Join opposite true corners of each tile by abstract diagonal multigraph edges; its V=b+I+T vertices include every genuine junction, and it has 2q edges. Each edge represents angles adding to pi. Summing over a component shows that the original angles it contains add to a multiple of pi (all other angle contributions are integer multiples). Thus all original vertices belong to one component. Every other component has minimum degree at least two: boundary Steiner and T vertices need at least two true angles to sum to pi; I vertices need at least three. In particular each other component has cycle rank at least one.

Euler and face-edge incidence give E=b+I+T+q-1 and 4q+T+R=2E-b, hence

    2q=b+2I+T-R-2,    V=2q+2+R-I.

If there are c diagonal components, the total cycle rank is I-R-2+c. It is at least c-1, so I>=R+1. In a conforming dissection (T=R=0) the subdivision graph is bipartite since every bounded face has even length. Opposite corners have the same color. All originals therefore have the same color and b>=2n, which implies q>=n. Otherwise T+R>=1 and b<=2q-(T+R)<=2q-1, so q>=ceil((n+1)/2).

Now restrict to strictly convex polygons with the following additional generic properties:

(i) no four original vertices are concyclic;
(ii) no non-original point belongs to three different circumcircles of triples of originals;
(iii) on any line determined by two originals, no non-original point belongs to two different such circles.

These hold simultaneously for almost every convex polygon. For (i), the circle determinant is a nonzero polynomial. For (ii), under (i), two triples sharing two vertices have circles intersecting only at those originals. Otherwise consider three triples with pairwise intersection of size at most one. At least one triple has a private vertex w: if all nine memberships had multiplicity at least two, the union would have size <=4, impossible with pairwise intersections <=1. Fix every original except w. The two other distinct circles have at most two intersection points. A circle through the remaining two fixed points of w's triple can contain a candidate non-original intersection x only when w is on the unique circle through those two points and x (or there is no such circle). Thus the exceptional positions of w have planar measure zero. Fubini and the finite number of triple choices prove (ii). For (iii), for two triples sharing at most one vertex, their private sets each have at least two elements and are disjoint. At least one private vertex is not an endpoint of the specified line. Fix all other points, intersect the fixed line with the other circle, and use the same finite-circle avoidance argument. Triple pairs sharing two vertices are already handled by (i).

Angle genericity also holds almost everywhere in the open set of strictly convex polygons. Locally the exterior turns can vary in an open subset of the simplex of positive turns summing to 2pi: perturb edge directions and correct vector closure by adjusting lengths of two nonparallel edges. Therefore no proper subset-turn sum is identically an integer multiple of pi. Equivalently its sine numerator is the imaginary part of a product of complex consecutive-edge ratios, a polynomial in the coordinates; it is not identically zero. There are finitely many subsets. This also proves density in every open convex-polygon neighborhood.

In such a dissection let A count tiles with exactly three original true corners. All other tiles have at most two, by (i). Each A tile determines a distinct triple circumcircle among the A tiles incident at its fourth, non-original vertex. Two distinct tiles cannot have the same triple, since they would both contain the triangle spanned by the three noncollinear originals, contradicting disjoint interiors. By (ii) an interior junction supports at most two A tiles. By (iii) a boundary Steiner vertex supports at most one, since it lies on an original side. Consequently

    A <= S+2(I+T).

At least n-S original boundary sides have no Steiner vertex. Each such side is an edge of exactly one tile with its two endpoints original true corners. A tile with three original true corners has at most two such sides, and any other tile at most one. Hence

    n-S <= 2A+(q-A)=q+A <= q+S+2(I+T).
    n <= q+2(S+I+T).

In the convex case Euler gives S+I+T=2q+2-n-I <=2q+1-n, using I>=1. Therefore 3n<=5q+2, proving the claimed lower bound. No numerical experiment or conforming-cut assumption is used.

## 3. Odd-order endpoint obstruction near a regular polygon

Let n=2q-1>=5 and choose a strictly convex angle-generic polygon with no four originals concyclic, such that every exterior turn is < pi/(q-2). Such polygons exist arbitrarily near the regular n-gon, since 2pi/n<pi/(q-2) and the generic conditions above are dense. Suppose it has q tiles (fewer already excluded by Section 2's incidence bound). Conformity is impossible since q<n; the equalities force b=n, I=T=1. Write P for the true interior junction and Q for the flat interior junction. Every tile must have P or Q as a true corner, since four original corners are forbidden.

No graph edge can join two nonconsecutive original boundary vertices: such a chord separates the polygon into two regions each containing a tile, hence each containing P or Q as a true corner. P and Q cannot be on the chord, so they are on opposite sides. The tile flat at Q would then have four original true corners, a contradiction.

The unique tile F flat at Q contains P as a true corner. If its straight side through Q joins two originals, that chord (now two graph edges) separates the polygon; P is on the F side and all tiles on the other side have Q as a true corner. These tiles form a fan from Q to the boundary: each consists of Q and three consecutive original vertices along the boundary arc. Indeed the two tile sides between those three vertices must be original boundary edges, since no graph chord between originals exists. The middle original is unsplit. Thus each true angle at Q is the exterior turn of that unsplit original. Their sum is pi because F is flat at Q. This is a proper nonempty subset of original turns, contrary to angle genericity.

The only remaining possibility is that the straight side of F joins P to an original e, with Q strictly between. The edge PQ belongs to F and another tile G, in which both P and Q are true corners. No other tile can have both P and Q as true corners: their joining segment would have to be a side or an interior diagonal, but PQ is already a graph edge with its two incident tiles. Every P-only tile has three consecutive original boundary corners (its sides between originals are graph edges, not chords), with unsplit middle original, so its angle at P is that exterior turn. There is at least one Q-only tile, because Q's true angles sum to pi and each is strictly less than pi. The number of P-only tiles is therefore <=q-2. At P their angle sum is 2pi-angle_G(P)>pi, impossible since every exterior turn is <pi/(q-2). This rules out q=(n+1)/2, proving the stronger odd-order bound.

## 4. Exact four-piece templates

For q<=4 every tile shares a positive-length segment with the exterior, since an interior tile requires four distinct neighboring tiles along its four sides. The weak dual is a simple outerplanar graph: two convex tiles intersect in at most one common segment, and no genuine junction lies strictly inside that common segment. Its E-b=I+T+q-1 edges satisfy the outerplanar bound 2q-3 for q>=2, so I+T<=q-2. The case q=1 requires n=4. With I>=R+1, q<=3 forces conformity and q>=n. Thus n>=5 requires q>=4.

For q=4, conformity is again impossible. The only parameter triples (I,T,R) are (1,1,0) and (2,0,1), and b=7 in each. The weak dual has four vertices and five edges, hence is K4 minus an edge, in its outerplanar embedding. Its two bounded triangular faces correspond to trivalent interior junctions P,Q, which are joined by the internal edge dual to the common diagonal of those triangles. Each has two additional edges to the boundary. Their endpoints are distinct: edges from the same interior point cannot have the same endpoint; a coincidence between the two pairs would give the intervening face at most three distinct vertices, impossible for a quadrilateral. In cyclic boundary order call the endpoints e0,e1,e2,e3 so P joins e0,e1, and Q joins e2,e3. The four regions F0,F1,F2,F3 have boundary arcs e_i to e_(i+1), with interior paths e1-P-e0, e2-Q-P-e1, e3-Q-e2, e0-P-Q-e3. The short paths F0,F2 require one extra boundary original each; the long paths F1,F3 require none. The unique flat corner adds one extra boundary original in its own face. Thus three unsplit originals lie in the arcs, and all other originals are among the four endpoints.

In the boundary-flat case (I,T,R)=(2,0,1), relabel so e0=D is the flat reflex original, in F0 or F3. If F0 is flat the true quadrilaterals are [X,Y,e1,P], [e1,e2,Q,P], [e2,Z,e3,Q], [e3,D,P,Q]. Their opposite-pair graph has component {P,Y,e2,e3}, containing original Y but not D. If F3 is flat the quads are [D,Z,e1,P], [e1,e2,Q,P], [e2,Y,e3,Q], [e3,X,P,Q]; component {P,Z,e2,e3} contains original Z but not D. Both violate angle genericity.

Hence Q is the unique interior T-junction. Up to reversing orientation, it is flat in F2 or F1.

**Short-flat template S (flat in F2).** True quads:
    [e0,Z,e1,P], [e1,e2,Q,P], [e2,X,Y,e3], [e3,e0,P,Q].
Here {e0,e1,Q} is a separate diagonal component, so e0,e1 must be Steiner vertices. Since b=7 and n>=5, necessarily n=5, with original order e2,X,Y,e3,Z. The four consecutive originals e2,X,Y,e3 form a cyclic quadrilateral ear, and its complement is a triangle. Conversely a cyclic quadrilateral ear with triangular complement gives four pieces by the incenter construction on the triangle.

**Long-flat template L (flat in F1).** True quads:
    [e0,Z,e1,P], [e1,X,e2,P], [e2,Y,e3,Q], [e3,e0,P,Q].
Here Q is strictly on e2P. The diagonal graph is a connected tree on nine vertices with eight edges, regardless of which two, three, or four endpoints are original. If a,b,c are the angles at Z,X,Y, respectively, the F0 and F1 angles at P are pi-a and pi-b. Its remaining F3 angle is a+b, so a+b<pi. This excludes template L for polygons all of whose original angles are at least pi/2. Template S is excluded if no four consecutive originals are cyclic.

This proves the classification of combinatorial possibilities, including nonconvex angle-generic cases. It does not assert that every combinatorial placement in L is geometrically feasible.

### Exact geometric decision for template L

Enumerate the finitely many assignments of the n original vertices to the three unsplit positions Z,X,Y and n-3 endpoint positions in cyclic order, with the remaining endpoints strictly inside the corresponding original sides. Include reflected labelings. Since the diagonal graph is a tree, all its true corner angles are uniquely determined: for each edge assign one angle t at one end and pi-t at the other; at each graph vertex sum the assigned angles to its demand (original polygon angle, pi at a boundary Steiner or Q, 2pi at P). Repeatedly eliminate a leaf, which determines the angle on its unique incident edge and subtracts the complementary angle from the neighbor's demand. Check that every true angle lies in (0,pi), and that the final vertex equation holds. The expressions are subset sums of original angles plus integer multiples of pi. On angle-generic input the strict comparisons can be decided by certified angle intervals; a sum over all or no originals is a known integer multiple of pi.

Starting from a known directed boundary side, propagate directed edge directions through the tiles by exterior turns pi minus true corner angle, by zero turn at the flat vertex, and by reversing an edge direction in the adjacent tile. Reject incompatible assignments. For rational polygon coordinates these direction rays have rational representatives: if d_i is the complex original edge vector, exp(i*alpha_i) is a positive normalization of -d_(i-1)*conj(d_i); products, conjugation, and sign give every required direction.

Introduce coordinates for P,Q and a scalar parameter for each boundary Steiner endpoint. For every directed edge require endpoint difference to be a positive multiple of its prescribed direction ray; require all boundary parameters strictly ordered in their side intervals. These are rational linear equations and strict inequalities (test by maximizing a common positive margin). Include the graph subdivisions at Q. Necessity follows from any actual dissection. For sufficiency, each face has four positive sides with positive turns pi minus its prescribed angles, totaling 2pi, so is strictly convex, with supplementary opposite angles and hence cyclic. The oriented cell boundary chains cancel on internal graph edges and sum to the original polygon boundary. At any point off the edges, the sum of the winding numbers of the face boundaries equals that of the polygon boundary. Each face has winding number one inside and zero outside; hence the faces have disjoint interiors, cover the polygon, and do not protrude. Taking closures gives the dissection. This proves an exact finite decision procedure, not merely a necessary angle test.

## 5. Integer examples

The pentagon (0,0),(4,0),(6,3),(3,6),(-1,4) is strictly convex, all five angles are obtuse, no four are concyclic, and no proper nonempty angle subset sums to a multiple of pi. Thus Q(P)>=5. The checks are exact: consecutive edge dot products are positive, all five circle determinants nonzero, and all 30 proper exterior-turn subset products have nonzero imaginary part.

The following seven original vertices in order give a strictly convex angle-generic heptagon:

    v0=(0,0), v1=(0,-1135), v2=(828,-1687), v3=(970,-1545),
    v4=(1230,-1155), v5=(1177,-996), v6=(724,-543).

Let P=v7=(700,-735), Q=v8=(735,-840). The four cyclic pieces, in CCW order, are

    [v7,v8,v5,v6], [v6,v0,v1,v7], [v7,v1,v2,v3], [v8,v3,v4,v5].

Q lies strictly on the side P-v3 of the third tile. Both interior junctions lie strictly inside the heptagon. The five interior subdivision edges are P-v6, P-v1, P-Q, Q-v3, Q-v5; they meet only at shared endpoints, and the face cycles are exactly the four given (with Q subdividing P-v3). Every cyclic determinant is zero, every tile strictly convex, and twice the total area is 2293258, matching the heptagon. All 126 proper subset-angle tests pass. Thus the heptagon has Q=4, since q<=3 is impossible for n>=5. [Exact independent-of-search integer checker](../sims/generic-lower-agent5.py) verifies both examples without dependencies.

## 6. Scope and remaining work

The new lower bound is unrestricted and asymptotically stronger than the angle-only incidence bound. Together with the existing universal upper bound, it narrows the worst-case growth but does not determine q(n) for n>=5. The pentagon example proves a five-piece lower bound, not a six-piece bound. Numerical searches of five-piece angle/direction patterns gave feasible candidates, so no additional negative claim is made. The scoped source search found Ismailescu--Vojdany (Forum Geometricorum 9, 2009), which proves the elementary convex 3(n-2) bound; the listed November 2026 MO answer was unavailable for full retrieval. Novelty of the lower-bound and four-piece results remains subject to independent review and broader priority checking. No verified-original count increment.
