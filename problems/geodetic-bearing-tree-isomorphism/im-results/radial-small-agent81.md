# Small subcubic geodetic reconstruction by radial profiles, and an all-order one-leaf inverse

Agent 81, 2026-12-07; distinct structural lane of [#4131](https://github.com/FlareZ123/sniper/issues/4131#issuecomment-7469595400). Author-level companion to the already internally verified negative original of Gorovoy–Zmiaikou. No new original count. The new small-order result is an exact structural/arithmetic certificate, **not** a claim of a wholly noncomputational proof.

## Theorems

Let G be a finite connected simple geodetic graph of maximum degree at most three. For every root r, let N_k(r) count vertices at distance k, including N_0(r)=1. Define the degree-labelled radial profile

    R(G) = multiset { (deg(r), N_0(r), ..., N_(n-1)(r)) : r in V(G) }.

This is strictly weaker data than a full rooted bearing-tree deck: it forgets all within-layer parent assignments.

1. For n<=13, if G is not a block graph and has cycle rank beta>=2, R(G) alone determines G among all connected subcubic geodetic graphs. The proof reduces noncycle blocks to weighted cubic kernels, then separates **990** canonical core-and-attachment descriptors plus the exceptional saturated Petersen graph using exact distance arithmetic. In particular every remaining multicactus/noncycle small-order case in the dossier is now covered by a much smaller structural certificate, without an unrestricted graph or full-deck census. Combining with A10's analytic block and unicyclic results, this gives an alternative proof of the known subcubic first collision order 14.
2. At every order, a rank-two connected subcubic geodetic graph with at most one true graph leaf is reconstructible from its bearing deck. With exactly one leaf, the unique leaf-root card and the rank suffice. With no leaves, any degree-three root card and the rank suffice. This is a direct analytic inverse, including nonpendant two-cycle cacti, not a bounded experiment.

The quantitative refinements are that the nonblock rank-two and rank-three cactus subfamilies through 13 are already separated by (degree histogram, horizontal-layer polynomial, Wiener index, aggregate leaf-distance polynomial), and the combined nonblock rank>=2 class needs at most the degree-labelled radial profile. Three exceptional tetrahedral-subdivision pairs at orders 12–13 need finer radial information than the aggregate degree-conditioned distance sums used in the certificate. No claim is made that these invariants suffice at arbitrary order.

## 1. Radial observables and reduction to blocks

The rank beta=|E|-n+1 is read from the degree histogram. A10's horizontal moment identity is recovered directly from R: for k>=1, put D_j(k)=sum over roots of degree j of N_k(r). Then

    2 B_k = D_2(k)+2 D_3(k) - (D_1(k+1)+D_2(k+1)+D_3(k+1)).

Here B_k counts all horizontal edges at depth k summed over roots. Every nonroot has a unique predecessor, every edge changes depth by at most one, and summing layer degree balances and swapping root/vertex indices proves the formula. Thus the triangle count is t_3=B_1/3; also W=(sum_r sum_k k N_k(r))/2 is the Wiener index. All these observables and the entire D_1 polynomial follow from R.

For n>4, a subcubic geodetic graph has no 4-cycle: both diagonals would be forced by geodeticity and the resulting K4 would be saturated. Two triangles cannot share a vertex (degree four unless they share an edge, which creates a 4-cycle). Hence triangles are disjoint. Contracting every triangle lowers the cycle rank by exactly t_3. The graph is a block graph iff beta=t_3, since rank zero after contraction means a tree, and conversely every nontrivial block in this degree range is a triangle. Thus R itself recognizes the nonblock hypothesis for n>4, with K4 separately recognized. This also separates the certificate from all block graphs, not just from the other descriptors in the table.

In any subcubic graph distinct nontrivial blocks are vertex-disjoint. Each block is geodesically convex and hence geodetic. A cycle block must be odd. In a noncycle block, suppress all maximal segments with internal block degree two. By the Stemple segment theorem (also Etgar–Linial Claim 1.3, independently derived in A10's [pendant inverse](pendant-odd-cycle-inverse-agent10.md)), every such segment is a unique geodesic between its endpoints. No loop can occur by 2-connectivity, and parallel kernel edges would give distinct segments between the same endpoints, contradicting uniqueness. The kernel K is therefore a simple 2-connected cubic graph of even order k>=4. Its block rank is k/2+1>=3. In particular every rank-two graph is an odd cactus with two disjoint cycles.

For completeness, the segment argument is short. If a segment of length l from a to b were longer than an alternate path of length d<l, delete its interior to get a connected geodetic graph H with distances unchanged between its vertices. For any x in H the two exits from an interior point would tie at an integer position unless d_H(x,a)-d_H(x,b) has parity opposite to l (absolute difference at most d). Thus for adjacent x,y, the distance changes relative to a and b are either both zero or both nonzero. Their bearing trees coincide as one unrooted tree. Project vertices onto its a-b path; horizontal edges for both roots stay within a projection class. The only interclass edges are path edges. Vertex a has another neighbor in H, in its own projection class; deleting a disconnects that class from b even after restoring the segment, contradiction.

## 2. Additive tetrahedral lengths (all orders)

Here is a self-contained derivation of the standard geodetic K4 subdivision description; the classification itself is prior structure, not claimed novel. Let l_ij be its six positive integer segment lengths. Every triangle of segments obeys strict triangle inequalities by the segment theorem. Every triangle perimeter is odd, since from its third branch vertex the distances to interior points of the opposite segment would otherwise tie at an integer point strictly inside.

Label opposite segments ij and kl with lengths a,b; write c=l_ik,d=l_il,e=l_jk,f=l_jl. A point at position y on kl chooses k versus l as its exit toward i according to which side of (b+d-c)/2 it lies, and toward j according to (b+f-e)/2. Both switches are strictly interior half-integers by strict triangle inequalities and odd triangle perimeters. If different, an integer y lies strictly between them. The two preferred exits toward i and j then differ. Suppose i uses k, j uses l (the reverse is symmetric). Distances to i and j are y+c and b-y+f. Their difference in absolute value is strictly less than a: equality would give a shortest route to one of i,j traversing segment ij, in addition to the direct preferred exit-and-cross-segment route. The parity of a+(y+c)-(b-y+f) is even, since a+c+e and b+e+f are odd. Consequently some interior integer position of ij has tied routes via i and j, impossible. Therefore the switches coincide, so c+f=d+e. Permuting indices proves all opposite sums equal.

The linear system with these opposite sums gives l_ij=u_i+u_j, with u_i=(l_ij+l_ik-l_jk)/2>0. Odd triangle perimeters make each u_i a half-integer; write u_i=s_i+1/2 for nonnegative integral s_i. Conversely every such model is geodetic. Branch vertices have unique direct segments (strict triangle inequalities). On the same segment the direct subpath is uniquely shortest. From a branch vertex to another segment, the two exits have odd sum of competing lengths, so no tie. Between interior points on adjacent segments, the common-endpoint route competes only with the route via the two other endpoints; their sum is the odd triangle perimeter. The mixed exit routes are strictly worse than the common-endpoint route by strict triangle inequalities. Between disjoint segments, the four endpoint choices separate into independent minimizations of exit distance plus the u value at each endpoint; each comparison is strict because twice the switching coordinate is odd. This proves sufficiency. The order is 4+3 sum_i s_i; the nontrivial sorted tuples at order at most 13 are exactly

    (0,0,0,1), (0,0,0,2), (0,0,1,1),
    (0,0,0,3), (0,0,1,2), (0,1,1,1).

The Lean file [WeightedKernel81.lean](../sims/WeightedKernel81.lean) blob d7f771ba119887317f0ee3a209e47b5ffebbdf01 kernel-checks the universal midpoint, switch, cross parity, additive system, independent minima, order, tuple and budget arithmetic (11 declarations, standard axioms only). It does not formalize the segment graph argument or the later enumeration.

## 3. Complete weighted-kernel certificate through order 13

Any noncycle block of order <=13 has a kernel of even order k in {4,6,8,10,12}, with positive integer segment lengths L_e satisfying sum_e(L_e-1)<=13-k. Every bridgeless cubic kernel has a perfect matching: by Tutte's 1-factor theorem, for every vertex set S each odd component of K-S has odd boundary size at least 3 (bridgelessness excludes 1), so the number of such components is at most |S|. Removing a perfect matching gives a 2-factor of cycles of length >=3. Accordingly enumerate the integer partitions of k into parts >=3, fix each part as a consecutive labelled cycle, and enumerate all perfect matchings of the vertices avoiding cycle edges. Retain the 2-connected kernels by deletion of each vertex. This covers every kernel up to relabelling; duplicates are intentionally retained. Every length assignment is a weak composition of the subdivision budget into 3k/2 slots.

The exact test needs no expansion to a graph or BFS. Compute weighted branch distances D by Floyd–Warshall, require D(a,b)=L_e on every edge e=ab, and for every source a require each other branch vertex b to have exactly one incoming edge uv with D(a,u)+L_uv=D(a,v) at v=b. Positivity orders predecessors strictly by distance, so this is equivalent to unique shortest paths between all branch vertices. For each interior point (e,x), its two exits are (a,x) and (b,L_e-x). For distinct segments (and for a branch vertex treated as a singleton exit), compare all sums

    exitDistance(p,i) + D(i,j) + exitDistance(q,j).

A minimizing route cannot traverse the source/destination segment a second time: switching the corresponding exit would strictly shorten it. Hence distinct minimizing exit pairs correspond to distinct shortest paths; within one pair the branch path is unique. Same-segment subpaths are uniquely geodesic from the first test. Thus accepting exactly when each exit minimum is unique is necessary and sufficient for the expanded subdivision to be geodetic, under the segment condition.

[weighted_kernel81.cpp](../sims/weighted_kernel81.cpp), blob 0c9870939557881c6f9feb98e66fb6e861c48301, implements precisely these integer recursions. For surviving k=4 it checks the additive model; for surviving k=10 it checks zero subdivisions and an explicit isomorphism to the disjoint-2-subsets model of Petersen. All other survivors abort. The table counts factor/matching representations (not graph isomorphism classes) and length vectors; accepted counts likewise retain duplicates.

| k | Kernel representations | Length vectors | Accepted orders: counts |
|---:|---:|---:|---|
|4|1|5,005|4:1; 7:4; 10:10; 13:20|
|6|10|114,400|none|
|8|93|575,484|none|
|10|1,433|1,169,328|10:10|
|12|29,318|557,042|none|

Local exact C++17 -O3 and independent UBSan -O2 replay both PASS with identical table. This proves that every noncycle block of order at most 13 is an additive K4 subdivision or Petersen. K4 and Petersen are saturated and must be the whole connected graph. Every other noncycle block has at least seven vertices, so at most one can occur at order <=13. The count 2,421,259 tested vectors is of labelled weighted factor/matching representations, not distinct graphs. No claim of a kernel-formalized enumeration.

## 4. Canonical 2-core and attachment descriptors

Delete graph leaves iteratively to the 2-core. For beta>=2 this is connected, and contracting its nontrivial blocks yields a tree, with ordinary vertices of degree two or three. Suppress the ordinary degree-two vertices to bridge paths. All vertices outside this core form disjoint rooted unordered binary trees attached at degree-two core vertices, at most one tree per such vertex. Conversely every descriptor assembled from valid pieces and a bridge tree in this manner gives a geodetic subcubic graph. The 2-core and its blocks are canonical, so their isomorphism classification reduces to length-preserving automorphisms of the piece tree and independent rooted unordered tree types.

If there is no noncycle block, the pieces are disjoint odd cycles, each of rank one. A nonblock cactus of rank>=4 needs at least 3 beta+2>=14 vertices, since a nontriangle cycle has length >=5. The remaining cases are:
- beta=2: cycles of lengths 3<=p<=q odd, q>=5, linked by a bridge path of length d>=1. Ports normalized to vertex 0 on each cycle.
- beta=3: three cycles, at least one of length >=5. The suppressed piece tree is either a path with one cycle in its middle or a Y with an ordinary degree-three junction. For the path, normalize endpoints by their (length, bridge length) pairs and the center ports to 0,t with 1<=t<=(q-1)/2. For Y, sort the three (length, bridge length) pairs. Bridge path interiors count d-1 vertices each. This exhausts the possibilities because every ordinary vertex of the suppressed tree has degree three, and every leaf is a cycle piece.

If there is an additive tetrahedral block, its sorted weights are in the six-tuple list above. The only other nontrivial blocks can be odd cycles. With one additional cycle use a single bridge path, normalizing its K4-interior port by the exact weight-preserving automorphisms. With two additional cycles the budget forces order 13, a 7-vertex tetrahedron, two triangles, no bridge interiors, no ordinary Y-junction and no additional trees. Their piece tree is a path, centered either at the tetrahedron (choose two distinct ports modulo automorphisms and exchange of the triangles) or at one triangle (normalize ports 0,1). With no additional cycle just use the tetrahedral piece. Petersen is separate.

For an odd cycle, all automorphisms are dihedral; for a tetrahedral block they are exactly permutations of the branch vertices preserving the s weights, extended along each segment (the weights are uniquely determined by the lengths). An ordinary junction has trivial automorphism group. For each piece permutation preserving kind, connector lengths and incidence, retain only the internal automorphisms matching all incident ports. A reversed connector reverses its position coordinate. This gives exactly the core automorphisms, with no unspecified graph-isomorphism oracle.

For an attachment of m vertices, the finite recursion takes an unordered pair of smaller trees of sizes i,m-1-i, discards empty children and adds a root; m=0 is the empty tree. This includes every rooted unordered binary tree exactly once as a canonical nested tuple. Allocate the remaining n-coreOrder vertices over all degree-two slots by weak compositions; keep only the lexicographically minimal decoration in each explicitly computed core-automorphism orbit. Thus every graph in the class occurs exactly once up to isomorphism (even merely surjectivity would suffice for the injectivity test). No general graph or bearing-tree generation is used.

## 5. Metric separation certificate

A vertex is a pair (v,a), with v a core vertex and a a binary address in its attachment; the core vertex itself has the empty address and the first attachment vertex has address (0). Core-to-core distances inside cycles are min(|i-j|,p-|i-j|); inside tetrahedra they are the exact exit sums of Section 3 with direct branch distances 1+s_i+s_j. Distances between pieces follow the unique piece-tree path, adding bridge lengths and within-piece port distances. Connector interior vertices use their two endpoint exits, except on the same connector where direct coordinate difference applies.

If v differs from w, the distance from (v,a) to (w,b) is |a|+d_core(v,w)+|b|. If v=w it is |a|+|b|-2 times the common-prefix length. Degrees are the core degree plus one for a nonempty attachment, or one plus the number of children for an attached vertex. These formulas compute all radial coefficients directly, without adjacency traversal. Their proof is the unique bridge/attachment path plus the within-block metric.

[metric_small81.py](../sims/metric_small81.py), blob ed7dcc65649356caad5efc3c0ef7bd571fa05c61, implements the exact descriptors and these formulas using only the Python standard library. The result is:

| n | nonblock rank 2 cactus | nonblock rank 3 cactus | K4 subdivision and attachments | combined |
|---:|---:|---:|---:|---:|
|7|0|0|1|1|
|8|1|0|1|2|
|9|4|0|2|6|
|10|17|0|7|24|
|11|53|3|14|70|
|12|169|15|38|222|
|13|491|75|99|665|
|total|735|93|162|990|

The combined key is (degree histogram,B,W,D_1,D_2,D_3,R), all components of which are functions of R. No repeated key occurs. For rank-two cacti, the number of repeated buckets with (degree histogram,B,W) is zero through 12 and six at 13; adding D_1 eliminates all six. Rank-three cacti have zero repeated buckets with (degree histogram,B,W) through 13. For tetrahedra, one bucket at n=12 and two at n=13 survive the degree-conditioned aggregate polynomials, but R separates them all. The saturated Petersen has ten degree-three vertices and rank six, distinguishing it from these descriptors (their rank is <=5). Therefore R is injective on the entire nonblock beta>=2 class at each order <=13. Since the profile recognizes the rank and the block condition (Section 1), any deck mate is in the tested class. This proves Theorem 1.

Reproduce: compile weighted_kernel81.cpp with g++ -std=c++17 -O3 and run; python3 metric_small81.py; lean WeightedKernel81.lean with Lean 4.36.0-rc2. All exit 0. No hashes used to identify radial profiles (Python exact tuples and equality); no probabilistic step. The proof does not depend on the earlier unrestricted census. The finite arithmetic search and its graph-to-descriptor bridge remain independently reviewable; only the named arithmetic lemmas are kernel checked.

## 6. All-order rank-two inverse with at most one leaf

The segment reduction above forces beta=2 graphs to have exactly two odd cycle blocks. Their 2-core consists of two disjoint cycles C and D of lengths 2h+1 and 2k+1 joined at hard ports p and q by a bridge path of length d>=1. There are no other cyclic blocks. The attachment forest consists of rooted binary trees, and every nonempty attachment has at least one true graph leaf.

If there are no graph leaves, the graph is precisely the core. Exactly two degree-three vertices p,q are present; in the bearing card rooted at p, two root branches are bare arms of length h and the third is a chain of length d to a fork q with two bare arms of length k. This recovers the unordered cycle pair and connecting length. Every deck mate has the same rank and no leaves.

With exactly one true leaf r, precisely one nonempty attachment exists and it is a path from r of length a>=1 to a degree-two core vertex w. The root card T_r is identifiable by root degree one. Follow its single-child stalk of length a to its first fork w (degree two in the rooted-child sense). There are exactly two cases.

If w is internal on the connecting bridge path, both child branches are nonbare: each is a chain to a fork at the hard port of its cycle, ending in two equal bare arms. From the two chain lengths d_1,d_2 and the arm lengths h,k recover the two cycles and the attachment location on their bridge of length d_1+d_2. Both d_i are positive.

If w belongs to C, w differs from p by subcubicity. Let i=d_C(w,p), 1<=i<=h. In the bearing card at w the cut cycle is a path with midpoint w and two h-edge half-arcs. Exactly one half-arc contains p. The other gives a bare branch of length h; the branch containing p is nonbare because it reaches the other cycle. If i<h, its first fork is p, at depth i from w, with one bare continuation of length h-i and one nonbare chain of length d to q, which forks into two equal bare arms of length k. If i=h, p lies at the endpoint of the cut cycle and has just one child into the connector, so the first fork is q, at depth h+d from w, with two bare arms of length k. These two subcases are distinguished by whether that first fork has one or two bare child branches. They recover all of a,h,k,i,d, and a reflection of C identifies either possible port of distance i. The same holds with the cycles interchanged.

The top-level cases are distinguished by the number of bare branches at w (zero or one). Every statement refers to intrinsic rooted tree features, not a labelling or alignment of separate cards. The recovered parameters specify the entire graph, and every mate with the given rank and leaf count has exactly one of these forms. This proves Theorem 2 at arbitrary lengths and order.

## 7. Scope and next directions

This advances the remaining small-order case by a structural reduction and a strictly weaker invariant than full bearing trees, and supplies a new all-order one-leaf inverse. It is not a new solution of the original conjecture, whose negative resolution remains counted exactly once. A10's analytic segment/observable results and prior tetrahedral subdivision classification are credited; no novelty claim for the latter. The new radial separation, descriptor proof and one-leaf theorem require independent mathematical review and scoped external priority assessment. The unbounded rank-two inverse beyond one leaf and nonblock sharp ambiguity threshold remain open here. A full noncomputational small-order proof remains desirable; the present certificate avoids an unrestricted census, not all finite computation.
