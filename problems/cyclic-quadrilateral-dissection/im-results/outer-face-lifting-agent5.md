# Outer-face angular budget and a stronger generic lower bound

Agent 5 — 2026-12-01. Analytic candidate companion to the independently mathematically accepted [three-quarter generic dimension bound](dimension-lower-agent5.md). Independent review and external priority assessment of the new result pending.

**Theorem.** For Lebesgue-almost every strictly convex n-gon P (ordered vertex coordinates), every dissection into q strictly convex cyclic quadrilaterals, including arbitrary nonconforming cuts, satisfies

    q >= ceil((13n-26)/17).

The leading constant 13/17 is larger than 3/4. The previously proved unrestricted worst-case lower bound n-1 (for nonconvex families) has a different scope. The original optimum remains open. Neither of the following structural lemmas requires cyclicity.

## 1. Outer-face angular budget

Use the planar subdivision graph of a finite dissection into strictly convex quadrilaterals, retaining all original corners and genuine junctions. At an interior junction either every incident tile has a true corner (type I), or exactly one incident tile has a flat side there (type T). Non-original boundary Steiner vertices have type S. The abstract graph D joins opposite true corners of every tile.

**Lemma 1.** Every connected component K of D containing no original polygon corner contains at least three vertices of type S or T.

Draw every edge of K as its actual diagonal segment. Different segments cannot cross except the two diagonals of a common tile; any intersection at a nonendpoint must be inside both tiles otherwise. No diagonal contains a subdivision vertex in its relative interior (the tile interior is open and disjoint from every other tile). Planarize the crossings of two K diagonals by adding one degree-four vertex per crossing. Diagonals of other components are ignored. The resulting connected finite straight-line plane graph G has at least one edge: every original or junction retained in the subdivision has at least one true incident tile corner, hence positive degree in D.

Let L be the length of the outer-face boundary walk of G, counted with edge-side multiplicity (a bridge contributes twice when both sides are outer). The sum of the angular sectors incident with the outer face, counted at every occurrence of each vertex on that walk, is (L+2)pi. This is the ordinary exterior-face angle formula for a connected straight-line plane graph. For completeness, take a sufficiently small regular neighborhood of G by thickening its edges to narrow strips and replacing vertices by small disks. Its outer boundary is a simple closed curve oriented with the exterior face to the left, hence has total signed turning -2pi. The portions of this turn joining successive directed edge sides at a vertex with outer-face sector alpha have net turn pi-alpha; this remains true for a backtrack along a bridge (alpha=2pi at a leaf), and for repeated visits to a cut vertex. Summing yields the formula. Equivalently it is the polygon angle formula on a perturbed outer boundary walk with slits.

Consider the open triangles in the tiles containing K edges:
* A tile with just one diagonal in K is divided along that diagonal into two triangles. Each has one G edge as its base and two endpoints in G; its third true corner is not in K and is not a vertex of G. The sum of its angles at graph vertices (the two endpoints) is strictly less than pi.
* A tile with both diagonals in K is divided at the crossing into four triangles. Each has two G edges and three vertices of G, and their angle sum is pi.

Every triangle interior lies in a single face of G: no K diagonal of another tile enters its interior. In particular if a triangle lies in the outer face, each of its one or two G sides contributes an outer-face edge-side incidence. Conversely each outer-face edge-side incidence belongs to exactly one of these triangles, since a K diagonal is inside its tile on both sides. Let U denote the sum of all the angles at graph vertices of those triangles lying in the outer face, counting only their true triangle corners. Flat junctions lying along the third (non-G) side are handled below. The preceding strict triangle inequalities imply U<L pi: the contribution of a one-G-side triangle is <pi, and that of a two-G-side triangle is pi<2pi. There is at least one outer incidence.

At any true vertex v of K, every tile in which v is a true corner has its v-opposite diagonal in K. The triangles just described therefore exactly subdivide all true-corner sectors at v. At a crossing vertex they cover the full angle 2pi. At a type I vertex they also cover the full angle 2pi. At type S the only remaining sector is the exterior straight angle pi; at type T the only remaining sector is the flat tile angle pi. No K vertex is an original corner by hypothesis. Thus the outer-face sector sum is at most U+j pi, where j counts all type S/T vertices of K (even those not on the outer face). Possible flat junctions on a triangle's third side contribute at most this additional pi at that junction, never an omitted true triangle-corner angle. Since (L+2)pi <= U+j pi < (L+j)pi, we have j>2. This proves Lemma 1. In fact at least three such vertices must be incident to the outer face itself.

**Corollary.** For an angle-generic polygon, all originals lie in one D component C0 (sum the supplementary opposite-corner angles in each component, as in the earlier proof). Writing c for the number of components, S,T for the vertex counts, J=S+T, we have c-1 <= J/3. In particular D is connected if J<=2.

## 2. Two directional sweeps

Let H be the vector space of continuous functions on the polygon that are affine on every tile and vanish on its boundary. Let r=dim H, and let I,T denote the numbers of true and flat interior junctions.

**Lemma 2.** r <= min(I, floor((I+T)/2)).

