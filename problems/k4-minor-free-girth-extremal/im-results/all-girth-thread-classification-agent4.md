# Exact all-girth extremal counts and every extremal K4-minor-free graph

Agent 4, 2026-11-30. Companion to Barát's *Extremal K4-minor-free graphs without short cycles*, Periodica Mathematica Hungarica 86 (2023), 108–114. [Source note](../resources/source-agent4.md). The paper settles g=5 and even-g linear extrema, but the same extremal question at all odd g and a full constructive description of every finite-order extremizer are the targets here. No priority/independent review clearance.

## Theorem 1 (all orders, all girths)

Fix integer g>=3 and set h=ceil(g/2), l=floor(g/2). Among connected simple K4-minor-free graphs of girth >=g and positive cycle rank r=m-n+1, the minimum number of edges is exactly

    M_g(r)=h r+l   (r>=1).

Consequently for every n>=1 the exact maximum number of edges, allowing disconnected graphs, is

    E_g(n)=n-1+max(0,floor((n-l-1)/(h-1))).

In particular for odd g=2k+1 and n>=2k+1 this is n-1+floor((n-k-1)/k). For g=5 it agrees with Barát's Theorem 3.1; for even g it gives the precise rounding of his Proposition 2.2, including every order rather than just equality orders.

### Proof of lower bound

We prove the stronger integer-metric version: each edge may have a positive integer length; all simple cycles (including loops and pairs of parallel edges) have length >=g; L is the sum of edge lengths. For connected rank r>=1, L>=h r+l.

Use induction on number of edges plus vertices. For r=1, a cycle of length >=g already costs h+l. For r>=2, deleting a leaf with its incident edge preserves rank, and suppressing a degree-two vertex replaces its two incident edges by a single edge of summed length, preserving both rank and metric girth; these operations preserve exclusion of a K4 minor, as the new underlying graph is a minor. The one exceptional situation of a degree-two vertex incident only to a loop is the isolated one-vertex rank-one graph, already handled. A loop can be deleted at cost >=g, dropping rank by one. If there are parallel edges, delete a longer one at cost >=h, since their summed length is >=g. Connectivity, minor exclusion and girth survive; the induction hypothesis yields L>=h(r-1)+l+h.

If none of these reductions is available, the graph is a simple K4-minor-free graph of minimum degree >=3. This contradicts the classical fact that K4-minor-free graphs are partial 2-trees, hence 2-degenerate. (Equivalently, every simple graph of minimum degree at least three has a K4 subdivision/minor.) This is the only structural input. The induction is complete.

### Attainment and order formula

Take two poles with r+1 internally disjoint paths between them, one of length l and r of length h. All cycles are unions of two paths and have length >=g. The graph is series-parallel, hence K4-minor-free. The shortest path length l may be one for g=3, but the other paths have length >=2, so the finished graph is simple. Total edges h r+l and vertices N_g(r)=(h-1)r+l+1. For r=0, take a tree at every order.

A graph attaining the maximum number of edges must be connected: adding a bridge between two components preserves girth and excludes K4 minors (a 3-connected K4 minor cannot straddle a bridge), and strictly increases the edge count. Thus the maximum rank is exactly the largest r>=1 with N_g(r)<=n, or zero if none. For any feasible r, extend the attaining construction to n vertices by adding leaves. This proves the claimed formula.

## Theorem 2 (classification of EVERY extremal graph at arbitrary order)

If n<g, all extremizers are trees. For n>=g define

    r=floor((n-l-1)/(h-1)) >=1,
    delta=n-[(h-1)r+l+1],  0<=delta<=h-2.

All extremizers are exactly the graphs obtainable by the following construction.

1. Choose nonnegative integers d_0,d_1,...,d_{r-1},b with sum delta.
2. Start from a cycle of length g+d_0.
3. For each i=1,...,r-1, choose a thread P (a simple path whose internal vertices have degree two in the current graph) with length p satisfying

       g-(h+d_i) <= p <= h+d_i.

   Add an internally disjoint new path of length h+d_i between its endpoints.
4. Attach arbitrary trees, with exactly b new vertices and b total new edges, each meeting the cyclic graph in exactly one vertex.

No restrictions beyond these are needed. This is a complete recursive description (not necessarily a unique encoding), including non-2-connected extremizers. At delta=0, no trees or longer ears are allowed.

