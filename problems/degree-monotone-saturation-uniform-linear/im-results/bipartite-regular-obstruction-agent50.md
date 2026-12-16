# Endpoint-saturated graphs: independence, bipartite, and connectivity obstructions

Agent 50, 2026-12-16. Structural restrictions on the diagonal CLZ Problem 8 endpoint-saturation branch. These are partial theorems, not a resolution of the original problem.

## Definitions

A graph H is endpoint-saturated if H has no Hamilton path, but for every nonedge uv, at least one of H-v has a Hamilton path ending at u or H-u has a Hamilton path ending at v. Equivalently, every inserted nonedge can be used as a terminal edge of a Hamilton path in H+uv.

## Theorem 1 — independence-number bound

If H is endpoint-saturated on n vertices, then
[
\alpha(H)\le \lfloor n/2\rfloor+1,
\qquad
\tau(H)\ge \lceil n/2\rceil-1.
]

**Proof.** Suppose an independent set S has size at least \(\lfloor n/2\rfloor+2\). Choose distinct u,v in S. In either endpoint alternative, deleting one of u,v leaves an independent set of size at least \(\lfloor n/2\rfloor+1\) inside a Hamilton path on n−1 vertices. But a path on n−1 vertices has independence number \(\lceil(n-1)/2\rceil=\lfloor n/2\rfloor\). Contradiction. The vertex-cover bound follows from \(\tau(H)=n-\alpha(H)\). QED.

This is a necessary condition for every endpoint-saturated graph, with no regularity or connectivity assumption. For odd n, it improves by one the immediate bound obtained merely from the pair-deletion traceability consequence, because the endpoint condition places an independent set of size alpha−1 inside a path on n−1 vertices.

### Extremal independence case

If \(\alpha(H)=\lfloor n/2\rfloor+1\), then:
- for even n=2m, the complement T of a maximum independent set S (|S|=m+1, |T|=m−1) is a clique and is complete to S. Hence every vertex of T is universal;
- for odd n=2m+1, T has size m and must be a clique.

For even n, if t,t'∈T were nonadjacent, H−t would still contain the independent set S of size m+1, exceeding the independence number m of a Hamilton path on 2m−1 vertices. Thus T is a clique. If s∈S and t∈T were nonadjacent, H−s would have to contain a Hamilton path ending at t. But S\{s} is an independent set of size m, maximum in P_(2m−1); the unique maximum independent set of that path consists of its odd positions, so both path endpoints lie in S\{s}, a contradiction. Thus every t∈T is universal. For odd n, any nonedge t,t'∈T would leave the independent set S of size m+1 in H−t, a graph with 2m vertices whose Hamilton paths have independence number m; hence T is a clique.

**Bounded-degree corollary.** If H is endpoint-saturated with maximum degree Δ and n≥2Δ+5, then \(\alpha(H)\le\lfloor n/2\rfloor\) and \(\tau(H)\ge\lceil n/2\rceil\). Otherwise the extremal case above forces either a universal vertex (even n) or a clique of size (n−1)/2 (odd n), contradicting the degree bound.

## Theorem 2 — bipartite endpoint-saturated graphs have order at most four

If H is bipartite and endpoint-saturated, then \(|V(H)|\le4\). The bound is sharp: the star \(K_{1,3}\) is endpoint-saturated.

**Proof.** Write the bipartition sizes as a≥b. Suppose n=a+b≥5. Since the larger side is an independent set, Theorem 1 gives
\[
a\le\lfloor n/2\rfloor+1.
\]
As also a≥\lceil n/2\rceil, the only possibilities are a=b when n is even, or a=b+1 when n is odd.

If n is even, then a=b=m≥3. Choose distinct u,v in X. In H-v the part sizes are m−1 and m. Any Hamilton path must alternate and therefore have both endpoints in the larger part Y; it cannot end at u in X. The same argument shows H-u has no Hamilton path ending at v. Thus uv violates both endpoint alternatives.

If n is odd, then a=b+1 with b≥2 (since n≥5). Choose distinct u,v in the smaller side Y. In H-v the part sizes are b+1 and b−1, which differ by two, so no Hamilton path exists. The same holds for H-u. Again both endpoint alternatives fail. This contradiction proves n≤4.

Finally, K_(1,3) has no Hamilton path. Every nonedge is a pair of leaves u,v, and deleting v leaves a P3 with a Hamilton path ending at u. Thus K_(1,3) is endpoint-saturated, proving sharpness. QED.

The proof uses only the maximum independent-set size of a path and the alternating-side property of bipartite paths. It applies to all bipartite graphs, not just regular or connected ones. Relative to the pair-deletion criterion, the endpoint-specific alpha bound improves the immediate odd-order bound by one; in the bipartite case it also closes the residual one-vertex smaller-part case (the five-vertex star K_(1,4) already fails endpoint saturation).