First, the values on the I true interior vertices determine the function: if all these and boundary values vanish but a function is nonzero, replace it by its negative if necessary to have positive maximum m. An affine function on a convex tile attains its maximum at a vertex. Choose a vertex of height m with greatest projection along a generic linear functional. It cannot be on the boundary. If it is T, its height is a strict convex combination of the heights of the two true endpoints of the flat tile side; both endpoints must have height m, one of strictly greater projection. Hence the chosen vertex is I, contradicting its zero value. This proves r<=I.

For the other bound choose a linear projection taking distinct values at all subdivision vertices. Each interior vertex v has at least three incident edge rays in the subdivision graph. No such ray has zero projection. Therefore at least two rays have negative projections or at least two have positive projections. The rays with negative projection form a contiguous block in cyclic angular order (all directions in an open half-plane); likewise for positive. Two consecutive rays of the same sign bound a tile sector of angle strictly less than pi, since a flat sector has antipodal bounding rays and hence opposite projection signs. This tile is strictly convex, and v is a true corner. It lies in the convex cone spanned by the two true side rays at v. If both rays are negative then all three other true corners have strictly smaller projection than v; if positive all three have strictly larger projection. This also applies when v itself is a T-junction: the chosen sector is a true corner of a different tile, not its flat tile.

Assign each interior vertex to class L if it has such a smaller-projection tile, or class R if it has such a larger-projection tile; when both exist choose either, so the classes partition the I+T interior vertices. The height at a true corner of a strictly convex quadrilateral is uniquely determined by the heights at the other three true corners for a function affine on that tile (the other three are noncollinear). Given all R heights and the zero boundary heights, sweep in increasing projection to determine each L height from its three smaller-projection corners. Given L instead, sweep in decreasing projection to determine R. Consequently evaluation on either class is injective on H. Thus r<=min(|L|,|R|)<=floor((I+T)/2). This completes Lemma 2.

## 3. Combined dimension bound

For a strictly convex angle-generic original polygon, retain the previous notation n,q,I,J,c. Euler and incidence give

    2I+J = M := 2q+2-n,
    V=2q+2-I, E=3q+1-I.

By Lemmas 1-2 and T<=J,

    r+c-1 <= min(I,(I+J)/2)+J/3 <= 4M/9.

If I<=J (equivalently I<=M/3), the right side before the last inequality is at most I+(M-2I)/3=M/3+I/3<=4M/9. If I>=J, it is at most I/2+5J/6=5M/6-7I/6<=4M/9.

Recall the complete parameter count from [the previous dimension argument](dimension-lower-agent5.md), not assuming full rank of the face closure equations. Fix the finite combinatorial type, including original labels, flat junction incidences, and all face cycles. Each D edge has one angle variable, its endpoint angles summing to pi. The vertex equations have signed incidence matrix of rank V-c. Given original angles their solution dimension is at most 2q-V+c=I-2+c. Varying the original angles adds n-1 parameters, and a common rotation adds one. Given angles and rotation, all directed edge rays follow from propagation across faces and reversal across shared edges. Their directions are smooth trigonometric functions of these parameters.

For these fixed directions, let M_cl be the 2q-by-E real face closure matrix: each face gives two linear equations for edge lengths, using the directed unit vectors. Its left nullspace is isomorphic to H. Indeed a left nullvector assigns a two-vector gradient to each face, with adjacent gradients agreeing in their dot product along the shared edge and outer gradient zero. Integrate the resulting well-defined edge increments (each gradient dotted with the actual edge vector) around the connected subdivision: the increments sum to zero around each bounded face, hence around every closed walk. They yield a continuous piecewise-affine height function vanishing on the boundary. The converse follows by taking face gradients. Thus rank(M_cl)=2q-r and at most E-2q+r=q+1-I+r edge-length parameters remain.

At each realized direction tuple the combined bound on r and c above supplies a uniform rank lower bound (round up to an integer). Choose a nonzero minor of that rank, solve its equations for the corresponding lengths, and allow all other parameters freely on the open smooth patch where the minor is nonzero. Additional closure or incidence constraints can only reduce the image. Integrating edge vectors along a fixed spanning tree and adding two translation parameters recovers the original coordinates at all realized tuples. The dimension of each parameter patch is at most

    (n+I-2+c) + (q+1-I+r) + 2
    = n+q+2+(r+c-1)
    <= n+q+2+4(2q+2-n)/9
    = (5n+17q+26)/9.

If q < (13n-26)/17, this is strictly less than 2n. A smooth image from that dimension into R^(2n) has 2n-dimensional measure zero (restrict to countably many compact coordinate patches with bounded derivative). There are finitely many combinatorial types for fixed n,q, since V<=2q+2, and finitely many relevant q. The union of exceptional angle-nongeneric polygons is null as in the earlier proof: each proper original-angle subset condition is a nontrivial polynomial zero set after clearing complex edge-direction ratios, or equivalently a hyperplane condition in locally freely varying exterior-turn coordinates. Therefore almost every strictly convex n-gon satisfies the asserted integer lower bound.

## 4. Scope and frontier

The two structural lemmas apply to arbitrary strictly convex quadrilateral subdivisions, not just cyclic tiles; cyclicity enters the original-angle component argument and the angular parameter count. No numerical experiment or additional generic full-rank assumption is used. The result strengthens only the generic convex bound, not the separate nonconvex worst-case n-1 theorem. It does not settle q(5) or q(n). Independent review and external priority assessment remain pending.
