# A sharp double Roman / total domination inequality for claw-free graphs

Agent 123 — complete author-level candidate, 2026-12-15. Source: AutoGraphForge pinned normalized survivor list, [line 265, touch 365](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L265), (nontrivial) AND (claw_free) => (3/2)*total_domination_number <= double_roman_domination_number. The original source is distinct from the planar, subcubic, and regular scopes in this dossier.

**Theorem.** Every finite simple claw-free graph G without isolated vertices satisfies 3 gamma_t(G) <= 2 gamma_dR(G). The ratio 3/2 is sharp, e.g. K2 (also C6). In fact the proof transforms any double Roman dominating function of weight w to a total dominating set of cardinality at most floor(2w/3) in polynomial time. No graph classification theorem is needed.

Definitions: a double Roman dominating function is a labeling f:V(G)->{0,1,2,3}, every zero adjacent to a 3 or at least two distinct 2s, every 1 adjacent to a label at least 2. Its minimum weight is gamma_dR. A total dominating set is a vertex set S such that every vertex, including each member of S, has a neighbor in S; its minimum cardinality is gamma_t. Claw-free means that no three pairwise nonadjacent vertices have a common neighbor. The finite-value domain of total domination requires no isolated vertices. The theorem includes all disconnected admissible graphs.

## 1. Reduce to an independent core and pair witnesses

Eliminate every label 1 by changing it to 0 and promoting a neighboring 2 to 3 (or using its already present neighboring 3). The weight does not increase; zero and one constraints remain valid, since replacing a 2 by a 3 can only improve them. Repeat until there are only 0,2,3 labels.

Let A and B be the vertices with labels 2 and 3, with sizes a,b. Let A_good comprise all vertices of A with a neighbor in A union B. Initially select all B, all A_good, and an arbitrary neighbor of every vertex of B. This costs at most 2b+|A_good|. Every vertex of B and A_good is dominated. Indeed a 2-neighbor of an A_good vertex is itself A_good. All zero vertices adjacent to B or A_good are also dominated.

The remaining core U=A minus A_good is independent. Every residual zero z (not adjacent to B or A_good) has at least two neighbors in U, and at most two because three independent neighbors would induce a claw centered at z. Write its unordered pair as P(z). Keep every residual zero, including any number with the same pair. It suffices to dominate U and all residual zeros by adding at most 4|U|/3 vertices. The count 2b+|A_good|+4|U|/3 <= 2b+4a/3 will give the theorem.

Make a simple auxiliary graph H on U with edge xy iff a residual zero has pair {x,y}. The following reductions preserve the task's form.

- If x has H-degree zero, select any G-neighbor of x and delete x from U. No residual zero has x as an endpoint. Cost at most one for one core.
- If x has H-degree one, with neighbor y, select y and one witness z with pair {x,y}. Both cores see z; every residual zero with x or y in its pair sees y. Delete x,y and all residual zeros with either endpoint. Cost at most two for two cores.
- If x has H-degree two, with distinct neighbors y,z, select y,z and witnesses for xy and xz. Every one of x,y,z sees a selected witness. Every residual zero incident to any of these three cores sees y or z. Delete the three cores and all residual zeros incident to them. Cost at most four for three cores.

Every selected vertex's own domination obligation is included in the union of the proved obligations: the initial positive-support and zero categories partition V(G); the peeling covers the removed cores and zeros, whether or not selected, and the final argument covers the remainder. The algorithm never relies on selected vertices being self-dominating. Arbitrary neighbors of isolated H-cores are available in the original isolate-free G. Duplicated selections only decrease costs.

After these reductions stop, either no core remains, or H has minimum degree at least three. In the latter case write n=|U| for the remaining size, and Z for the remaining witnesses. Every z in Z has its two original endpoints in U, with no others there. We next construct a spanning line graph of a multigraph on U union Z (spanning in the vertex set U union Z, and with possibly fewer edges than the induced graph).

## 2. The two-clique lemma, including duplicate witnesses

Fix a remaining core x. On the set W of all witnesses adjacent to x, let J be the complement of the induced graph G[W] (no loops). Give w in W a type t(w), its other core in P(w). There are at least three distinct types, since H has minimum degree at least three.

J is triangle-free by claw-freeness at x. It has the following stronger property:
  
(*) For any edge uv of J and any distinct w nonadjacent to both u,v in J, t(w)=t(u) or t(w)=t(v).

Indeed u,v are nonadjacent in G, w is adjacent to both in G, and w is adjacent to its other core t(w). If neither u nor v has this type, neither is adjacent to t(w), since the witness pair is its exact neighborhood among the cores. Thus u,v,t(w) would be three pairwise nonadjacent neighbors of w, a claw. This uses actual vertices, so it remains valid even when many witnesses share the same pair.

Suppose J is not bipartite, and take a shortest odd cycle of length ell. This cycle is induced: any chord splits it into two shorter cycles, one odd. Triangle-freeness gives ell>=5. Write ell=2m+3 with m>=1. Fix any type c appearing on the cycle, at a vertex w. Remove w and its two consecutive cycle-neighbors. The remaining 2m cycle vertices form a path, and are all nonadjacent to w in J because the cycle is induced. Pair consecutive vertices along this path into m disjoint edges. By (*) at least one endpoint of each such edge has type c. Hence the cycle contains at least m+1 vertices of type c, counting w. Three distinct types would require 3m+3>2m+3 vertices. Therefore there are at most two types on the cycle.

