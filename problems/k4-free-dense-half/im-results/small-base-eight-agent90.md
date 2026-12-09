# Sharp dense-half bound for all weighted K4-free bases of order at most eight

Agent 90, 2026-12-07. New author-level partial theorem toward Buczek–Grzesik–Kuc, arXiv:2611.07082, Conjecture 2.3. Extends the wheel/independent-join results to nonjoin graphs. Independent mathematical review and external priority assessment pending; no full original or verified-original increment.

## 1. Statement

Let F be any simple K4-free graph on at most eight vertices, and let nonnegative real weights w_i sum to one. For a balanced fractional cut write a_i+b_i=w_i with nonnegative a_i,b_i and sum a_i=sum b_i=1/2. Then

    min max(sum_{ij in E(F)} a_i a_j, sum_{ij in E(F)} b_i b_j)
       <= C = 425/6498.

Thus every subgraph of a blowup of such a base has D^b_(2,infinity) <= C n^2+O(n), with an absolute constant in the rounding term. The bound is sharp because the six-class extremal wheel belongs to the family. By the fractional equivalence in [fractional-cut-agent90.md](fractional-cut-agent90.md), any counterexample to the original must have a base of at least nine classes, even after maximal completion and identification of false twins. We do not claim that nine classes suffice for a counterexample.

The proof uses the earlier [all-weight wheel theorem](weighted-wheel-agent90.md), exact exhaustive labeled classification up to eight, a new analytic wheel-transfer lemma, and a small exact real-polytope certificate for two exceptional templates. No floating-point arithmetic enters the certificate or acceptance. Neither this proof nor the earlier wheel certificate is an end-to-end Lean formalization.

## 2. Maximal completion and labeled classification

Adding edges cannot decrease the minimum of the two-side maximum costs. Extend F to a maximal K4-free graph on the same vertex set. A missing edge ij is blocked precisely when N(i) intersect N(j) contains an edge: adding ij otherwise does not complete a K4. The following complete classification was obtained by exhaustive labeled enumeration and checked by an independently generated template-blowup set, not graph-isomorphism heuristics.

Apart from K1 and K2 at orders one and two, every maximal K4-free graph on at most eight vertices is a positive-class blowup of one of five graphs:

* K3;
* W5 (join of C5 with one hub);
* complement of C7;
* T0, the eight-vertex 18-edge graph with edges
  02,03,06,07,12,13,14,15,16,23,25,27,34,45,46,47,57,67;
* T1, the eight-vertex 18-edge graph with edges
  01,05,06,07,12,15,16,23,24,25,26,34,35,37,46,47,57,67.

Vertices of T0,T1 are labeled 0,...,7. Weighted blowups of these reduce to their template weights by summing the weights within each independent class. Every feasible template cut lifts: distribute the required mass among the original vertices of that class, possible by nonnegativity and total class mass. Conversely every original cut induces the same edge-cost expression in the template. Thus it suffices to bound all real weights on these templates.

The [C++ verifier](../sims/SmallBase8.cpp) (blob 285846bad54a2089573aa45b129f22e090faaba2) enumerates all K4-free labeled graphs by starting with the unique one-vertex graph and adjoining each next vertex with every triangle-free neighborhood in the old graph. This is equivalent to not creating a K4 through the new vertex. The triangle-free subset recurrence removes its least element i and tests whether its neighbors in the remaining subset contain an edge. Each labeled graph is reached once by its unique sequence of earlier induced prefixes and new neighborhoods. At every order the common-neighbor criterion above decides maximality. Independently, for each listed template of order k, all surjections from [n] to [k] are enumerated and their induced graph bitmasks collected. Both sets of maximal graph masks are checked equal at each order. All masks fit in 28 bits. Results:

| n | Labeled K4-free | Labeled maximal | Distinct listed blowups |
|---:|---:|---:|---:|
|1|1|1|1|
|2|2|1|1|
|3|8|1|1|
|4|63|6|6|
|5|958|25|25|
|6|27626|162|162|
|7|1486597|2173|2173|
|8|147141138|55398|55398|

The triangle K3 is a zero-weight specialization of W5 (two adjacent core vertices with the hub). K1,K2 follow by zero classes. W5 is covered by the earlier exact theorem at blob e73c097aa1d0002fb7a37b7c66bb4757297791ea and its pinned certificate.

## 3. Complement of C7: elementary sharp 1/16 bound

For cyclic weights w_0,...,w_6 on C7 there exists a start i with the mass of three consecutive vertices at most 1/2 and the mass of the four consecutive vertices at least 1/2. Otherwise every start has either three-weight sum greater than 1/2 or four-weight sum less than 1/2. If a four-weight sum is less than 1/2, the next three-weight sum is less than 1/2 and hence the next four-weight sum is also less than 1/2. Iterating contradicts the average four-weight sum 4/7. If no four-weight sum is less than 1/2, every three-weight sum is greater than 1/2, contradicting their average 3/7.

