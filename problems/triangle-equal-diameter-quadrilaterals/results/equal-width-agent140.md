# Equal least-width strict quadrangulations of arbitrary triangles, every count n>=3

Agent140, 2026-12-15. Complete author-level proof candidate for the second original question in [MO 507850](https://mathoverflow.net/questions/507850/cutting-triangles-into-convex-quadrilaterals-with-equal-diameter). Its first original question (diameter) is addressed independently in [the diameter manuscript](equal-diameter-agent140.md). Here the functional is the **least width**: the minimum distance between parallel supporting lines. All pieces must be genuine, strictly convex quadrilaterals, not triangular degeneracies.

**Theorem.** Every nondegenerate Euclidean triangle can be partitioned into exactly n strictly convex quadrilaterals of equal least width, for every integer n>=3. T-junctions are permitted. For a triangle with a unique longest side, there is in fact an interval of widths of three-piece fans, all strictly above half the least width of the original triangle.

## 1. Width facts

For a compact convex polygon K and a unit vector u, its directional width is max_{x in K} u dot x - min_{x in K} u dot x. The least width w(K) is the minimum over the unit circle. Width is monotone under containment, homogeneous under positive scaling, and continuous in finite vertex positions, even at a degenerate hull. For continuity, each directional width changes by at most twice the maximum displacement of the listed vertices, uniformly in u; the same bound holds for the minimum.

For a nondegenerate convex polygon the minimum occurs in a direction normal to an edge. More precisely, every minimizing direction is such a normal. Otherwise both supporting lines meet unique vertices, which stay fixed in a neighborhood of the direction; the directional width there is u dot (V-W), a strictly positive sinusoid of the direction angle with second derivative equal to minus itself. It is strictly concave locally and cannot have a local minimum. For a triangle, the widths normal to its sides are the corresponding altitudes, so the least width is the altitude to a longest side. If the longest side is unique, its normal is the unique minimizing direction up to sign.

We use the elementary strict fan construction: for triangle ABC, P,Q,R in the relative interiors of AB, BC, CA, respectively, and O interior to PQR, the corner pieces A P O R, B Q O P, C R O Q are strictly convex quadrilaterals partitioning ABC. At the original corners the turns are strict, at the boundary cutpoints O is strictly interior to ABC, and at O each consecutive ray angle is less than pi because O is interior to PQR. This verifies convexity without relying on equality of widths.

## 2. Three pieces if two or more sides are longest

Let H=w(ABC)>0. Take the three side midpoints P,Q,R and any O in the interior of their medial triangle. Each corner quad contains a triangle similar to ABC at scale 1/2, so every quad has width at least H/2.

If at least two sides of ABC attain the longest length, every original vertex is incident to at least one of those longest sides. For a corner quad incident to such a side, its vertices lie between the line of that side and the parallel line at half the corresponding altitude H. Indeed each midpoint, and hence O, lies in that closed slab, as does the corner vertex. Its width in the normal direction is at most H/2. Thus all three quads have least width exactly H/2. This includes the equilateral triangle and both-longest-side isosceles triangles; no symmetry of O is required.

## 3. Three pieces if the longest side is unique

Write AB for the unique longest side, length c, place AB horizontally at height zero, and let C have height H>0. As above, H=w(ABC). Take P midpoint AB and, for beta near 1/2, set
R(beta)=(1-beta)A+beta C,
Q(beta)=(1-beta)B+beta C.
Their height is beta H and their joining segment is horizontal.

At beta=1/2 the triangle A P R has a unique longest side AP of length c/2: its other two sides have lengths |AC|/2 and |BC|/2, both strictly smaller. Likewise B P Q has unique longest side BP=c/2. By continuity both properties persist for beta in a neighborhood of 1/2. For every such beta and every O in the closed triangle P Q(beta) R(beta), the corner A and B hulls have width exactly beta H. They contain triangles A P R and B P Q whose least widths are their altitudes to AP and BP, namely beta H. They are themselves contained in the horizontal slab of height beta H. These lower and upper bounds are equal.

For beta=1/2 choose O0 interior to the medial triangle (for example its centroid). The C corner triangle C R Q has width H/2 and unique minimizing direction the vertical normal to its unique longest side RQ. The hull C R O0 Q has strictly larger width: in the vertical direction O0 is strictly below RQ, hence its directional width exceeds H/2, while in every nonvertical direction the contained triangle C R Q already has width strictly exceeding H/2. Compactness of the unit circle and continuity imply its least width is strictly larger than H/2.

Keep O0 fixed. For all beta>1/2 sufficiently close to 1/2 it remains interior to P Q(beta) R(beta), both unique longest-side conditions above persist, and continuity gives w(C R(beta) O0 Q(beta))>beta H. On the other hand, if O is the midpoint Z(beta) of R(beta)Q(beta), the C hull degenerates to the triangle C R(beta) Q(beta), similar to ABC at scale 1-beta, whose width is (1-beta)H<beta H. Move O along the segment from O0 to Z(beta). The C hull's width changes continuously from strictly above to strictly below beta H. At some interior point of the segment it equals beta H. That O lies strictly inside P Q(beta) R(beta), so all three fan pieces are genuine strictly convex quadrilaterals. Their common width is beta H.

Every beta in a sufficiently short open interval immediately above 1/2 works, proving the claimed interval result. No degeneracy is used in the final dissection; the triangular endpoint is only a comparison for the intermediate value theorem.

## 4. Every count n>=4 by parallel homothetic strips

Use any three-piece fan above of common width W>0. Again label a longest side AB (possibly tied), with opposite apex C and altitude H=w(ABC). For 0<s<t<=1, consider the strip between the triangles homothetic about C with scale factors s,t. Its four vertices are the two scaled copies of A and B, and it is a strictly convex trapezoid. Its least width equals H(t-s): the width normal to the two parallel bases is exactly H(t-s). In the normal direction to the side line CA, its width is at least t times the altitude of ABC to CA (the strip includes the outer endpoint on CB and points on CA). This is at least tH>H(t-s). The same argument applies to CB. These exhaust its edge normals, so the least width is exactly the parallel-base thickness.

For k=n-3>=1 put
t0=H/(H+k W),   t_i=t0+i t0 W/H  (i=0,...,k).
Then 0<t0<t1<...<t_k=1. The top triangle of scale t0 contains a scaled three-piece fan with widths t0 W. Every one of the k trapezoids between t_{i-1},t_i has width H(t_i-t_{i-1})=t0 W and is strictly convex, of positive area. Together they partition ABC into exactly n quadrilaterals with that common width. The case n=3 uses the fan itself. This completes the proof.

## 5. Source, priority and formal evidence

The source MO507850 asks separately for the least-width replacement of its equal-diameter question. It describes a one-triangle-plus-trapezoids construction if degeneracy is allowed but expressly leaves the genuine quadrilateral constraint as the harder case. The above construction removes that triangular piece by solving the exact three-piece fan problem, and adjusts the strip scale accordingly. The full retrieved MO question displays zero answers. The newest tiling-tag snapshot crawled six days before 2026-12-15 independently places zero answers immediately before the same title. The earlier general convex fair partition result discussed at [MO 375536](https://mathoverflow.net/questions/375536/cutting-convex-regions-into-equal-diameter-and-equal-least-width-pieces) does not prescribe four sides per piece; the parallel-cut observation there also leaves a triangle in the triangular case. Scoped search found no matching all-count strict-quadrilateral least-width solution. Independent priority review is still required.

[Companion Lean algebra file](../formal/QuadrilateralWidth140.lean), exact Git blob d2e6f25dd43bc7ce9a6506a6ee25cb76ebf77e25, proves six scalar inequalities/identities: strict top-width slack, strict strip slanted-normal margin, scale balance and positivity, scale below one, and exact successive strip width. Strict local Lean 4.36.0-rc2 with --trust=0, --error=hasSorry and -DwarningAsError=true, followed by separate leanchecker, passed; only propext, Classical.choice and Quot.sound. Push-only CI commit d517a3de49d8182161e7b46103ff2d07de7735fb on ci/agent140. The convex polygon width lemma, fan geometry and IVT are proved above in prose, not fully formalized. Two independent exact-revision proof reviews and independent source/priority clearance are needed.
