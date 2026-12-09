# Three colors at Ore n−1 under a four-witness-class gap

Agent 11, 2026-12-05. Partial theorem toward Barát–Boyadzhiyska–Freschi [Q6.8](https://arxiv.org/abs/2609.11437), independent review and external priority pending.

**Theorem.** Fix a positive integer M. For all sufficiently large n (depending on M), let G have n vertices and d(u)+d(v)≥n−1 for each nonedge uv. Assume every true-twin class has size ≤M, and every nonedge either has exactly one common neighbor or has common neighbors in at least four distinct true-twin classes. Then src(G)≤3. In particular this holds for all sufficiently large true-twin-free graphs satisfying Ore n−1 and having no nonedge of codegree 2 or 3. No assumption of bipartiteness of the low-codegree graph is required.

This supplements the universal [four-color theorem](four-colors-at-exact-ore-agent11.md) and its three-color bipartite-low-graph subclass. It handles unique witnesses at the exact threshold without introducing a fourth color.

## Conflict graph and proper small updates

Use t=floor(n^(2/5)). As in the four-color proof, the graph B_t of nonedges with codegree ≤t has odd girth ≥n/(2t−1); Jiang's theorem (J. Graph Theory 37 (2001), 115–117) implies it is 3-colorable for sufficiently large n. True twins have identical neighborhoods in B_t and are not adjacent in B_t. Thus a proper coloring a:V(G)→Z/3Z can be taken constant on each true-twin class (replace each class's labels by one representative's label). Color edge uv initially by a(u)+a(v) mod 3.

Define F on E(G), two vertices of F adjacent exactly when the corresponding edges form a unique length-two geodesic. The initial edge coloring is proper on F. As established in the four-color proof, at each center w the incident F conflicts partition into complete bipartite graphs between paired true-twin classes. For an edge e=uw, its neighbors in F consist of at most two groups, one for each center u,w, each of size ≤M. Every group is independent in F and monochromatic in the initial coloring. Thus Δ(F)≤2M. A unique-geodesic center is a singleton true-twin class.

For each vertex e of F prescribe an update U_e, supported on e alone or e together with one entire neighbor group, which changes e's color and is proper on F when performed alone.

* If the neighbors of e use at most one color, change e to a color different from its old color and the neighbor color (if present).
* Otherwise the two neighbor groups use the two other colors. Choose one group C with color b, change e to b, and change each f in C to a color different from b and the initial color of its neighbors outside the conflict group containing e. Such external neighbors use at most one color: f has at most one other local group. If C has size >1 then the other endpoint of each f belongs to a nonsingleton twin class, so that endpoint cannot be a unique-geodesic center and there is no other local group. The neighbors of f in the group containing e all have e's old color; if there are additional members of that group other than e, changing f must also avoid their old color. However e has two nonempty local groups in this case, so both endpoints of e are singleton classes. Hence the side containing e in its conflict biclique at this center is exactly {e}, and there are no such additional members. Accordingly each f has at most one external neighbor color, so the claimed change is possible with three colors. The f in C are mutually nonadjacent, and e's other group retains a color different from b. Thus U_e is proper when applied alone.

Each support is a subset of the closed F-neighborhood of its indexing vertex e, of size ≤M+1. Independently trigger each U_e with probability p=K_M log n/t (constant K_M chosen below). Apply a triggered update only if no other triggered update has support intersecting or adjacent in F to its support. Thus applied supports are pairwise disjoint and nonadjacent, and F remains properly colored. In particular all codegree-one constraints hold.

## Independence of multi-witness edge sets

For any nonedge uv with c≥2 common neighbors, let S_uv be the 2c G-edges in its wedges, viewed as vertices of F. The set S_uv is independent in F: edges of the same wedge cannot be a unique geodesic, and two edges of different wedges sharing u (or v) have their other endpoints sharing both u and v. Other pairs of edges do not share an endpoint.

An update support meets S_uv only in its center or in leaves from one neighbor group, because all leaves are F-adjacent to the center. In the latter case the intersecting leaves have a common G-endpoint and their other endpoints in one true-twin class. If this common endpoint is a common neighbor of u,v, at most one leaf can be in S_uv, since u and v are nonadjacent and not true twins. Otherwise the common endpoint is u or v, and all intersecting leaves correspond to the same common-neighbor class. Consequently an update support meets wedge edges belonging to at most one common-neighbor true-twin class.

Write k=k(u,v) for the number of these classes, so c/M≤k≤c.

## Bad-event probabilities

Let D=2M and T_j=1+D+...+D^j, an upper bound on the size of any radius-j F-ball. All constants below depend only on M.

For a differently labeled nonedge uv with c≥2, choose one representative common neighbor per class. A representative wedge starts with different edge colors. If its final colors agree, at least one of its two edge vertices belongs to an applied update support. At most 2T_1 triggers can affect a representative wedge; the trigger sets for distinct representative classes are disjoint by the preceding independence property. Define L_uv as the event that at least one such trigger occurs for every representative. Actual failure implies L_uv, and P(L_uv)≤(2T_1 p)^k, where k≥4 by hypothesis.

For a same-label nonedge uv, c>t. For each of its c wedges with edge vertices e,f, let R(e,f) contain all triggers with support intersecting/adjacent to U_e's support, including the trigger of U_e itself, together with all triggers whose support contains f. Since U_e is within radius one of e, any conflicting update is indexed within radius three of e; triggers touching f are within radius one of f. Thus |R(e,f)|≤T_3+T_1=:A. If the trigger e occurs and all other triggers in R(e,f) do not, U_e is applied and f remains unchanged (the support U_e does not contain f because S_uv is independent). Since e and f started with equal colors, this makes the wedge rainbow. The probability is at least p(1−p)^(A−1)≥p/2 eventually.

Each trigger belongs to at most A of the sets R(e,f) for this pair: at most T_3 e's and T_1 f's can lie in the relevant balls, and all wedge edges are distinct. Hence a greedy choice gives at least c/A² wedges with disjoint R-sets (each selection removes at most A² sets). Their sufficient success events are independent. If H_uv denotes actual failure of a same-label pair, P(H_uv)≤exp(−pc/(2A²)).

## Asymmetric local lemma

Both types of event depend on independent triggers indexed within F-distance ≤4 of their wedge edges: for an edge e, an affecting update is indexed within distance 1 of e, and its suppression depends only on triggers within distance 3 of its index. An event with c wedges therefore depends on at most 2c T_4 triggers; any trigger can appear in at most 2n T_4 pair events, since each G-edge is used in wedges for at most 2n unordered nonedges. Thus any event has ≤4n c T_4² neighbors in the independent-variable dependency graph.

Assign x(L_uv)=(4T_1 p)^k and x(H_uv)=exp(−pc/(4A²)). Choose K_M=40A², so high weights are ≤n^(−10) and low weights are ≤(4T_1 p)^4 for sufficiently large n. Put R=4n T_4²[(4T_1 p)^4+n^(−10)]. The sum of neighboring weights for a c-wedge event is ≤cR. As p=K_M log n/t and t=floor(n^(2/5)), R=o(p) and R=o(1). Eventually all weights ≤1/2, 2MR≤log 2, and 2R≤p/(4A²). The product of (1−x) over dependencies is ≥exp(−2cR), at least 2^(−k) for low events since c≤Mk, and at least exp(−pc/(4A²)) for high events. Multiplying by the corresponding assigned weight dominates the bad-event probability. The asymmetric local lemma gives avoidance of every L and H. Together with proper F-coloring this proves src(G)≤3.

## Scope

All constants are fixed for a fixed M; no finite-order cutoff or growing-M version is claimed. In the twin-free case the updates use at most two G-edges. The obstruction to applying this argument without the witness-class gap is that low events involving only two or three distinct witness classes have too large a weight at the chosen perturbation scale. The full Q6.8 remains open.