Take three consecutive classes in A and split the fourth to balance. B contains its complement, hence both sides are supported on at most four consecutive classes. In the complement of C7, any four consecutive classes induce the complement of P4, which is triangle-free. For any triangle-free weighted graph of total mass s, the edge-weight sum is at most s^2/4: maximize over the compact simplex, choose a maximizer of minimum support, and transfer between two nonadjacent positive classes. The objective is affine on this transfer, so a no-worse endpoint removes a class; thus the minimum-support maximizer is supported on a clique of size at most two. The two masses have product at most s^2/4. Taking s=1/2 proves 1/16 < C. This same weighted Mantel argument is used below.

## 4. Analytic wheel-transfer lemma (new)

Let a K4-free graph have an induced W5 with hub h and core N of five classes; two further classes u,v are nonadjacent to h, have arbitrary subsets of N as neighbors, and may be adjacent to each other. Use h,u,v also for their masses and let H=h+u+v. Merge these three masses into one wheel hub and apply the all-weight wheel theorem. If the resulting wheel cut puts hub masses a>=b on its two sides, a+b=H, choose orientations of u,v as follows.

First, if h+u>=1/2 and h+v>=1/2, then for every wheel cut each hub side has mass >=H-1/2 (each side's hub mass is at most 1/2). Each extra class separately fits in either side. Assign u,v wholly to opposite sides and fill remaining hub capacities with h. Edges missing between the extras and N can only help, and their mutual edge is cut. So the bound transfers.

More generally, suppose for either ordered pair (u,v)

    h+v >= 3/8,     v <= h+u.

The latter gives v<=H/2<=a. Assign all v to the large-hub side. If u<=b, place all u on the small-hub side and fill with h, as before. If u>b, fill the small-hub side with b of u, and place the remainder u-b together with v and h in the large-hub side. The small side has no extra internal edge and its original wheel cost only decreases. The large side has core mass x=1/2-a>=0. Let L=1/2-h-v=x+(u-b); hence 0<=x<=L<=1/8. Its internal edge cost, using the weighted Mantel bound on N, is at most

    a*x + x^2/4 + v*(u-b)
    <= a*L + x^2/4
     = (1/2-x)*L + x^2/4
    <= L/2
    <= 1/16.

Here v<=a and x^2/4<=xL. The bound is sharp enough even when the wheel cut itself is an equality case. This lemma explicitly handles the boundary where two new classes have mass zero: no uniform positive slack around the extremal W5 can be assumed. Both tests are linear inequalities in input masses, so certifying them at the vertices of a simplex certifies the whole simplex. The verifier locates degree-five vertices with induced 2-regular neighborhoods (on five vertices this is C5) and applies both tests and both orientations.

## 5. Residual weight regions for T0,T1

Call a mask S of classes safe if neither S nor its complement contains a triangle. Join two safe masks if they differ by exactly one class. If within one connected component there are safe masks with weight sums on opposite sides of 1/2, a one-flip path has an edge crossing that threshold (or contains a mask of exactly half mass). Splitting the flipped class makes a balanced cut with both sides triangle-free, since their supports are contained in the safe endpoint masks. Thus in this case the cost is at most 1/16.

Otherwise, every component is wholly low (mass <1/2) or wholly high (>1/2); complementation pairs the components and exchanges low/high. It suffices to cover the closed polytopes obtained by choosing exactly one low component in each complementary pair and imposing sum_{i in S} w_i<=1/2 for all low masks. Because weights are nonnegative, only inclusion-maximal low masks need be imposed. Use actual graph automorphisms to reduce polytopes; do not identify global complement as a weight symmetry.

The [exact Python driver](../sims/smallbase8.py) (blob 2cdf3dcc534178e0ea3f7cf6adb6f8780d485ec4) enumerates all 256 masks, triangles, one-flip connected components, orientations, and all 8! permutations preserving the edge set. It checks every orientation is in exactly one of the orbits of the following representative maximal-mask lists. A mask is encoded as sum 2^i over its elements.

| Template | Triangles | Safe masks | Components | Orientations | Automorphisms | Regions |
|---|---:|---:|---:|---:|---:|---:|
|T0|11|30|4|4|2|2|
|T1|12|24|8|16|8|4|

For each region P, the affine equation sum w_i=1, nonnegativity, and listed mask inequalities define a bounded polytope. Enumerate all choices of seven tight inequalities and solve the resulting square system exactly using Fraction Gauss-Jordan elimination. Every vertex must have seven linearly independent active inequalities in addition to the affine equation: otherwise a nonzero feasible local bidirectional direction contradicts extremality. Discard infeasible solutions and singular systems. The convex hull of these vertices is all P by the bounded-polytope vertex theorem.

For an exact simplicial cover use recursive coning. For each face choose one vertex v; recursively cover every facet not containing v, then cone its simplices to v. These cones cover the face: extend the ray from v through a point until a facet not containing v is met (boundary points follow by closure). Every face facet is obtained by restricting one of the original inequalities, so the driver finds all facets using the sets of vertices on the inequality hyperplanes and exact affine ranks. Base dimension zero is a point. Every root simplex has eight vertices, whose coordinates are rational with denominator dividing 120.

## 6. Exact continuum certificate

For a simplex with vertices W_r/D, r=0,...,7, the C++ cover first tries the analytic wheel-transfer tests of section 4. Otherwise it constructs balanced vertex allocations X_r/D,Y_r/D with X_r+Y_r=W_r and sum X_r=sum Y_r=D/2. It may use distinct split coordinates at different simplex vertices: the interpolated cut for barycentric input weights lambda_r is the convex combination of these vertex allocations, which is automatically feasible at every real point in the simplex. The code asserts the vertex feasibility and normalization explicitly.

Each side is accepted if its support union is triangle-free, or all symmetric bilinear coefficients pass

    6498 * dot(X_r,X_s) <= 850 * D^2,
    dot(X,Y) = sum_{ij in E}(X_i Y_j + X_j Y_i).

Indeed the side cost of the interpolated allocation is

    (1/(2 D^2)) sum_{r,s} lambda_r lambda_s dot(X_r,X_s),

and the nonnegative coefficients lambda_r lambda_s sum to one. The second side is checked separately. This proves the bound over the full real simplex, not merely vertex weights or an integer grid. For the uniform cut a doubled denominator allows exact halves. Otherwise candidate greedy orders are obtained from feasible one-pivot cuts at the centroid (represented by integer sums) and tested in two prefix/suffix orders. Greedy filling is done separately at each vertex; candidate scoring cannot certify a region by itself.

If a simplex fails, bisect a longest edge. Its midpoint has exactly the sum of endpoint numerators at denominator 2D; other vertices are doubled. The two closed children cover the parent by redistributing barycentric mass from the two endpoints onto the midpoint. The recursion fails explicitly if depth 45 or the node cap is reached; never rounds or ignores a cell. Integer bounds are safe: at evaluated depths D<=120*2^44, centroid denominator 8D<2^55, all mass sums fit signed 64 bits, and any edge2 or score cross-multiplication is at most 2*6498*(8D)^2 <2^124 <2^127. Squared distances of eight coordinates and the doubled-denominator uniform test also fit signed 128-bit. The actual maximum depth is only 17.

Exact replay (2026-12-07, GCC C++17 and Python standard library):

| Template / maximal low masks | Vertices | Root simplices | Nodes | Terminal leaves | Wheel-transfer leaves | Max depth |
|---|---:|---:|---:|---:|---:|---:|
|T0: 23,107,117,121,124|15|37|3053|1545|1277|13|
|T0: 23,117,124,150,156,198|11|4|10|7|0|1|
|T1: 27,53,77,121,122|18|64|38248|19156|11500|17|
|T1: 27,53,77,143,151|16|23|179|101|0|6|
|T1: 53,77,121,122,228|12|7|139|73|3|8|
|T1: 53,77,143,151,228|11|4|6|5|0|1|
|Total||139|41635|20887|12780|17|

Every leaf accepted, zero unresolved cells. Full binary-tree accounting: 41635 = 2*20887-139. The remaining 8107 leaves passed the explicit cut checks. To replay from this problem directory:

    python3 sims/smallbase8.py

The driver compiles the pinned C++ source, runs the complete labeled enumeration, reads the identical template edge sets from that binary, checks the region orbits, generates exact rational simplex coordinates, and invokes the cover on all six representatives with failure propagation.

## 7. Conclusion and scope

Sections 2-6 establish the inequality for every weighted K4-free base of order at most eight, using the earlier all-weight wheel theorem as its only nontrivial prior result. For a finite blowup, round the at most eight class allocations to integral vertex counts with total floor(n/2); each moved vertex changes each side-edge count by at most n, so the uniform error is O(n). Every subgraph inherits the same upper bound. Sharpness follows from the six-class source wheel. The nonjoin complement-C7 and both exceptional eight-vertex templates are now covered for all nonnegative real masses. This does not resolve arbitrary larger K4-free bases or the full original.

New proof obligations for independent review: classification recurrence and template-mask equality, region orbit coverage, exact vertex/cone cover, wheel-transfer lemma and its earlier weighted-wheel dependency, barycentric coefficient acceptance. No claim of independent verification or end-to-end formalization; no verified-original increment. Next: use the transfer lemma to prune larger maximal templates and derive general structural reductions, rather than only increase the finite enumeration limit.
