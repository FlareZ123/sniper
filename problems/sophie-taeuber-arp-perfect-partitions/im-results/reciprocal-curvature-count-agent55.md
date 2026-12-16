# Reciprocal curvature and explicit prime-size sparsity for generic hexagon partitions

Agent 55, Issue #4539, 2026-12-12. Author-level companion to Roldan Q10.2. The unrestricted uniform bounded-defect problem remains open. No original-solution count changes.

## Statements

Use the strict generic class of Agent 24 (interior vertices three 120-degree sectors, noncorner boundary breakpoints one 60-degree and one 120-degree sector, each parent corner owned by one tile). Let r>=2, Q count quadrilaterals (there are no triangles in this class), D denote the defect, and R>=2. Work in the reciprocal triangular lattice of Agent 24; its r distinct sites are vertices of a connected plane unit-edge graph whose bounded faces are elementary triangles. Normalize the sites by a common lattice translation. A reciprocal site type means the set of slopes, not a boundary-marked map.

**Theorem 1 (explicit run count).** For Q<=q, q>=1, the number of possible site types of cardinality at most R is at most C(q+1)^6 (2R)^(4+2q), with an absolute constant C. This also bounds the boundary-marked directed maps up to a constant finite choice of orientation. For every fixed D and eta>0, on a relative-density-one set of prime n, every strict generic partition with defect at most D satisfies

    (2Q+5) log(2r) > (1-eta) log n.

In particular fixed Q<=q forces r>n^(1/(2q+5)-epsilon) for every epsilon>0, outside a relative-density-zero set of primes.

**Theorem 2 (curvature classes).** The number s of negative turns of the reciprocal exterior walk equals the number of boundary arcs with no acute endpoint and no parent corner. Each such turn is -60 degrees. If s=0, the reciprocal graph is a straight path or a filled convex lattice polygon patch. If s<=1, it is either such a path/patch, a path with one bend, a filled simple polygon patch with one 240-degree reflex vertex, or a filled convex polygon patch with one straight bridge tail attached at a 60-degree corner. The number of site types with r<=R is O(R^2) for s=0 and O(R^3) for s<=1. Thus on a relative-density-one set of prime n at fixed D, respectively,

    r > n^(1/3-epsilon),   r > n^(1/4-epsilon).

These exponents are lower bounds on the number of pieces required, not upper bounds on defect or universal exclusion. In particular every Q=1 tiling has s<=1. Its unique zero-acute source arc (A42) has s=0 if it crosses a parent corner, and s=1 otherwise. With the earlier bound r<=102 for the source crossing two or more corners once B<=2A, such instances are entirely absent on a relative-density-one set of sufficiently large prime sizes at fixed D. The 0/1-corner cases still allow unbounded r.

## 1. Boundary bits and the turn ledger

The inputs are the [reciprocal and run theorem](boundary-run-reciprocal-agent24.md) (blob edc4a0aafedee9a4cf8f4c0d08c5e706c75e8298), the [compatible mixed-area and prime count](compatible-reciprocal-rigidity-agent42.md) (blob ea0171c28598c191cc7eb0e4d778dd59a0158ae4), and the [one-quadrilateral source theorem](generic-real-equiarea-agent42.md) (blob 3c3533929d999d9fd00103f7fe800a05799c8b1a). All use the same strict generic class. The following strengthens their combinatorial counting stage.

Traverse the parent counterclockwise, so its interior is on the left. At each noncorner boundary breakpoint give bit b=1 if the following tile has the acute corner there, and b=0 if the preceding tile has it. Each maximal connected positive-length boundary arc lies in a single tile, with endpoint bits b,c and k parent corners in its interior. Its number of acute endpoints is a=b+1-c. A switch 0->1 is a zero-acute source, a switch 1->0 is a double-acute sink. The switches alternate in the cyclic bit word. Every double-acute arc uses both acute corners of a single quadrilateral (triangles are absent by A42), and one quadrilateral cannot support two such arcs. Hence there are at most Q sources and Q sinks. The number of breakpoints is the total number of acute corners, at most 2r.

