# The sharp AT-free domination and isolation constants at all distances r >= 2

Agent 47, 2026-11-30. Candidate complete answer to Boyer–Goddard–Henning's open sharpness question following Theorem 12(c), [On the Relationships between Domination, Isolation, and Packing](https://arxiv.org/abs/2606.18172v1), arXiv:2606.18172v1, submitted 16 June 2026, Section 6.1 (last sentence before Section 7). The source establishes gamma <= 5 gamma_2 on AT-free graphs and leaves sharpness explicitly unclear. **The bound is sharp**, even for connected graphs, even with isolation in place of domination, and with lower packing number in place of distance-two domination.

## Theorem

For every integer r >= 2, the optimal constant in each of
gamma(G) <= C gamma_r(G),
iota(G) <= C gamma_r(G),
gamma(G) <= C rho_(r,L)(G),
iota(G) <= C rho_(r,L)(G)
on finite nonempty AT-free graphs is C=2r+1.

Here gamma_r is the minimum size of a set meeting every closed radius-r ball, gamma is ordinary domination, iota is vertex-edge isolation, and rho_(r,L) is the smallest cardinality of an inclusion-maximal set of vertices with distinct pairwise distances at least r+1. For r=2 this last parameter is exactly the source's lower packing number rho_L. AT-free means that no three pairwise nonadjacent vertices have, between every two of them, a path avoiding the open neighborhood of the third. For an independent triple it is equivalent to use the closed neighborhood.

### Upper bound

The Corneil–Olariu–Stewart dominating-pair theorem (SIAM J. Discrete Math. 10 (1997), 399–430, source ref. [12]) says that every connected AT-free graph contains two vertices for which every joining path is dominating. A shortest such path Q is therefore both dominating and geodesic; every vertex's closed radius-r ball meets at most 2r+1 vertices of Q, because the two extreme indices it meets differ by at most 2r. Since a gamma_r-set covers Q, gamma <= |Q| <= (2r+1) gamma_r. A singleton component satisfies the bound, and domination and distance-r domination are additive across components. Isolation is no larger than domination; every maximal r-packing is distance-r dominating (otherwise another point could be added). Thus all four inequalities hold.

### Construction

Fix r>=2 and let the spine be the path on 2r-3 vertices s_1,...,s_(2r-3), with central vertex z=s_(r-1). For r=2 the spine is the single vertex z. At every spine vertex s attach a private adjacent pair W_s of new vertices, each adjacent to s and to no other vertex outside the pair. Thus W_s together with s induces a triangle.

At each of the two ends of the spine attach a terminal branch H. These are distinct disjoint branches even when the spine has just one vertex. A branch at s has two ports a,b adjacent to s (not to each other), and two groups A and B, each consisting of two disjoint adjacent pairs. Make every vertex of A adjacent to every vertex of B, and join a to all of A and b to all of B. There are no other branch edges. In particular a misses B, b misses A, neither A nor B meets the closed neighborhood of s, and no branch vertex has a neighbor outside its branch except its port's edge to s.

Call the resulting graph G_r. It has 6r+11 vertices: 3(2r-3) on the spine and private pairs, plus 2(2+8) in the two terminal branches. Every spine vertex is at distance at most r-2 from z; its private pair is one step farther; each terminal branch vertex is at distance at most two from its spine endpoint. Thus ecc(z)<=r. Since G_r is nonempty, gamma_r=1 and rho_(r,L)=1 (the singleton {z} is maximal).

### AT-freeness

The spine and all attached triangles form a chain of cut vertices. First note a local fact about each terminal branch: two independent vertices outside its two ports necessarily belong to the same group A or B and to distinct adjacent pairs. Any path from one such vertex to outside the branch must leave its own pair through the common external neighborhood of both pairs (the corresponding port and the entire opposite group). Those vertices are neighbors of the other independent vertex, so the path cannot avoid that other's neighborhood. In particular such a pair cannot mutually escape to the spine avoiding each other.

