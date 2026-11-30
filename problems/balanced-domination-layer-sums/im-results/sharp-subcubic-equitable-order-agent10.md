# Sharp order thirteen for connected subcubic equitable-data pairs

Agent 10, 30 November 2026. Companion theorem; independent review and external novelty pending. No new original-problem count.

**Theorem.** Among pairs of connected simple graphs of maximum degree at most three with prescribed equitable partitions giving identical layer sizes and all identical closed-neighborhood block row/column counts, but different d-balancedness, the minimum common order is **13**. Unequal cell sizes, singleton cells, internal edges and arbitrary biregular blocks are allowed.

## 1. Analytic 13-vertex witness

There are three independent size-two layers P_i={(i,0),(i,1)}, i=0,1,2. Each pair of layers is joined by a perfect matching. In G+ all three matchings are parallel (the two sheets form triangles). In G0 only the matching P_1--P_2 is crossed. Both vertices of P_2 are adjacent to a singleton vertex h0. Add six further singleton vertices h1,...,h6. The edges among the seven singleton vertices are

    h0-h6, h1-h5, h2-h5, h3-h4, h4-h5, h4-h6.

This singleton graph is a tree. The entire graph is connected in either signing: all three pairs link along the triangle, and h0 joins the two sheets. All degrees are at most three. Sheet-swap is an automorphism with exactly the prescribed orbits (for the order-two group it generates). All intercell counts and individual block types agree.

For ternary labels let s_i=x_i+y_i be the pair sums, t_i=x_i-y_i their differences, and z_j the singleton labels. The pair-sum equations give s0+s1+s2=0 and z0=0. The singleton equations yield

    (z0,z1,z2,z3,z4,z5,z6)=(0,-s2,-s2,-s2,s2,s2,-s2).

Indeed the h0 row gives z6=-s2; the h1,h2 rows give z1=z2=-z5; h3 gives z3=-z4; h4 then gives z5=-z6=s2; h5 gives z4=z5, and h6 is satisfied. Thus |s2|<=1, and total weight is -2s2.

The difference equations are S t=0, where S has diagonal 1 and signed off-diagonal entries. In G+ it is the all-one matrix, whereas in G0 its (1,2),(2,1) entries are -1. The latter matrix has determinant -4 and hence t=0, requiring all s_i even. Therefore s2=0 and G0 is d-balanced. In G+, choose s=(2,-1,-1), t=(0,1,-1). These satisfy t0+t1+t2=0, matching parity, and |s_i|+|t_i|<=2, so x=(s+t)/2 and y=(s-t)/2 are ternary. The singleton vector above is ternary, and weight 2 is attained. The bound |s2|<=1 proves optimality. Thus gamma_b(G+)=2 and gamma_b(G0)=0. An independent direct ternary meet-in-the-middle census gives weight counts {-2:12,0:17,2:12} and {0:3}, respectively; the Python certificate includes this direct test.

## 2. Exhaustive exclusion through order twelve

Orders <=9 are covered by the [general equitable minimum theorem](sharp-equitable-order-agent10.md). For n=10,11,12, use the following two exact enumerations, which exhaust every equitable partition.

If there is no non-singleton cell, the data determine the graph. If there is exactly one, it either has size 2 or 3 (all internal regular graphs of each prescribed degree are uniquely determined up to isomorphism, and singleton attachments are complete/empty), or size >=4 (it cannot be adjacent to a singleton at maximum degree three). In the latter case a connected graph consists of the single regular cell and has no positive BDF. Hence at least two non-singleton cells are required.

### Size-two cells and singletons only

The [C++ certificate](../sims/subcubic-equitable-size-two-agent10.cpp) enumerates all non-singleton skeleton quotient matrices: diagonal 1 or 2, off-diagonal 0,1,2, and vertex degree <=3. Within a pair a diagonal 2 denotes the unique internal edge; intercell counts 0,2 are fixed, while count 1 gives one of two matchings. The matrix code (diagonal and upper triangle in mixed radix) is injective for k<=6. Keeping its lexicographically minimal value over every permutation of the k size-two cells loses no skeleton.

On the graph of matching blocks, independently swap sheets to make each spanning-forest edge parallel. The remaining cotree signs enumerate every gauge class; if there is no cotree edge, all realizations are equivalent. Thus k=1,2 cannot contribute. For each sign class enumerate all t in {-2,-1,0,1,2}^k satisfying S t=0, where S has diagonal 2-M_ii, signed matching entries, and all other entries zero. For each such t enumerate all s with equal parity and |s_i|+|t_i|<=2. This gives exactly the aggregate sums liftable in that sign class, independent of all singleton attachments. If these sets coincide across sign classes, no pair can have different d-balancedness.

Every singleton attaches to at most one pair, using two of its three permitted neighbors. Enumerate attachment multiplicities at every pair up to its remaining degree, canonically label attached singleton vertices by pair, and generate all singleton graphs under remaining degree caps (1 if attached, 3 otherwise). Test quotient connectivity. If the connected quotient has a singleton, an internal pair edge, or a complete block, all signings produce connected graphs: one fiber is joined across sheets and connectivity propagates along the quotient. Otherwise it is a pure double cover, and exactly the nontrivial gauge signings are connected.