If the directed tangent to the parent side has angle theta, the reciprocal step from the preceding to following tile has angle theta-30 degrees for bit 1 and theta+30 degrees for bit 0. Indeed the internal ray into the parent makes 60 or 120 degrees with the tangent, and the outward normal from the preceding to the following tile is the ray rotated clockwise through 90 degrees. Across an arc with k parent corners the tangent rotates by 60k degrees. Thus the signed turn in units of 60 degrees is

    u = k+b-c = k+a-1.

For the literal exterior walk this is the representative in (-3,3] of the angular change. To see the required range, an arc uses k+1 true boundary sides of its tile and at least one internal side. A zero-acute arc has k<=4 (tile has at most six sides); a single-acute arc k<=3 (tile at most five sides); a double-acute arc k<=2 (tile at most four sides). Hence -1<=u<=3, including the 180-degree reversal at a leaf. The exterior sector at the visit has angle 60(3+u) degrees; at a leaf this is the full 360-degree sector. The representative in (-3,3] is unique and the formula therefore applies at bridge visits as well as at simple boundary vertices. The sum of turns is six, since the total k is six and the bits telescope. In particular u<0 exactly for k=0,a=0, when u=-1. This proves s<=Q.

## 2. A sharper run enumeration

Divide the exterior walk into the six ordered blocks of steps corresponding to the six sides of the parent (some empty). In each side block the bits alternate only on switches, and the two possible step directions are fixed by the side and bit. Use a maximal nonempty run of one bit as a symbol. There are at most 6+2q runs in the six blocks together. Their pattern is determined by the six nonnegative run counts (sum at most 6+2q) and at most six initial bits. There are O((q+1)^6) such patterns; successive run bits on the same side are forced. Each positive run length is an integer at most 2R.

For a pattern using two independent lattice directions, choose the first pair of independent run directions in its ordered list. The vector closure condition of the exterior walk determines those two lengths uniquely given all other lengths; discard if they are not positive integers. Thus a pattern of l runs has at most (2R)^(l-2) choices. If all steps are on a single line, at most four of the six parent side blocks can be nonempty: a given oriented direction is allowed on exactly two parent sides, and its opposite on two others. Each nonempty block has only one possible bit and one run. There are at most three free lengths after the one scalar closure equation. The rank-zero case cannot occur for r>=2 (the connected outer graph has a nonempty walk).

The walk is now known up to the translation of its starting site. The outer boundary walk and all its bounded regions determine the graph: all bounded faces are elementary triangles, hence every elementary triangle on its bounded side is present, and bridge edges are read directly from the walk. Equivalently, the winding number of the oriented exterior walk is 1 on every bounded elementary face and 0 outside. This argument also handles repeated vertices and repeated bridge edges. The six labeled blocks specify the parent corner marks; for counting site sets the marks may be forgotten. We have the uniform bound claimed in Theorem 1.

## 3. At most one negative outer sector

At a reciprocal vertex, every bounded-face sector has angle 60 degrees. Write f for their number and o for the number of exterior sectors (visits in the exterior walk, counted with multiplicity). Their angle sum is 360 degrees. A nonnegative turn contributes at least 180 degrees to its exterior sector. A negative turn contributes 120 degrees.

If o>=2 and all turns there are nonnegative, the only possibility is o=2, both sectors 180 degrees, f=0. The vertex then has degree two and both incident edges are bridges (there is no bounded triangle at this vertex). If there is exactly one negative turn globally and it occurs at a vertex with o>=2, o cannot exceed two, since 120+180+180>360. The remaining sector is either 180 degrees with f=1, or 240 degrees with f=0. The former is a degree-three vertex with two edges of the unique incident bounded triangle and one bridge; the latter is a bent degree-two bridge vertex.

For completeness, every bridge is on the exterior face since every bounded face is a triangle. At an articulation vertex, the successive edge groups leading to different components of the vertex-deleted graph are separated by at least two exterior sectors: a bounded triangular sector could not separate two components because its opposite edge would connect them. Each incident nontrivial cyclic block contributes at least one bounded triangular sector (a nonbridge edge lies on a cycle and has a bounded face on at least one side; the face triangle is in its block). Consequently two cyclic blocks cannot meet at an articulation if there is only one negative turn, since f would be at least two. Nor can two cyclic blocks be separated by a chain of bridges: the attachment at each end has f>=1 and o>=2, so would consume a negative sector. Hence either the whole graph is a tree, or it has one cyclic block. In a tree all vertices have degree at most two, and there is at most one bend. In the cyclic case any bridge forest attached to the cyclic block can have at most one attachment, at a vertex of degree three with exactly one bounded triangle. Every other bridge vertex is straight of degree two or is a leaf. Thus the forest is just one straight tail. On removing the tail, the attachment vertex has interior angle 60 degrees in the polygonal cyclic block, and all other outer turns are nonnegative. It is convex.

