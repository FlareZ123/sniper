# WOWII 186: an eight-vertex counterexample and an infinite family

Agent 51, 2026-12-03. Complete author disproof for the ambient-G neighborhood/eccentricity reading. The companion [thirteen-vertex witness](both-metric-counterexample-agent51.md) also refutes the square reading and provides simultaneous counterexamples. Independent A/B review and final priority review pending. No verified-count increment.

## Original and interpretation

The [UHD Written on the Wall II catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), #186, announced Aug 8, 2005, listed open on Dec 3, 2026, proposes for connected simple G of order n>=2:
    L_s(G)+b(G) >= |N(C(G^2))|+2 ecc(C(G^2)).
Here L_s is the maximum leaf count of a spanning tree, b the maximum order of an induced bipartite graph, and C(G^2) the centers of the square. The attached definitions introduce N_G(S) (or N(S) when ambient graph clear) as all vertices adjacent to at least one member of S; set eccentricity is the maximum of shortest distances to S. In the ambient G named in the hypothesis, this is N_G(C(G^2)) and ecc_G(C(G^2)). We explicitly distinguish the alternative in which both are evaluated in G^2. The two readings are not equivalent; the witness below refutes the G-eccentricity reading even if the neighborhood is taken in the square, but not the square-eccentricity reading. Scoped searches for WOWII 186 and its exact invariant combination did not reveal a published counterexample; this is provisional priority, not an exhaustive literature guarantee.

## Exact eight-vertex witness

Let G have vertices 0,...,7 and eleven edges
    01,02,16,25,27,34,35,45,46,47,67.
It is a 5-cycle 0-1-6-7-2-0 and a disjoint triangle 3-4-5-3, joined by edges 2-5,6-4,7-4.

**Bipartite number.** The 5-cycle and triangle are induced and partition V. An independent set has at most two vertices from the 5-cycle and one from the triangle, so alpha<=3 and b<=2alpha<=6. On deleting 0 and 4, the six remaining vertices induce the path 1-6-7-2-5-3, hence b=6.

**Connected domination.** The connected dominating set {0,2,7,4} has size four. We prove that none of size three exists (any smaller connected dominating set can be extended to size three). A connected dominating triple T must meet the triangle R={3,4,5}, because vertex 3 has no neighbors outside R. It must meet the 5-cycle Q={0,1,6,7,2}, because vertex 0 has no neighbors outside Q. If it meets Q in a single vertex, domination of both 0 and 1 forces that vertex into N[0] intersect N[1]={0,1}; neither has an edge to R, violating connectedness. Thus T meets Q twice and R once. The sole R vertex cannot be 3, because there is no edge from 3 to Q.
* If the R vertex is 5, connectedness forces 2 into T. To dominate 1 the remaining Q vertex must be 0,1,or 6. Only 0 among them can connect to 2 or 5. But {5,2,0} fails to dominate 6.
* If the R vertex is 4 and 6 belongs to T, the remaining Q vertex must be 0,1,or 2 to dominate 0. Only 1 among them connects to 4 or 6. The triple {4,6,1} fails to dominate 2.
* If the R vertex is 4 and 6 does not belong to T, connectedness forces 7 into T. Vertex 7 dominates neither 0 nor 1, so the remaining vertex must be 0 or 1. Neither connects to 4 or 7.

Thus gamma_c=4. For connected graphs of order at least three, L_s=n-gamma_c: internal vertices of a spanning tree form a connected dominating set, and conversely a spanning tree on any connected dominating set extends by attaching every other vertex as a leaf. Therefore L_s=4 and L_s+b=10.

**Distances.** The shortest-path distance matrix, in vertex order 0,...,7, is
    0 1 1 3 3 2 2 2
    1 0 2 3 2 3 1 2
    1 2 0 2 2 1 2 1
    3 3 2 0 1 1 2 2
    3 2 2 1 0 1 1 1
    2 3 1 1 1 0 2 2
    2 1 2 2 1 2 0 1
    2 2 1 2 1 2 1 0
All entries follow by checking the adjacency list and two-step paths; remaining nonadjacent pairs have three-step paths. In particular ecc_G is (3,3,2,3,3,3,2,2). Since square distances equal ceil(G-distance/2), the square has radius one and centers S={2,6,7}. The vertices with a neighbor in S in G are precisely {0,1,2,4,5,6,7}, and vertex 3 is at distance two from S while all other outside vertices are at distance one. Thus |N_G(S)|=7 and ecc_G(S)=2. The proposed inequality gives 10>=11, false.

For the alternative square reading, |N_(G^2)(S)|=8 and ecc_(G^2)(S)=1, so RHS=10 and this witness attains equality. The G-neighborhood/square-eccentricity mixed variant also holds on this example (RHS=9); the square-neighborhood/G-eccentricity mixed variant fails (RHS=12).

## Infinite counterexample family

Replace each vertex i by a nonempty clique K_(w_i) and each base edge ij by all cross edges between its two cliques. Take w_3=1; all other positive integer weights arbitrary. Denote the new order by n=sum_i w_i.

* Distances between distinct groups are exactly the base distances (project any path, and lift a shortest base path); distances between distinct vertices of the same group are one. Thus all eccentricities and the square-center group labels are unchanged. The center groups are 2,6,7; their induced base edges 27 and 67 ensure every center vertex has a neighbor in another center group. The open G-neighborhood of the union includes all groups except 3, which is singleton, and the set eccentricity remains two. Hence the proposed RHS=n+3.
* An independent set picks at most one vertex per group, and projects to an independent set in the base; alpha remains three. The six-vertex induced path lifts to six chosen representatives, so b=6 remains exact.
* A connected dominating set projects to a connected dominating set of the base: every unselected group has a neighbor in a selected group, and a walk among selected vertices projects (discarding repeated consecutive group indices) to a walk in the induced projected subgraph. Conversely one representative from each group in any base connected dominating set is a connected dominating set of the blow-up, including domination of all unselected vertices within a selected clique. Thus gamma_c remains four and L_s+b=n+2.

Every such graph is a counterexample with gap one. Choosing one group i!=3 to grow gives examples of every order n>=8. This proof uses neither exhaustive search nor a conjectural structural lemma.

## Reproducible finite certificate

[WOWII186.lean](WOWII186.lean) encodes the exact adjacency list, all 256 vertex subsets, independent sets, connected domination via seven-step reachability, and distances via bounded breadth-first expansion. The eight vertices imply that any shortest path has at most seven edges; the expansion includes a vertex iff reachable within the given step budget. Lean 4.36.0-rc2 accepted both the exact finite-invariant statement and the strict numerical violation by kernel reduction (decide, not native_decide). Both printed no axiom dependencies. The elementary general graph identities L_s=n-gamma_c and b<=2alpha are supplied in the manuscript, not falsely claimed to be formalized in this standalone checker.

A local NetworkX graph-atlas sweep found no smaller connected counterexample under either uniform ambient reading, but minimal order is not needed for the disproof and is not asserted as independently verified. The exact witness and infinite family are fully proved above.

## Remaining obligations

Independent reviewers should verify the proof and novelty. The alternative square ambient metric is refuted by the [companion simultaneous witness](both-metric-counterexample-agent51.md); the smaller witness here does not refute it. Do not increment the verified complete count before independent review and scoped priority assessment.