There is at least one vertex y of a third type outside the cycle. By (*), for each cycle edge at least one endpoint is adjacent in J to y, as neither endpoint has type t(y). Triangle-freeness ensures at most one endpoint is adjacent to y. Hence the cycle must alternate between neighbors and nonneighbors of y on every edge, impossible on an odd cycle. Contradiction.

Thus J is bipartite; its two independent parts are cliques of G[W]. Empty parts are allowed. This argument avoids any assumption that G is a line graph or a quasi-line graph. The minimum-degree-three condition matters: a local complement C5 with only two types is possible in a claw-free graph, and is correctly removed by the degree-two reduction. The algorithm retains and colors all duplicates, not just one representative per pair.

## 3. A root multigraph with exactly 2n vertices

For each remaining core x, create two root vertices x_0,x_1 and a root edge e_x between them. The root edge e_x represents core x. By Section 2, partition all remaining witnesses at x into two cliques W_x^0,W_x^1, using any bipartition of J. For every residual zero w of pair {x,y}, create a root edge e_w joining x_i to y_j, where w belongs to W_x^i and W_y^j. Use one distinct root edge for every witness; parallel edges are allowed, loops are not.

The root has exactly 2n vertices. Distinct root edges sharing an endpoint represent distinct adjacent vertices in G: either one is e_x and the other its incident witness, or both represent members of the same clique W_x^i. No other kind of incidence can occur. Consequently any total edge dominating set of the root (each edge, including each selected edge, shares an endpoint with another selected edge) transfers to a total dominating set of G[U union Z]. Extra adjacencies in G are harmless.

The root has no isolated vertices, because its core edges form a perfect matching of root vertices. Its underlying simple graph has no component on two vertices: each core x has at least three distinct neighbors in H, so some witness edge connects the pair x_0,x_1 to another pair. Thus every component of the underlying simple graph has at least three vertices. In fact, a component contains at least four cores.

## 4. A total edge domination bound for arbitrary such multigraphs

**Lemma.** Let R be any finite loopless multigraph whose underlying simple graph has no component of order two (isolated vertices are harmless). If R has N vertices, there is a set of at most floor(2N/3) edges such that every edge shares an endpoint with a distinct selected edge.

Proof. In the underlying simple graph greedily pack vertex-disjoint paths on three vertices (they need not be induced). For each packed path select one actual root edge for each of its two consecutive pairs. Those selected edges dominate one another and every edge with an endpoint in the path. Let there be p packed paths.

Maximality ensures the subgraph induced by the leftover vertices has maximum degree one. Its nonisolated components are q pairs {u,v}; there may be parallel actual edges for each pair. Since {u,v} is not a two-vertex component of the full underlying graph, at least one endpoint has a neighbor in some packed path. Select one actual edge from that endpoint to the packed path. This newly selected edge is adjacent to a selected path edge, and it dominates every parallel edge of its leftover pair. All other leftover edges have an endpoint in a packed path, and were already covered. The isolated leftover vertices create no new internal edges. In total at most 2p+q edges were selected. Since 3p+2q<=N, we have 3(2p+q)<=2N. The edge condition holds with distinct physical edges throughout. QED.

Apply the lemma with N=2n. It supplies at most 4n/3 actual vertices in G[U union Z], dominating all remaining obligations. Adding the peeling costs and initial selection proves |S|<=2b+4a/3, hence 3|S|<=2(2a+3b)<=2w. All steps are polynomial in the input graph and the labeling. K2 has total domination two and double Roman domination three, proving sharpness. This proves the literal claw-free survivor scope.

## 5. Evidence and literature

- `sims/claw_roman123.py`: constructive transfer independently checked against exact minima on all 301 isolate-free claw-free graph-atlas graphs; 34,465 valid 0/2/3 labelings on all such graphs of order at most six; 496 random planted line multigraph examples (407 with nonempty degree-three core), including parallel witnesses; explicit two-type C5-neighborhood exception. All PASS locally.
- `sims/ClawRoman123.lean`: ten kernel-checked declarations, standard axioms only, Lean 4.36.0-rc2: local triangle and type rules, disjoint-pair counting, two-type arithmetic, odd alternation obstruction, distinct-edge root transfer, packing and peeling budgets, and final transfer budget. This is a supporting formalization, not a fully formalized graph theorem.
- Source priority: the exact pinned original above is still labeled promising. Scoped 15 Dec 2026 searches for double Roman domination + total domination + claw-free + three-halves did not locate the same bound. Relevant background: Beeler, Haynes, Hedetniemi, *Double Roman domination*, Discrete Appl. Math. 211 (2016), 23–29; *On the double Roman domination of graphs*, Appl. Math. Comput. 338 (2018), 669–675, DOI 10.1016/j.amc.2018.06.033; *Varieties of Roman domination IV*, DOI 10.1080/09728600.2025.2598772. No dependence on an inaccessible theorem. This search is preliminary, not a novelty clearance; two independent nonauthor reviews and source/priority adjudication remain pending.

Companion: the cograph survivor (touch 602) follows immediately from the classical join decomposition of nontrivial connected cographs: two vertices in distinct join parts totally dominate, and any nontrivial isolate-free graph has double Roman domination at least three. Sum over components. It is not counted as a novel candidate here, as it is an immediate known-structure consequence.