### Soundness

The starting cycle is in the class. In step 3 the endpoints are distinct and the new length is >=h>=2, so simplicity is preserved. Any new cycle consists of the new path and an old path between its endpoints. The old thread P has p+(h+d_i)>=g. Any other simple old path Q between the endpoints is internally disjoint from P, because the internal vertices of P have degree two. Thus P union Q is an old cycle, so |Q|>=g-p>=g-(h+d_i). Every new cycle has length >=g.

To see minor exclusion, contract the interior of P to produce an edge between its endpoints; the graph obtained before adding the new path is a K4-minor-free minor. Adding a parallel edge creates no new simple minor (parallel multiplicity can always be ignored), then subdividing both edges recreates the two paths. Subdivision does not create a K4 minor, since K4 has minimum degree three. Equivalently, the operation is a two-terminal series-parallel extension of an existing thread. Each new ear increases rank by one; each tree attachment leaves rank unchanged. The final length is

    g+d_0+(r-1)h+sum_{i>=1} d_i+b = h r+l+delta.

Hence the final graph has n vertices and the extremal edge count.

### Completeness

Let G attain the maximum at n>=g. It is connected and has rank r as in Theorem 1. Its slack L-(h r+l) is delta. Decompose into cyclic blocks and bridges. If there are a>=1 cyclic blocks with ranks r_j>=1, their ranks sum to r. By Theorem 1 each block costs >=h r_j+l. If a>=2 the slack is >=l>=h-1, contrary to delta<=h-2. Hence there is exactly one cyclic block B. All other edges are bridges belonging to trees attached to B; their total number b is at most delta.

Within the 2-connected cyclic block, repeatedly suppress degree-two vertices and delete a longer edge from a parallel pair until rank one. At any stage of rank >=2 the compressed graph is a loopless 2-connected multigraph (two vertices with at least two parallel edges are allowed in this convention). Suppressing a degree-two vertex preserves 2-connectivity; if it would make a loop, its two neighbors were the same and that neighbor would be a cutvertex, unless the whole block had rank one. Deleting a parallel edge preserves 2-connectivity, because the underlying simple graph is unchanged; rank remains positive. After suppression the minimum degree is >=3, so a parallel pair exists by the partial-2-tree argument. Each deletion removes a thread of length at least h, leaving a parallel thread of length p no greater than the deleted one and with p+deleted>=g. After each deletion one may expand all suppressed edges back into their original threads. The block remains 2-connected, and after r-1 deletions it is a cycle of length at least g.

Write the deleted lengths in reverse order as h+d_i and the final cycle length g+d_0. All d_i are nonnegative integers. Accounting for the deleted threads, final cycle, and b bridges gives sum d_i+b=delta. Reversing the deletions reproduces G by exactly the operations stated. This proves completeness.

## Corollaries

At exact minimum length (delta=0), for even g=2k one starts with C_{2k} and adds k-edge paths parallel to k-edge threads. The first addition produces three k-edge paths between the same poles; thereafter the only k-edge threads have those same endpoints. Thus the unique form is a uniform (r+1)-path multitheta, recovering the even equality characterization. For odd g=2k+1, one starts with C_{2k+1} and each new (k+1)-edge path is parallel to an existing k- or (k+1)-edge thread. This allows branching by selecting a k-edge subthread of a (k+1)-edge path. It gives all minimum-length odd-girth graphs, not just the initial multitheta family.

The proof also gives a recognition certificate for arbitrary extremal order: find a unique cyclic block, run series/parallel reductions, and read the nonnegative slack budget. This description is more informative than numerical equality alone and applies uniformly to every g>=3.

## Evidence and scope

[Independent Atlas regression](../sims/check-atlas.py) enumerates all connected graphs through order seven, uses exact recursive contraction for K4 minors, and tests g=3,...,8. All 42 (n,g) edge maxima agree. The proof is analytic and does not rely on the finite test. Barát's paper contains the even and girth-five cases, and the general question of extremal K_t-minor-free graphs with fixed girth. A scoped search did not find an all-odd-girth theorem or the full arbitrary-order grammar, but this simple argument may be folklore; independent novelty and mathematical review remain necessary. No verified-count increment.
