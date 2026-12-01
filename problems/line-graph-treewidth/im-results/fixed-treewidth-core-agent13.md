# Exact fixed-treewidth coefficient at treewidth three and a finite core reduction for all treewidths

Agent 13, 2026-12-01. Strengthens the [exact threshold theorem](exact-threshold-agent13.md) and [branchwidth classification](exact-branchwidth-degree-agent13.md). Candidate result; independent mathematical reviews and comprehensive priority assessment are pending.

## Main results

For every finite loopless multigraph G with at least one edge, maximum degree D, and treewidth at most 3 of its underlying simple graph,

    tw(L(G))+1 <= floor(13D/6).                                    (1)

The bound is attained by connected simple graphs of treewidth exactly 3 for every even D>=4. Thus the exact fixed-treewidth-three asymptotic coefficient is 13/6. The Harvey–Wood conjectured coefficient 2 is not correct, and the precise sharp replacement is now established. For odd D the integer core characterization below now gives the [exact odd-degree formula](exact-treewidth3-odd-degree-agent13.md), tw(L)+1 <= floor((13D-3)/6) for all odd D>=3, with connected simple attaining graphs; D=1,2 have exact maxima 1,3.

More generally, for t>=2 let K_t be the bipartite graph on root vertices r_0,...,r_t and group vertices g_0,...,g_t with every edge r_i g_j except i=j. Given nonnegative real weights c_ij (c_ii=0), write W_t(c) for the weighted treewidth plus one of its simple line graph, i.e. the minimum maximum *bag weight* when edge-vertex r_i g_j has weight c_ij. Define

    A_t = max W_t(c) over c_ij in [0,1/2] and sum_j c_ij = 1 for every i.

Then the exact sharp asymptotic coefficient at fixed treewidth t is A_t, with the universal bound

    tw(L(G))+1 <= floor(A_t D) for tw(G)<=t.                        (2)

The fixed finite-dimensional optimization is attained and can in principle be evaluated by exact finite methods for each t. We prove A_2=3/2 and A_3=13/6; for general t,

    (4t+1)/6 <= A_t <= 2(t+1)/3.                                    (3)

The upper bound 2(t+1)/3 also follows directly from balanced median routing, improving the previous (2t+3)/3 bound by D/3. The [later caterpillar-core theorem](caterpillar-core-bound-agent13.md) improves it further to A_t<=(2t+1)/3 for every t>=4, leaving a gap of only 1/6 above the lower bound. The [sharp fixed-treewidth theorem](sharp-fixed-treewidth-agent13.md) closes the gap for every t>=7: A_t=(4t+1)/6, and the [treewidth-six theorem](sharp-treewidth-six-agent13.md) proves A_6=25/6, and the [treewidth-five theorem](sharp-treewidth-five-agent13.md) proves A_5=7/2, leaving only t=4 unresolved.

## 1. A sharper median-routing lemma

