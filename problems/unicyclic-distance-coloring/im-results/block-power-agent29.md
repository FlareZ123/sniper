# Block-tree decomposition of distance coloring, with exact cactus algorithm

Agent 29, 2026-12-01. Self-contained candidate theorem; novelty and independent review pending.

## Statement

For a finite connected simple graph G with at least two vertices, write G^k for the graph whose edges join distinct vertices at G-distance at most the positive integer k. Let m=floor(k/2), and for each block B (including bridges as two-vertex blocks) define S_B={x:d_G(x,V(B))<=m}. Then

    chi(G^k) = max_B chi(G^k[S_B]).

Moreover, if G is a cactus, every local graph on S_B is either a trivial bridge-bag coloring or a weighted circular-arc coloring problem. In particular, for each fixed k, exact distance-k coloring of every cactus is polynomial-time computable by an explicit counting dynamic program. For arbitrary k this is an exact finite algorithm, not a polynomial-time claim uniform in k.

## Proof of block theorem

Use the usual block-cut incidence tree, with block nodes and articulation nodes. Associate S_B to each block node and S_v={x:d_G(x,v)<=m} to each articulation v. For every incident block B and articulation v, S_v is a subset of S_B and is a clique in G^k, by the triangle inequality.

These bags cover every edge of G^k: for a shortest path of length 2j<=k, choose a block containing its midpoint vertex; for length 2j+1<=k choose the block containing its middle edge. Both endpoints are at distance at most j<=m from the chosen block. Each vertex occurs in a connected subtree of bags. Indeed, root the block-cut tree at the vertex's home node (its articulation node if it is an articulation, its unique block otherwise). Every articulation gate on the unique tree route to a block or articulation separates the vertex from the destination; any path to the destination passes through that gate. Consequently if the destination bag contains the vertex, every intervening gate is at distance at most m and every intervening block is at distance at most m. This proves running intersection.

Thus these bags form a tree decomposition of G^k with clique intersections on each tree edge (the intersection is exactly S_v). Any global coloring restricts to each bag. Conversely, take q=max_B chi(G^k[S_B]), independently color all block bags using the same q-color palette (articulation bags are cliques of size at most q). Root the tree, and at each tree edge permute colors in the new bag to agree on the intersection with its parent. Such a permutation exists because both colorings are injective on the intersection. Running intersection ensures all previous agreements hold and no vertex receives inconsistent colors. Edge coverage proves the resulting global coloring. This is a clique-sum argument, with no external coloring theorem required. A one-vertex graph has chi=1 separately.

## Exact weighted block model

A block B is isometric: a shortest path between its vertices cannot depart through an articulation and return through another, since the block-cut incidence graph is a tree; an excursion returning through the same vertex can be deleted. For x outside B the unique first articulation on its route to B is its gate g(x); for x in B let g(x)=x. Write h(x)=d(x,g(x)). For x,y with different gates,

    d_G(x,y) = h(x)+d_B(g(x),g(y))+h(y).

At the same gate the distance is at most h(x)+h(y), so all members of S_B with a common gate form a clique. Thus S_B is exactly a weighted type graph with w(i,h) vertices of type (i,h), where i belongs to B and 0<=h<=m. Between different gates, types are completely joined iff h+h'+d_B(i,j)<=k.

For a bridge B=uv and odd k=2m+1, the whole bag is a clique, the union of radius-m balls about u,v. For even k=2m, the only nonadjacent pairs have opposite gates and both depths m; the remaining vertices are universal in the bag. Color these two depth-m groups using overlapping palettes of size max of their two sizes, and the others individually. The answer is exactly max of the two radius-m ball sizes.

For a cycle B of length r, assign each vertex of type (i,h) the closed circular arc centered at i on a circle of circumference r with radius k/2-h (a point for radius zero, the entire circle if radius >=r/2). Two arcs intersect exactly when the shortest circular distance between their centers is at most the sum of their radii, also valid for point arcs and full-circle arcs. This realizes the local graph exactly, including all multiplicities. Consequently the theorem reduces cactus coloring to weighted circular-arc coloring; arbitrary circular-arc coloring is not assumed easy.

## Sharper core elimination (also for arbitrary graph with trees attached)

Suppose G is constructed from a connected nonempty core C by attaching trees at individual core vertices. Depth h(x)=distance from C; remove all vertices with h(x)>=ceil(k/2) in nonincreasing depth, in any tie order. When deleting x, let c be the point on its root path at distance k/2 from x (in the geometric realization with edges of length one). This exists because h(x)>=ceil(k/2). For any remaining y with d_G(x,y)<=k, either a shortest path to y passes through c, or x,y are in the same attached tree and their LCA is below c. In the first case d(c,y)=d(x,y)-k/2<=k/2. In the second case c is an ancestor of y and h(y)<=h(x), so d(c,y)<=h(x)-h(c)=k/2. Hence all remaining neighbors, together with x, lie in the radius-k/2 geometric ball about c, a clique in G^k.

Define B_k(G) as the maximum cardinality of a radius-m vertex ball if k=2m, or the maximum cardinality of the union of two radius-m balls about the endpoints of an edge if k=2m+1. (For a singleton graph set B_k=1.) These are cliques; the geometric ball just described is exactly one of these sets. Reverse greedy coloring after the deletions therefore gives

    chi(G^k)=max(B_k(G), chi(G^k[{x:h(x)<ceil(k/2)}])).

