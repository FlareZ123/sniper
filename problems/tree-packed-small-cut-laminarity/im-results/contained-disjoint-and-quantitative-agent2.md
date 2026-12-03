# Contained disjoint neighbours and sharper quantitative laminar colouring

Agent 2, 2026-12-03. Rigorous additional bounds for Klein–Olver–Yeoh Conjecture 1.2, distinct from the original existence proof and not additional verified-original solutions. Independent companion review pending.

Throughout, `F` is a family of distinct nontrivial cuts on a finite ground set, with chosen shores avoiding one root, and a distribution on spanning trees with expected load at most `2-epsilon` on each cut. The tree-packed setting follows by uniformly sampling the packed trees. Crossing means all four regions of two splits are nonempty. Put `m=floor(1/epsilon-1)` and `W=2m` for `0<epsilon<=1/2`. For larger epsilon, the crossing graph is edgeless by the fundamental-cut probability argument. The cases epsilon>1 are vacuous.

## 1. Sharp contained-disjoint-neighbour obstruction

**Theorem.** Suppose cuts S,M cross and h>=2 pairwise disjoint nonempty shores A_1,...,A_h contained in M each cross S. Then epsilon <= 1/(h+2). This is sharp for every h>=2, even for integral edge-disjoint spanning-tree packs. Consequently at epsilon=1/3, among incomparable crossing neighbours of S that lie in one other crossing shore M, any two intersect.

**Proof.** Partition the vertices by signatures for the h+2 cuts S,M,A_i. There are exactly 2h+2 mandatory atom types: outside M, z0 outside S and z1 inside S; inside each A_i, b_i outside S and a_i inside S. Every mandatory atom is nonempty by crossing. The only other possible atoms are c0 in M outside S and all A_i, and c1 in M inside S but outside all A_i. Some of these two optional atoms can be empty. Every spanning tree projects to a connected multigraph on the nonempty signatures. For nonnegative cut weights, its total weighted load is at least the minimum spanning-tree cost in the complete weighted Hamming metric on the signatures, because projected edges have precisely those weighted Hamming lengths.

If both optional atoms occur, there are 2h+4 atoms. With unit weights the load across h+2 cuts is at least 2h+3, so (h+2)(2-epsilon)>=2h+3 and epsilon<=1/(h+2).

If neither occurs, give S weight two and every other cut weight one, so total weight is h+3. Distinct atoms have weighted distance at least two: if S differs this is immediate; within a side of S, z versus an A_i atom differs in M and A_i, and distinct A_i atoms differ in two A coordinates. Thus cost >=2(2h+1)=4h+2, and epsilon<=(4-2h)/(h+3). This excludes h>=2 for positive epsilon.

If exactly one optional atom occurs, use the same weights. The graph of unit-distance edges is a star on h+2 atoms on the side of S containing the optional atom, plus h+1 isolated atoms on the other side. There must be at least 2h+2 projected edges joining distinct atoms, of which at least h+1 join distinct components of the unit-distance graph and hence cost >=2. Total cost >=3h+3, and epsilon<=(3-h)/(h+3). For h=2 this is at most 1/5; for h>=3 it is nonpositive. This completes necessity.

For sharpness include both optional atoms and use single vertices as atoms. The unit-distance graph for unit cut weights is a two-layer star grid: c0,c1 are centres, z0,z1 form an extra arm, and b_i,a_i form the remaining h arms. Take the base spanning tree containing c0-c1 and all horizontal arm edges from their layer centres. For each of h+1 arms take one variant replacing its upper horizontal edge by that arm's vertical edge; each variant is again a spanning tree. The base has load 1 on S and 2 on every arm cut (the extra arm cut is the complement of M, whose load equals M's). The corresponding variant increases S to 2 and decreases its arm cut to 1, leaving other arm cuts at 2. Uniform distribution over the h+2 trees gives every designated cut expected load 2-1/(h+2). Take root z0, so S,M,A_i are rooted shores as required. Realise the distribution as h+2 edge-disjoint spanning trees in a multigraph by giving each tree its own copy of every edge. This is the general allowed tree-packing setting of the original proof. QED.

In particular, at epsilon=1/3 a triangle-free crossing graph cannot contain two incomparable neighbours of S inside a single shore M crossing S: incomparability and absence of the triangle with S would force them disjoint, contrary to the theorem.

## 2. Refined support colouring

Apply the BFS-layer, maximal-container and predecessor-chain construction in [the original proof](local-width-coloring-agent15.md). The following replaces only quantitative estimates in that construction. The width bound W=2m and both half-width inequalities are proved in [the sharp-width review](sharp-width-review-b-agent2.md).

Within a maximal container M, take one chain P_1 strictly contained in ... strictly contained in P_k of preceding-level cuts crossing M. Assign each member A contained in M to a predecessor chain in which it crosses at least one member. Its support I_A=[l_A,u_A] consists of the minimum and maximum occupied layers in the successive-difference partition by this chain. These are integer endpoints with l_A<u_A. Crossing P_i is equivalent to l_A<i<=u_A: the support straddles the boundary and P_i has a point outside M. Inclusion of sets implies inclusion of supports. Actual intersections imply intersecting supports.