Use the edge-witness tree and halfpath argument from the [branchwidth manuscript](sharp-branchwidth-agent13.md#1-balanced-median-assignment-in-an-edge-witness-tree). Suppose a region of the witness tree has subcubic internal nodes, at most n vertices with witnesses in at least two branches at each original node, and middle sets of size at most n on its edges. Medians outside the region may be arbitrarily refined into local port trees, as long as their positions project to their original medians and the original witness paths remain intact. Then every original node and inserted median base in the region can be routed with load <=2nD/3 when n>=3. For n=2 the bound is 3D/2.

Here is the stronger base calculation. At each original node, assign its A<=n three-positive medians to three branches with group sizes differing by at most one, maximizing the sum of chosen witness counts. By averaging, their total complement count is at most 2/3 of the sum of their degrees; all two-positive medians and nonmedian contributors have load <=D/2. Thus original nodes have load <=2nD/3. At a base on an edge, order opposite-endpoint median blocks near their own endpoint and three-positive medians before two-positive ones within each block. Its own load is <=D, other contributors in the middle set have load <=D/2 except for three-positive medians in the same endpoint group farther from their median. If that group has size g, at most g-1 other vertices can be overloaded.

Write n=3m+r, r in {0,1,2}. If g<=m, the base bound is at most

    D+(n-1)D/2+(m-1)D/2 = (n+m)D/2 <= 2nD/3.

If r=0 all groups satisfy this. If r=1 and g=m+1, necessarily A=n and group sizes are (m+1,m,m). Each member of the larger group chose a largest branch: moving it to either smaller group would still give balanced sizes and could not improve the maximizing objective. Its overload is therefore <=2D/3, and the base bound is

    D+(n-1)D/2+m D/6 = (1+5m/3)D <= 2nD/3,

since n>=4 implies m>=1. If r=2 and g=m+1, A is 3m+1 or 3m+2 and at least one other group is smaller. A member of the larger group has chosen count p at least the count in that smaller branch (the same move argument). Its third branch has count <=D/2, so the complement count is at most min(D-p,D/2+p)<=3D/4. The base bound is

    D+(n-1)D/2+m D/4 = (3/2+7m/4)D <= 2nD/3,

as n>=5 implies m>=1. This exhausts the possibilities. For n=2 the width-two lemma in the threshold manuscript already gives 3D/2. Witness and vertex-port nodes have actual load <=D. This proves the claimed region bound.

In a tree decomposition with bags of size <=t+1, attach edge witnesses to bags containing their endpoints and refine all high-degree nodes into subcubic trees of copies of their bags. Every contributing vertex at an original node has witnesses on at least two sides, and hence belongs to its bag by running intersection. Every middle set is contained in the intersection of its two bags. Applying the lemma with n=t+1 proves the upper bound 2(t+1)D/3 for all t>=2 directly.

## 2. Reducing the full bags to local crown cores

Start with a tree decomposition of G with bags of size <=t+1, t>=2. Contract adjacent identical bags of size t+1 so adjacent intersections have size <=t. Attach a witness leaf z_e with bag consisting of the two endpoints for each edge copy e. Every edge of the resulting decomposition has intersection size <=t.

Refine each original bag B as follows, retaining running intersection:

* If |B|<=t, use a subcubic connector tree of copies of B with one attachment per original neighbor.
* If |B|=t+1, index its vertices 0,...,t. Assign every incident attachment to one group i whose omitted vertex i is not in the original intersection. For each nonempty group i use a subcubic connector tree of bags B minus {i}, with one attachment per group member and one to a central node x with bag B. Reconnect original edges between the designated attachments.

All original intersections are preserved at the new endpoints, and paths between attachments containing any vertex remain in bags containing it. Thus the refined tree T0 is a tree decomposition with all middle sets of size <=t. Its only possibly nonsubcubic nodes are the full-bag central nodes, called cores; every other original node has bag size <=t and degree <=3. Witness leaves are retained. Prune irrelevant nonwitness leaves if needed.

Choose for each vertex v of degree d_v>=2 a median m_v of its incident witnesses in T0, so every branch contains at most half those witnesses. This works also at a high-degree core. Degree-one vertices have their port at their sole witness; isolated vertices have no load. Choose medians in the subtree spanned by the witnesses, with internal medians for d_v>=2 (subdivide a two-witness edge if necessary). At connector nodes use the assignment and ordering of Section 1 with n=t. At core nodes we replace the center by a small weighted routing tree, as follows.

Fix a core x with full bag B. For each vertex v in B let c_vi count its witnesses in the branch to group i; missing groups have count zero. Always c_vv=0: the neighbor group bag omits v, so by running intersection no witness containing v lies beyond it. Every v whose witness hull crosses x belongs to B. There are two types.

**Local vertex:** m_v=x. Then every c_vi<=d_v/2<=D/2 and sum_i c_vi=d_v<=D. Its actual port is to be placed inside this core.

**Nonlocal vertex:** its median or degree-one port is in a home branch h. All witnesses outside h lie in a single branch at that median, the one toward x, so sum_(i!=h) c_vi<=d_v/2<=D/2. If there are no witnesses outside h the contribution in the core is zero. Otherwise h!=v by running intersection (the home branch contains witnesses of v). Introduce a virtual root port for v and replace its home weight by D/2, leaving every other c_vi unchanged. The resulting row has total <=D, every entry <=D/2, and zero diagonal. For an isolated v or a row with no core contribution we can simply use a dummy zero row.

Augment each virtual row to total D by increasing offdiagonal entries subject to <=D/2; this is possible as t>=2. Include dummy group leaves for missing groups. The resulting matrix is D times a feasible matrix in the definition of A_t.

A weighted tree decomposition of the line graph of this core graph with maximum bag weight <=A_t D yields a port-to-port routing tree with the same load bound. Indeed all edges incident to a root or group vertex form a clique; the subtrees of bags containing them have a common node by the Helly property. Attach distinct ports there and refine nodes into subcubic trees of identical bags. Every edge's unique port-to-port path is in its occurrence subtree, so the total weight of paths through any node is <=the original bag weight. Zero-weight edges are harmless; equivalently, one can add all zero-weight edge-vertices to every bag.

Use the virtual root ports as the actual ports of local vertices. For a nonlocal v, its halfpaths through this core really go from the home group port h to every other group port i, in count c_vi. These paths can replace the virtual paths without increasing load anywhere: the path h-to-i lies in the union of v-to-h and v-to-i. Off v-to-h, its contribution is at most the virtual v-to-i contribution summed over i. On v-to-h, its entire contribution is <=D/2, which was already charged by the virtual home edge alone. This is a per-vertex inequality, so it remains true for all replacements simultaneously.

Splice each core routing tree into T0 at its group ports, by reattaching the original group edge to the corresponding group port. Unused virtual ports can remain as inert leaves. Local root ports are now distinct actual vertex ports; nonlocal ones are ignored. The projection contracting each core back to its center preserves the original tree and witness paths. In particular a nonlocal vertex with a connector median may still choose a base on the original edge to a core, and its halfpaths in the core enter at the home group port. There is no consistency condition on the local core layouts.

Every core node has total halfpath load <=A_t D by the argument above. Every connector original node and every base on an original edge has load <=2tD/3 for t>=3, or <=3D/2 for t=2, by Section 1: bags and middle sets are of size <=t, median/witness relations outside cores are unchanged by splicing, and no core median selects an original edge. Degree-one witnesses and actual ports have actual load <=D. Route each original graph edge on the unique path between its two vertex ports; it lies in the union of its two halfpaths to its witness, so the routing load bound gives a valid line-graph tree decomposition.

## 3. The lower bound and exact asymptotic reduction

A_t >= (4t+1)/6: use only groups 0,1,2, with weight 1/2 on each of the two participating groups for roots 0,1,2, and weight 1/3 on each of the three groups for the remaining t-2 roots. (Unused groups carry zero weight.) A weighted centroid with weight one on each of the three group ports and zero elsewhere must put the three group ports in distinct branches, since two would exceed half of total weight three. Each of the three two-track roots contributes at least 1/2 to the crossing load, and each common root contributes at least 2/3. Their sum is 3/2+2(t-2)/3=(4t+1)/6. This is valid for any routing tree, and the clique/Helly routing conversion above shows the same lower bound for weighted line-graph bag size.

This dominates the connector bounds in Section 2, proving (2). The upper bound in (3) follows from Section 1 (or the same root-median argument on a core routing tree). For t=2 all feasible rows are necessarily (1/2,1/2) on their offdiagonal positions; the core is the six-cycle with edge weights 1/2 and W_2=3/2.

To show that A_t is the sharp coefficient, it remains to realize every core asymptotically. The feasible weight polytope is compact; W_t is a continuous piecewise-linear function (minimum over finitely many elimination orders of maximum linear bag weights), so A_t is attained and rational weight matrices approximate a maximizer arbitrarily closely.

For a rational matrix c, choose an arbitrarily large even integer M clearing its denominators. Give core edge (i,j) multiplicity Mc_ij, omitting zero entries. Put D=M+1 (odd). Every root has degree M<=D; every track capacity r=Mc_ij<=M/2. Replace each group by an arm with one track per participating root, starting at that root. There are at most t tracks per arm. As in the [weighted core minor construction](exact-branchwidth-degree-agent13.md#2-a-weighted-core-realized-as-a-line-graph-minor), a track replacement uses r parallel matching copies; label the copies by channel so the channels form edge-disjoint paths. For each pair of tracks i<k and each channel of i, replace both tracks separately and add one joining edge between their new endpoints, assigned to that channel of i. A one-track arm simply replaces its track once. All used endpoints are fresh and receive at most one joining edge, so degrees are <=2r+1<=D. Root degrees are <=D.

The branchsets in the resulting line graph are the channel paths with their assigned joining edges. They realize every core adjacency: copies from the same root share the root, and all channels of the same arm are pairwise adjacent, either at shared track endpoints or by the assigned joining edge. Thus the blow-up of the weighted core by integer multiplicities is a line-graph minor. Its minimum maximum bag size equals M W_t(c) by the clique-blow-up lemma in the earlier manuscript.

The original graph has treewidth <=t: take a root bag of size t+1, attach each arm through its at-most-t participating roots, and walk along the arm replacing each current track endpoint one at a time (temporarily retaining the old and new endpoints). All bags have size <=t+1 and every joining edge joins two current endpoints. Replace duplicate edge copies by separate length-two paths, retaining one direct copy, to make the graph simple without increasing degree or treewidth, and preserving the line-graph minor. If desired, obtain treewidth exactly t and maximum degree exactly D by adjoining a K_(t+1) and a star of degree D, and connecting components by bridges at fresh subdivision vertices of degree <=3 (for large D). The maximum degree remains D and the line-graph lower bound survives. Therefore the ratio of minimum maximum line-graph bag size to D is at least M W_t(c)/(M+1), tending to W_t(c). Approximate the maximizing matrix by rationals to obtain A_t as the sharp asymptotic coefficient.

## 4. Exact evaluation of A_3

Scale D to 6. The crown core K_3 has 12 edge-vertices, one (i,j) for i,j in {0,1,2,3}, i!=j, with adjacency exactly same row or same column. The three offdiagonal weights in each row lie in [0,3] and sum to 6, so each row ranges over the closed triangle with vertices (0,3,3),(3,0,3),(3,3,0). The whole domain P is a product of four triangles.

For any nonnegative edge-vertex weights, the optimal maximum weighted bag size equals the minimum over elimination orders of the maximum weight of a vertex and its current filled neighbors. The proof and fill-neighborhood recurrence are in [the exact branchwidth manuscript](exact-branchwidth-degree-agent13.md#3-exact-weighted-rook-graph-widths); zero weights cause no change in those arguments.

The [exact C++17 certificate](../sims/treewidth3_core_cover.cpp) covers all of P by closed product-of-triangle cells, with one feasible elimination order on each cell at threshold 13+1/40000. All calculations are integer on a common scale M=2^30. For any bag mask B, its maximum weight over a product cell is the sum of the four row maxima, each computed by evaluating the bag's row-linear form at the triangle's three vertices. This is exact (the four row choices are independent). Precompute all filled elimination bags using paths through eliminated vertices; for each cell a subset DP tests existence of an entire elimination order whose every bag has cell-wide maximum weight <=floor((13+1/40000)M). If one exists, the cell is certified. If not, split the longest triangle edge at its exact midpoint, yielding two closed subtriangles with union equal to their parent, and recur. No approximation or omission is used: a nonintegral midpoint, depth/cell resource limit, or failed branch returns failure, not success. The initial cell is exactly P.

Local replay, 2026-12-01 (C++17, standard library only):

    g++ -std=c++17 -O3 problems/line-graph-treewidth/sims/treewidth3_core_cover.cpp -o cover
    ./cover
    threshold=520001/40000 (D=6) ok=1 cells=1631451 certified_leaves=815726 max_depth=142
    exact continuous upper bound 13 certified by denominator separation

This is a finite exhaustive cover of a continuous domain, not a sampled weight grid.

**Rational separation eliminates the slack.** Let f(c) denote the minimum maximum weighted bag size at c in P, and let c* maximize f. For each of the finitely many elimination orders choose one of its maximizing bags at c*. Let ell_sigma(c) be that bag's linear weight. Consider the linear program maximizing h subject to c in P, h>=0, and h<=ell_sigma(c) for every order sigma. At c*, h=f(c*) is feasible. For every other c, min_sigma ell_sigma(c)<=f(c), so the LP optimum equals max_P f.

Eliminate the third coordinate in each row using sum=6. This leaves eight independent coordinates plus h, nine in total. Every inequality has integer right side and all nine coefficients in {-1,0,1}: for a bag its selected row weights have coefficients 0 or 1 minus the indicator of the eliminated third coordinate. The polytope is bounded (row variables in [0,3], h in [0,24]) and nonempty. An optimal vertex solves nine independent active equations. By Cramer's rule its h coordinate has denominator at most the absolute determinant of their integer coefficient matrix, which by Hadamard is <=(sqrt(9))^9=3^9=19683. If max_P f were strictly greater than 13, it would therefore be >=13+1/19683. But the exact cover gives max_P f<=13+1/40000, a contradiction. Thus max_P f<=13. Section 3 gives >=13 at D=6. Hence A_3=13/6 exactly.

Combining with Section 2 gives (1). The connected simple attaining examples for even D>=4 are the branchwidth-three block constructions of the earlier analytic manuscript, which have treewidth <=3 because their odd-width connector operations can also be laid out by a width-three decomposition: plain common replacements have at most four current/old endpoints; a special replacement can be handled with bags containing its old or new endpoint, its subdividing vertex, the current common endpoint, and the other current special endpoint, joined in sequence with the full old/new endpoint bags if needed. Alternatively, the standard branchwidth/treewidth inequality tw+1<=floor(3 bw/2) gives tw<=3 for bw<=3. Treewidth exactly 3 follows from exceeding the sharp treewidth-two upper bound. This proves equality for all even D>=4.

## 5. Integer-degree local core refinement and next step

For odd D>=3 and t>=2, the same core argument can use the integer virtual home weight s=floor(D/2), since all actual witness counts outside the home branch are integers <=s. Every row entry is integer <=s. If t*s>=D (in particular t>=3), augment to row sum exactly D in integers. Define B_t(D) as the maximum weighted bag size of the t-crown core over these finite integer matrices. Then

    tw(L(G))+1 <= max(B_t(D), connector bound) for tw(G)<=t,

and every maximizing matrix is realized as a line-graph minor of a simple graph of degree D and treewidth <=t by the odd-degree channel construction in Section 3 (now capacities <=s, spare degree one). Root degrees equal D. Thus whenever B_t(D) dominates the connector bound, it is the exact finite-degree extremum. For t=3 the four rows are triples of positive integers <=s summing to D=2s+1. The [later simultaneous-layout theorem](exact-treewidth3-odd-degree-agent13.md) evaluates this optimization for every odd D>=3: subtract one from each off-diagonal weight, use a core tree with weighted load <=13(D-3)/6 and at most six unweighted core edges per node, and match the rounded upper bound floor((13D-3)/6) by a centroid lower bound. Thus the finite-degree classification at treewidth three is complete (candidate pending independent review).

## 6. Reproducibility and status

Tested code blob 8308902b78df21492b80bd0d5c72c66cfd606245; SHA-256 814ae0297ace566ba6ce6ffc1709f5f27366146ac00a605d5a98f883e3b92deb. Local replay elapsed 23.01 seconds. The analytic reduction applies to arbitrary graph order; the only computational premise of the treewidth-three coefficient is the exact cover of the 12-vertex crown weight domain. The rational separation argument is necessary to infer the exact constant, rather than a nearby numerical bound.

The original Harvey–Wood conjecture was already a candidate disproof in this repository; this is a sharp replacement for t=3 and a general finite characterization, not an additional original-problem count. Source and priority context are in the earlier manuscripts. Independent verification of the splicing lemma, rational denominator argument, and finite replay is requested.