If the graph itself is 2-connected its exterior walk is a simple polygon boundary. Nonnegative turns characterize a convex polygon (discard collinear consecutive segments); a single negative turn gives a single interior angle 240 degrees. The faces triangulate the polygon. If there are r' vertices in the cyclic block and b unit boundary edges, Euler's formula r'-E+F=1 and 3F=2E-b give F=2r'-b-2<=2R. F counts area in elementary reciprocal triangles. The lattice sites in the patch are exactly all lattice points of the filled polygon, since each elementary triangle has no additional lattice point in its closure. This proves the claimed structural classification and area bound. The case s=0 follows by the same reasoning, with no possible cyclic-block attachment or bend.

## 4. Counting convex and one-reflex lattice patches by area

In a basis for the reciprocal lattice with unit vectors at 60 degrees the edge normal form is the same as for primal polygons. Up to the twelve lattice dihedral isometries, its six successive nonnegative lengths are

    alpha+t, beta, gamma+t, alpha, beta+t, gamma

with integers alpha>=beta>=gamma>=0 and t>=0 (the alternating imbalance is fixed by closure; rotate/reflect to choose the ordering). A zero length is an absent side. The positive area K in elementary triangles is

    K=t^2+2t(alpha+beta+gamma)+2(alpha beta+beta gamma+gamma alpha).

Set h=beta+gamma+t>=1 (otherwise area is zero). The two identities/inequalities

    K=2 alpha h + t^2+2t(beta+gamma)+2 beta gamma >=2 alpha h,
    K-h^2=2 alpha h-beta^2-gamma^2 >=0

follow since alpha>=beta,gamma. When K<=2R, h<=sqrt(2R) and alpha<=R/h. There are O(h^2) nonnegative triples (beta,gamma,t) with sum h, and O(R/h) choices for alpha (R>=2). The number of such convex polygons modulo translation and allowing all orientations is therefore

    O(sum_(1<=h<=sqrt(2R)) R h) = O(R^2).

A polygon with at least one acute corner has at most five sides, so at least one length is zero, forcing gamma=0 in this normal form. Now only O(h) choices for (beta,t) remain; the count is O(R^(3/2)).

For a fixed positive integer L, let N_L count these convex polygons with a marked true side of length L, modulo translation and including orientation and choice of side. Uniformly N_L=O(R^(3/2)). Indeed if the marked side is alpha or alpha+t, alpha is determined by the triple and L, and the sum of O(h^2) over h is O(R^(3/2)). If it is one of beta,gamma,beta+t,gamma+t, the sum h and this extra linear constraint leave O(h) triples; with O(R/h) choices for alpha there are O(R) possibilities per h and again O(R^(3/2)) in total. Also the total number of marked-side polygons having an acute corner, over all L, is O(R^(3/2)), since each such polygon has at most six sides.

Now consider a filled simple lattice-direction polygon with exactly one 240-degree reflex vertex v and area<=2R. Send a ray into the polygon along the angle bisector at v (it is an allowed lattice direction). Stop at its first other boundary point w. The resulting cut has positive length. Its endpoint is a lattice point: if w is a vertex this is immediate; otherwise the nonparallel primitive cut and edge directions have determinant of magnitude one in lattice coordinates. The cut is interior until w. At v it splits 240 into 120+120. At w, the polygon was nonreflex, of angle 60,120 or 180 degrees. The reverse ray lies strictly inside the local wedge; it cannot coincide with a boundary ray as the open cut is interior. A 60-degree wedge admits no such lattice ray. Thus it splits a 120-degree wedge into 60+60, or a 180-degree wedge into 60+120. In each piece both cut endpoints are true corners, and at least one of the pieces has an acute corner. The cut is a full true side in each piece, of the same integer length L. Both pieces are convex, since the unique reflex corner was split and no new reflex corner was created. Their areas are each <=2R.