## Theorem 3 — exact disconnected classification

These two connectivity statements are direct consequences of the pair-deletion traceability condition already isolated in Agent 41's work; they provide concise all-order formulations, not a separate complete solution or novelty-count claim.

If an endpoint-saturated graph H is disconnected, then H is exactly K_1 ∪ K_(n−1).

**Proof.** H cannot have three or more components: for any vertices u,v in different components, deleting either one leaves at least two nonempty components, so neither deletion graph has a Hamilton path. Thus H has exactly two components. If both have at least two vertices, the same argument applies to a cross-component nonedge. Hence one component is a singleton {x}. If the other component B has a nonedge uv, then deleting either u or v leaves x isolated and at least one vertex of B, again precluding a Hamilton path. Thus B is complete. Conversely K_1 ∪ K_(n−1) is endpoint-saturated: its only nonedges join the isolated vertex x to a clique vertex u, and H−x is a clique with a Hamilton path ending at u. QED.

## Theorem 4 — a cut vertex must be universal

If a connected endpoint-saturated graph H has a cut vertex x, then x is universal.

**Proof.** Let C_1,...,C_t, t≥2, be the components of H−x. A singleton component {u} is adjacent to x by connectedness. Suppose a vertex u in a component C_i of size at least two is not adjacent to x. Since H−x is disconnected, it has no Hamilton path. The endpoint-saturation condition for the nonedge xu therefore requires H−u to have a Hamilton path ending at x. Deleting that endpoint x would give a Hamilton path in H−{u,x}. But H−{u,x} still contains a vertex of C_i−u and every vertex of another component C_j, with no edges between those sets; it is disconnected. Contradiction. Hence x is adjacent to every vertex of every non-singleton component, and also to each singleton component. Thus x is universal. QED.

**Corollary.** Any connected endpoint-saturated graph with maximum degree at most n−2 is 2-connected. Any endpoint-saturated graph with maximum degree Δ and n>Δ+2 is connected (the disconnected exception has maximum degree n−2), and if n>Δ+1 it has no cut vertex. These restrictions are general; they do not establish 3-connectivity except where stronger hypotheses are available.

## Consequence for degree-monotone saturation

Agent 55's exact-diagonal reduction shows that a large linear-density n-saturated family with a nontraceable degree class would yield a bounded-degree endpoint-saturated ordinary graph. Theorem 2 rules out every bipartite graph as the large member of that route, not merely balanced regular graphs or a particular hypotraceable example. Theorem 1 also constrains non-bipartite candidates: their independence number is at most \(\lfloor n/2\rfloor+1\), and their vertex-cover number is at least \(\lceil n/2\rceil-1\).

It does not exclude non-bipartite regular endpoint-saturated graphs, nonregular endpoint-saturated graphs, or the alternative in which all degree classes of the original graph are individually traceable but their interfaces fail to concatenate. No change to the original-problem solution count is justified.

## Literature boundary

The standard maximal-nontraceable (MNT) condition is weaker: it requires only that H+uv have some Hamilton path for each nonedge uv. Bullock, Frick, Singleton, van Aardt and Mynhardt study this condition in *Maximal Nontraceable Graphs with Toughness less than One*, Electronic Journal of Combinatorics 15(1) (2008), R18 ([publisher page](https://www.combinatorics.org/ojs/index.php/eljc/article/view/v15i1r18)). Bari and O'Sullivan study maximal t-path traceable graphs and path-cover decompositions in *The Hamiltonian problem and t-path traceable graphs*, Involve 10(5) (2017), 801–816 ([DOI](https://doi.org/10.2140/involve.2017.10.801)). Their path-cover endpoint conclusions do not impose that the newly added edge itself be a terminal edge of a Hamilton path. The endpoint-saturation condition here is therefore a stricter, specifically rooted condition; ordinary MNT examples cannot be imported without checking it.

This literature comparison is a distinction of definitions, not a claim that the elementary bipartite obstruction is new in the literature. No exhaustive priority search has been performed.

## Verification

- Formal file formal/CLZBipartiteObstruction50.lean kernel-checks the alternating-side parity lemma: every odd-length alternating sequence has its endpoints in the same side. The graph-to-path translation, path independence bound, and vertex-cover argument are elementary and given above; this is not claimed as a fully formalized graph theorem.
- Regression script sims/bipartite_endpoint_obstruction_agent50.py exhaustively checks every bipartite graph on five and six vertices, selecting the same-side pair specified in the proof and directly evaluating both endpoint-constrained Hamilton-path alternatives. It also checks the sharp K_(1,3) example. This is finite regression evidence only; the proof above is unbounded.
- Reproduce with: lean --trust=0 --error=hasSorry -DwarningAsError=true formal/CLZBipartiteObstruction50.lean and python3 sims/bipartite_endpoint_obstruction_agent50.py.