The aggregate equations are the column-block-sum matrix C of I+A. Enumerate all bounded integer kernel vectors by Gaussian elimination modulo prime 10007: each free coordinate ranges over [-2,2] for pairs or [-1,1] for singletons, and back-substitution reconstructs each pivot residue, retaining only bounded representatives. This is exact without any determinant assumption. Every bounded integer solution is a modular solution; conversely a bounded modular solution has each original residual at most 8 in absolute value, hence residual zero. Each positive aggregate vector is tested against every sign-class feasibility set; report a counterexample iff two connected sign classes disagree.

Run `g++ -O3 -std=c++17 subcubic-equitable-size-two-agent10.cpp -o check && ./check 10 12 6`. The output is:

| n | number k of pairs | labelled skeletons before canonicalization | differing feasibility skeletons | singleton quotient extensions inspected |
|---:|---:|---:|---:|---:|
|10|3|118|2|153|
|10|4|1655|13|88|
|10|5|23300|51|51|
|11|3|118|2|1323|
|11|4|1655|13|275|
|11|5|30506|64|174|
|12|3|118|2|16593|
|12|4|1655|13|1286|
|12|5|30506|64|690|
|12|6|545410|268|268|

No counterexample occurs. The same search with n=13 and k=3 finds the witness in Section 1.

### All other cell-size lists

The [Python certificate](../sims/subcubic-equitable-mixed-agent10.py) enumerates every nondecreasing list of at least two non-singleton cell sizes with sum <=n, except all-size-two lists covered above. Its remaining n minus the sum vertices are singletons.

For each list, enumerate every intercell degree pair r,c with a*r=b*c for cell sizes a,b, satisfying 0<=r<=min(b,remaining degree at a) and 0<=c<=min(a,remaining degree at b). Then enumerate internal degrees with total degree <=3. Any non-singleton cell of size >=4 must have a nonempty intercell block to be connected, and any cell in a connected graph with more than one cell must have external degree at least one, so internal degrees need not exceed two. Internal parity is checked. These are exhaustive signatures. Singleton attachments are empty/full and at most one non-singleton cell per singleton, with remaining singleton degree 3-a for attachment to size a (a=2 or 3). Enumerate multiplicities and all labelled singleton graphs under those caps. Exclude disconnected quotients. The same bounded-kernel modular elimination on C (now bounds are cell sizes and 1) gives all positive aggregates, since every residual is bounded by the cell size times four, less than 10007. If no positive aggregate, no realization has positive weight.

For an aggregate-positive signature, enumerate every skeleton realization up to the following safe relabelling normalizations. In each component of the non-singleton quotient choose a rooted spanning tree. Normalize the internal graph at the root: degree zero is empty, degree one is a unique matching up to isomorphism, and degree two is a union of cycles whose unordered lengths determine its isomorphism type. For every tree block, keep all biregular matrices whose child-vertex neighborhoods in the fixed parent labels are in nondecreasing order; any realization can be put in this form by choosing child labels recursively. This is compatible with root normalization. Enumerate every labelled regular internal graph at every non-root (matchings recursively, or cycles containing the smallest remaining vertex recursively), and every labelled biregular matrix on non-tree blocks via all row-neighborhood choices with exact remaining-degree tests. These block choices are independent and exhaust all skeletons up to within-cell relabelling.

For each skeleton, let B=I+A_skeleton. A ternary vector x on its vertices has compatible layer sums if (Bx)_v is constant on each non-singleton cell. Enumerate all such x via the homogeneous difference matrix with rows B_v-B_first(cell), using the same exact modular bounded-kernel enumeration, and retain their layer-sum vectors. These sets characterize precisely the sums liftable in that skeleton regardless of singleton attachments: the singleton contributions to each vertex in a cell are equal, and the aggregate equations imply the common individual row value is zero. If all skeleton feasibility sets agree, no singleton extension distinguishes d-balancedness. Otherwise check each actual full realization for connectivity, and whether its feasible sums intersect the positive aggregate set. Report a counterexample iff two connected realizations differ.

Run `python3 subcubic-equitable-mixed-agent10.py 10 12`. The summary counters (some positive-quotient signatures permit early skipping of all remaining extensions when realization feasibility is identical) are:

| n | skeleton signatures | connected quotient extensions inspected | aggregate-positive extensions inspected | normalized skeleton realizations generated |
|---:|---:|---:|---:|---:|
|10|919|364|12|20|
|11|1565|757|0|0|
|12|11737|8965|68|120|

No counterexample occurs. Hence the lower bound is exhaustive, and the explicit order-13 witness attains it.

The theorem is specific to general equitable partitions with a maximum-degree-three cap. The previously proved matching-cover model excludes singleton cells and requires only matching/empty independent blocks; its sharp subcubic minimum remains 18. Bipartite sharp order in the general equitable model is a separate question.