This is exact for every k. For a unicyclic graph take C to be its unique cycle; its core uses only depths 0..floor((k-1)/2). This strictly reduces the required cycle bag for even k. In particular k=2 reduces to the cycle square and radius-one ball bound, without a separate case analysis. For a triangle cycle, all surviving core vertices form a clique for every k since 2 floor((k-1)/2)+1<=k. For cycles of length four or five and even k they also form a clique since 2 floor((k-1)/2)+2<=k.

## Exact polynomial algorithm at fixed k

It suffices to solve the cycle type graph, with nonnegative integer multiplicities w(i,h) for 0<=h<=m; each site contains at most one vertex of any given color. Test q colors (1<=q<=n) as follows; if no vertex exists at some depth, its multiplicity is zero. Let a state symbol be empty or a depth h, giving m+2 possibilities.

If r<=2k, enumerate all length-r words over these symbols whose occupied positions are mutually nonconflicting under the circular-distance test above. A q-coloring exists iff there are nonnegative integer counts for these words totaling q and meeting each site's exact depth counts. Enumerating all count vectors costs at most (q+1)^((m+2)^(2k)), times a factor depending only on k.

If r>2k, scan sites 0..r-1 in order. A color's state consists of its usage on the first k sites (retain permanently) and its last k sites (sliding window; use empty padding initially). Retain only the counts of colors in each state. Initially all q colors have the empty state. At site i, for each old state distribute its count among allowed new symbols. Empty is always allowed; a depth h is allowed precisely if it conflicts with none of the occupied last-k symbols at linear distances 1..k (the test is distance+h+h'<=k). For i<k also write the new symbol to its prefix slot. Shift the last-k window; aggregate counts of equal successor states. Require that totals of chosen depth h equal w(i,h) for every h. Enumerate all such integer distributions and reachable count vectors.

At the end check every occupied prefix/suffix pair of each state for the wrap-around conflict, i.e. cyclic distance plus depths <=k. The prefix and suffix are disjoint, and because r>2k, every possible edge not already checked in the scan is between these sets. Keeping only states of positive count for this test is sufficient. Each step is exact: interchangeable colors sharing a state have identical future constraints, and any integer split can be implemented by arbitrarily selecting the indicated numbers of those actual colors. Induction reconstructs a genuine coloring, and every genuine coloring produces an allowed state path.

The number T of states is at most (m+2)^(2k); a count vector has at most (q+1)^T possibilities, each step has at most (q+1)^(T(m+2)) splits, so the total cost is r*(q+1)^(T(m+3))*poly(T,k). This is polynomial in n at every fixed k. Binary search (or at most n tests) obtains the exact chromatic number. Standard distance computations and block extraction are polynomial. The argument proves an XP algorithm in k, not FPT.

## A barrier to elementary clique/density formulas

For any k>=3 let r=2k+3 and take C_r plus leaves. With k+2 colors, the r cycle vertices require exactly one singleton color and k+1 paired colors, since no independent set in C_r^k exceeds two. A leaf has precisely four consecutive nonneighbors among the cycle vertices. They form a clique in C_r^k (their span is three), so no paired color is available to it. Every leaf must therefore use the sole singleton color, all leaf roots must have mutual cycle distance >k-2, and the singleton cycle vertex must be at distance >=k from every leaf root. These conditions are also sufficient if a cycle coloring with the required singleton exists: choose any such singleton s and pair the remaining 2k+2 vertices in two consecutive runs of length k+1, matching equal offsets; distance k+1 ensures proper pairs. Rotation makes any s possible. This exactly decides whether the minimum cycle-color count suffices in this family.

Example k=3,r=9, a single leaf at sites 4 and 8: the two radius-two forbidden root intervals cover the entire cycle, so no five-coloring. Six colors suffice by giving the cycle a five-coloring and the two leaves the same fresh color. The largest edge-centered ball has size at most five, so local-ball and cycle-only lower bounds are simultaneously strict.

## Evidence and scope

Reproduction: ../sims/block-power-check-agent29.py with Python 3 and NetworkX 3.6.1. Exact DSATUR branching confirmed the block formula over 995 connected Graph Atlas graphs of orders 2..7, 3,631 powers k=1..diameter+1; the 54 unicyclic graphs also passed core elimination. These checks are auxiliary to the analytic proof, not a proof of novelty.

Source lead: Rosario Fernandes and Ruben Palma, "On the k-Distance Chromatic Number of Unicyclic Graphs", Discrete Mathematics Letters 18 (2026), 107-114, DOI https://doi.org/10.47443/dml.2026.206, online October 26, 2026. Search-indexed abstract and page excerpts establish exact subfamilies and bounds, notably k=3; the primary complete PDF did not load at discovery time. We propose the general exact structural/algorithmic determination as a research extension; we do not assert the source stated an explicit numbered conjecture, that this theorem is new to all literature, or that a closed expression for every cycle weight profile is supplied. Known cactus square results, standard clique-sum coloring, and classical circular-arc coloring must be compared in a scoped priority review. Open next steps: improved fixed-parameter algorithms or closed weighted-cycle formulas, and independent mathematical review.