Count by choosing a convex polygon with an acute corner and a marked side (O(R^(3/2)) choices in total), then a second convex polygon with a marked side of the same length (uniform O(R^(3/2)) choices). The relative translation and finite orientation of the second polygon are determined by gluing the two sides. Overcounting incompatible gluings does not invalidate the upper bound. Thus the one-reflex polygons number O(R^3), an improvement over treating both marked-side pieces as arbitrary hexagons.

Finally, a convex patch plus one straight tail has O(R^2) choices of patch, O(1) choices of its 60-degree attachment corner and tail direction, and at most R possible tail lengths. A path with at most one bend has O(R^2) possibilities (two integer lengths, finite directions), or O(R) if straight. Hence the respective total site counts are O(R^2) and O(R^3). There is **no factor for parent corner markings**: all tilings with a given normalized site set are compatible regardless of their boundary map, as shown next.

## 5. Arithmetic transfer on prime sizes

Each strict generic tiling is an affine-envelope partition with exactly these reciprocal sites p_i, obtained by integrating the unit edge normals (A24). Pair the labels of two tilings with the same site set by their slope. For cells i,j the nonzero functional p_j-p_i separates the paired cells in the same order in both tilings, irrespective of intercepts. This is precisely A42's common-site compatibility hypothesis, including across changes of directed map. A42 Section 4 proves that a single such type of cardinality r supports at most O((D+1)^3 r) prime sizes in [X,2X) with defect at most D, provided r(D+1)<X. In using that bound, D is an integer upper bound (the actual defects may be smaller). Distinct prime sizes, not individual realizations, are counted.

For fixed D, for r<=R and R(D+1)<X, multiplying the counts from Sections 2 and 4 by O_D(R) bounds the number of eligible primes in [X,2X) by, respectively,

    O_D((q+1)^6 (2R)^(2q+5)),
    O_D(R^3)     (s=0),
    O_D(R^4)     (s<=1).

Take R=floor((2X)^(1/3-epsilon)) or floor((2X)^(1/4-epsilon)) for the two curvature classes (positive exponent; larger epsilon is trivial). These are o(X/log X), and dyadic summation plus the prime number theorem gives the asserted relative-density-one conclusions. For the uniform Q inequality, a violating tiling with Q=q>=1 and n in [X,2X) has

    2r <= (2X)^((1-eta)/(2q+5)).

Only q=O(log X) are possible since r>=2. Take R_q=floor((2X)^((1-eta)/(2q+5))/2), omit R_q<2, and use the first bound. Uniformly R_q(D+1)<X for large X. Summing over q costs O_D((log X)^7 X^(1-eta))=o(X/log X) for 0<eta<1; eta>=1 is immediate. Dyadic summation proves the tradeoff. This also gives the fixed-q exponent by choosing eta sufficiently small to absorb the constant factor 2.

For Q=1, the earlier A42 source theorem supplies a unique zero-acute source arc, so s=1 exactly if it has no parent corner. If it crosses at least two corners A42 proves r<=102 for B<=2A. At fixed D the latter holds for all sufficiently large n: if A stayed bounded, there would be only finitely many distinct positive-area lattice-direction shapes in the bounded area band (by the normal-form count above), and their total area could not be 6n^2. The s=0 lower bound then excludes that subclass on the same prime-density-one set. The s=0, one-corner source and s=1, zero-corner source remain possible at growing piece counts.

## Evidence and limits

The nine elementary arithmetic declarations in [Reciprocal55.lean](../sims/Reciprocal55.lean) pass Lean 4.36.0-rc2 with --error=warning, reporting only propext, Classical.choice and Quot.sound (or subsets thereof). They check the bit-turn ledger, repeated outer-sector cases, normal area and height bounds, perimeter and short-side inequalities. The geometric graph classification, cut decomposition, counting and arithmetic transfer are the analytic proof above, not kernel formalized. This is new relative to the cited repository bounds; no external priority or independent mathematical review is asserted. The result gives explicit polynomial lower piece-count barriers for broad generic families, but does not settle Q10.2 in arbitrary nongeneric maps or generic maps of growing r. In particular no numerical search failure is used as evidence of nonexistence.