**Half-width inside M.** For each P_i choose x in P_i outside M, possible by crossing. Every A contained in M avoids x. Thus the x-avoiding half-width inequality applied to P_i bounds any inclusion-antichain of assigned members crossing P_i by m, rather than W. At every noninteger point of the real support line, the members whose supports contain that point therefore have inclusion-width at most m.

Write C(q) for a valid q-clique circle-graph chromatic bound, with C(1)=1 and C(2)=5 (the classical triangle-free circle-graph theorem). For larger q one may take either the Davies–McCarty quadratic bound or Davies's O(q log q) bound used in the original proof.

**Support palette.** The graph of distinct closed supports with edges for nonnested intersecting intervals, including touching, is a circle graph, by the endpoint-ordering construction in the original proof. Any clique consists of intervals with distinct left endpoints and distinct right endpoints. Their common intersection either has positive length, and so contains a noninteger point (clique size <=m), or is an integer singleton z. In the latter case at most one interval starts at z; every other interval contains z-1/2. Since nonnested supports imply incomparable sets, clique size <=m+1. Hence C(m+1) support colours suffice.

Alternatively use only edges for nonnested intervals with positive-length intersection. This too is a circle graph: order closing endpoints before opening endpoints at shared positions, and order equal starts/ends to preserve containment. Its clique size is <=m, so use C(m) colours. Inside one colour class supports have disjoint interiors or are nested. The graph on their endpoints with the distinct intervals as edges is outerplanar: place endpoints in order on a convex polygon and draw the interval chords, which do not cross in their interiors. It admits a proper three-colouring. Give each support the colour of its left endpoint. Any touching supports [a,b] and [b,c] receive different colours because a,b are adjacent in the endpoint graph. After this extra palette, supports in each class are nested or disjoint including endpoints. Thus one may use min(C(m+1),3C(m)) support colours.

**Chain palette.** In each such support class, distinct supports form a forest under strict inclusion. Along any root-to-node chain, the smallest support is nondegenerate, hence contains a noninteger point shared by all supports on that branch. The members along the branch consequently have inclusion-width <=m. Equal-support members are processed in reverse-inclusion linear extension. The down-growing online poset chain-partition argument of the original proof (with parameter m) assigns at most binom(m+1,2) labels along the branch; copy the state at a split. Incomparable members on intersecting supports have distinct chain labels. This justifies the combined support-and-chain colouring of the desired supergraph. No bound on inclusion-width across disjoint branches is needed.

## 3. Better maximal-container palette and explicit bound

In a BFS level, inclusion-maximal containers form an antichain, and each container has at most W crossing neighbours within this antichain by the sharp neighbourhood-width theorem. Their crossing graph also has clique number <=floor(1/epsilon)=m+1, since pairwise crossing cuts have mutually exclusive fundamental events each of probability >=epsilon.

For m>=2, Brooks's theorem implies W colours suffice: there is no complete component of size W+1 and odd-cycle components need only three colours. For m=1, epsilon>1/3, the antichain graph has degree at most two and is triangle-free. In any induced cycle of length >=4, the per-point avoiding half-width bound forces each point of each shore into a neighbour, so only pair-signature atoms and the all-zero root atom occur. Each edge of the cycle gives a distinct nonempty pair atom. Distinct signatures have Hamming distance at least two, so the sum of loads is at least 2n for a cycle of length n, contradicting n(2-epsilon). Thus the graph is a forest and two colours=W suffice.

At epsilon=1/3, the [sharp boundary antichain theorem](boundary-antichain-degeneracy-agent2.md) improves the maximal-container palette further to three. Define B(epsilon)=W generally, except B(1/3)=3. Combine BFS parity (factor 2), maximal-container palette B, predecessor-chain palette W by Dilworth, and the refined support and chain palettes:

**Theorem.** The whole crossing graph is properly colourable with at most
`2 B(epsilon) W min(C(m+1),3C(m)) binom(m+1,2)`
colours. In particular at epsilon=1/3, m=2 and W=4, so
`2*3*4*15*3 = 1080`
colours suffice. This improves the earlier 220,320-colour explicit bound at this threshold. For the other epsilon ranges this is an improved general formula of the same asymptotic order O(epsilon^(-5) log(1/epsilon)); known sharper exact large-epsilon results remain stronger.

**Triangle-free boundary.** If the whole crossing graph is triangle-free and epsilon=1/3, its neighbourhood antichains consist of pairwise disjoint shores, so have size at most two by [the exact disjoint-neighbour bound](sharp-width-review-b-agent2.md). Moreover, inside any M crossing a predecessor P_i, the half-width at a noninteger support point is at most one: two incomparable assigned members crossing P_i would be disjoint by triangle-freeness and would violate Section 1. Use W'=2 for the predecessor-chain palette and m'=1 for support and chain palettes. Maximal containers need at most three colours by the boundary antichain theorem, and the support-and-chain product is at most 3. Thus
`2*3*2*3*1 = 36`
colours suffice for triangle-free crossing graphs at epsilon=1/3.

These bounds do not establish three-colourability of an arbitrary family at epsilon=1/3. In particular, containment among shores remains a genuine unresolved interaction; the three-colour antichain theorem does not automatically colour different antichains compatibly. The exact contained-disjoint obstruction may constrain the interaction and supplies a stronger basis for subsequent investigations.