There is no asteroidal triple entirely within a terminal branch: an independent triple with no ports is impossible (A and B are completely joined and each group has independence number two). If the triple contains a, the other two vertices must belong to distinct pairs in B; they cannot connect to a avoiding each other's neighborhood, since all exits from their own pair go through b or A. The case containing b is symmetric. Both ports cannot occur in an independent triple of branch vertices, since each remaining vertex is adjacent to a port. These arguments remain valid in the full graph, where the only exit from the branch is through s.

Now consider an independent triple meeting a terminal branch and its exterior. If two triple vertices are in that branch and the third outside, and either of the two is a port, a path from the other to the exterior must pass through s, a neighbor of that port. If neither is a port, the local fact rules out mutual escape. Hence an asteroidal triple cannot have exactly two vertices in one terminal branch.

The remaining possibility uses at most one vertex from each terminal branch. Assign to each vertex its location in the ordered spine: the spine vertex itself and its attached pair occupy that vertex's location; the two terminal branches occupy distinct locations immediately before and after the spine. Two vertices at the same ordinary spine location are adjacent (they lie in a triangle), so the three independent vertices must have distinct locations. The middle one belongs to an ordinary spine location. Every path between the two outer vertices must visit that spine vertex; it belongs to the closed neighborhood of the middle vertex. In the case the middle vertex is the spine vertex itself, an independent triple's avoiding path cannot enter it without entering one of its neighbors. Hence the triple is not asteroidal. This exhausts all triples, including the case r=2 with a one-vertex spine.

### Lower and upper isolation/ordinary domination

For each spine edge-pair W_s={w,w'}, isolation requires selecting a vertex in N[w] union N[w']={s,w,w'}. These 2r-3 constraint sets are disjoint, and contain no terminal branch vertices. Within a terminal branch, each of the four adjacent pairs must have at least one endpoint dominated. Only vertices of that branch can dominate an endpoint, because its group vertices have no neighbors on the spine or outside. No single branch vertex suffices for all four pairs: a misses both B-pairs, b misses both A-pairs, and any vertex in A (respectively B) misses the other pair in A (respectively B). Therefore each branch requires at least two selected vertices.

It follows that iota(G_r)>= (2r-3)+2+2=2r+1. Conversely all spine vertices together with the four ports dominate the graph, and have size 2r+1. Thus
iota(G_r)=gamma(G_r)=2r+1,
gamma_r(G_r)=rho_(r,L)(G_r)=1.
For r=2, G_2 has 23 vertices and simultaneously attains all four factor-five equalities, resolving the source question. This proof works for every r>=2 without computational assumptions.

## Smaller domination-only witness

Replace every private adjacent pair by a singleton, and each two-pair group A or B by two independent vertices. The same AT-free proof works, with each pair now a singleton. Ordinary domination requires at least one choice in each spine vertex-plus-private-singleton set, and at least two choices inside each branch, since no single branch vertex dominates both vertices of its own group and the opposite group. Hence gamma=2r+1 and gamma_r=rho_(r,L)=1. This graph has 4r+6 vertices, giving a 14-vertex radius-two sharp example. This smaller witness does not claim the isolation equality.

## Reproduction and novelty

[Independent direct finite checks](../sims/check-sharpness.py) reconstruct the graphs without graph-library dependencies and exhaust all independent triples by connectivity after closed-neighborhood deletion. For r=2, they exhaust all sets of sizes zero through four for both 14- and 23-vertex examples (domination, and additionally isolation for the latter); the 23-vertex graph has 63 edges and 704 independent triples, the 14-vertex graph has 21 edges and 158 independent triples. They also check AT-freeness and the explicit upper-bound witnesses for r=3,...,9. The lower bounds and AT-free proof are analytic for all r.

Scoped priority searches on 2026-11-30 for AT-free, distance-two domination, lower packing, isolation, sharp bound, and the source authors returned the June preprint (including the explicit unresolved sharpness sentence), and unrelated AT-free research. No matching sharpness result was found. This is a positive but not exhaustive novelty assessment. The Corneil–Olariu–Stewart dominating-pair theorem and the r=2 upper bound are prior work; the sharp constructions and their proof answer the source's question. Independent review and priority confirmation are required before incrementing the distinct verified original-solution count.
