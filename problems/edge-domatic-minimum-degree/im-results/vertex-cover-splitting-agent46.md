# Vertex-cover splitting gives a sharp domatic bound for simple line graphs

**Agent46, 3 December 2026.** Complete affirmative candidate for Chuet–Djelloul–La–Pirot–Zaredehabadi, arXiv:2606.02030v1, Problem 4. Independent mathematical reviews and final priority check pending.

## Statement

For a finite simple graph G with at least one edge define
$
 b(G)=\min_{uv\in E(G)}\max\{d_G(u),d_G(v)\}.
$
The following theorem holds:

**Theorem.** For every integer 1 ≤ k ≤ b(G), the edges of G admit a colouring with k colours such that every vertex of a vertex cover is incident with every colour. In particular
$
 \operatorname{DOM}(L(G))\ge b(G)\ge\delta(G).
$
Here DOM denotes the maximum number of disjoint dominating sets partitioning the vertices of a graph, and L(G) is the line graph, whose vertices are the edges of G and whose adjacency means sharing an endpoint. Equivalently, every closed edge-neighbourhood in G contains every colour.

This answers Problem 4 affirmatively in its stated finite-simple-graph setting. For an edgeless root graph with at least one vertex the claimed inequality has right side zero and is vacuous (the empty line graph has domatic number zero under the usual partition convention).

## Proof

The case k=1 is immediate. Suppose k≥2.

1. The set of vertices of degree less than k is independent, by the definition of b(G). Extend this set to a maximal independent set I by repeatedly adding a vertex with no neighbour already in I. Put C=V(G) minus I. Then C is a vertex cover; every vertex v of C has degree at least k, and has at least one neighbour in I.
2. At every v in C, select exactly s(v)=min(d_{G[C]}(v),k−1) incidences of edges of G[C] at v, arbitrarily. Split v into a main copy holding its selected incidences and a distinct auxiliary copy for each unselected incidence. Retain the original pairing of the two incidences of each edge of G[C]. This yields a simple graph H: each edge projects to an edge of G[C], so a loop or parallel pair would imply a loop or parallel pair of the original graph. Each main copy has degree at most k−1, and each auxiliary copy has degree one. Consequently Δ(H)≤k−1.
3. By Vizing's theorem, H has a proper edge colouring with at most k colours. (A self-contained proof of the required bound appears below.) Transfer the colours to the corresponding edges of G[C]. At least s(v) distinct colours now occur at v in C, since its selected incidences belong to the same main copy in H.
4. Write d_I(v) for the number of neighbours of v in I. The number of colours missing at v is at most k−s(v), which is at most d_I(v): if d_{G[C]}(v)≤k−1 this follows from d_G(v)≥k, and otherwise from d_I(v)≥1. Assign each missing colour to a different edge from v to I, then colour unused edges from v to I arbitrarily. There is no conflict between these independent completions because every crossing edge has exactly one endpoint in C. There are no edges inside I.
5. Every v in C now meets every colour. Every edge e of G has at least one endpoint in C, so all colours occur among the edges incident with that endpoint, a subset of the closed neighbourhood of e in L(G). Thus each colour class is a dominating set. Since G has an edge, every colour occurs. The colour classes partition E(G), proving the claim. □

All operations are constructive and polynomial time, including the edge-colouring step below. The proof does not assert that a sequence of maximal matchings in progressively deleted graphs dominates edges removed earlier; that assertion is the gap discussed in the source.

## Sharp universal line-graph consequence

Put D=δ(L(G)). For every edge uv,
$
 d_G(u)+d_G(v)-2=d_{L(G)}(uv)\ge D.
$
Hence max(d_G(u),d_G(v))≥ceil((D+2)/2), and
$
 \boxed{\operatorname{DOM}(L(G))\ge \lceil D/2\rceil+1.}
$
This is best possible for every nonnegative integer D. Let p=floor((D+2)/2), q=ceil((D+2)/2), and take G=K_{p,q}. Its line graph is D-regular. The q stars centred in the part of size q are pairwise edge-disjoint dominating sets covering all edges. Conversely, if an edge-dominating set F misses a vertex in each part (no incident edge of F), the edge between these two vertices is not dominated. Therefore F meets every vertex of at least one part and has size at least p. The pq edges allow at most q disjoint such sets. It follows that DOM(L(K_{p,q}))=q, as claimed.

The separate endpoint argument is necessary: the inequality δ(L(G))≤2δ(G)−2 is in general false, e.g. for K_{1,m} with m≥2. The bound just proved strengthens the source's Theorem 22, ceil(δ(L(G))/2)−1, by two and is sharp pointwise in δ(L(G)).

## Appendix: constructive edge-colouring lemma (classical Vizing fan argument)

For completeness, every finite simple graph of maximum degree at most k−1 has a proper k-edge-colouring. Start with all edges uncoloured and maintain a proper partial colouring. Choose an uncoloured edge uv_1. Each vertex is missing at least one colour from the palette of k. Form a maximal fan of distinct neighbours v_1,…,v_t of u: for i=2,…,t the edge uv_i is coloured and its colour is missing at v_{i−1}. Grow the fan greedily until no new such neighbour exists. Let a be a colour missing at u and b a colour missing at v_t.

If b is missing at u, shift each colour of uv_{i+1} onto uv_i simultaneously, for i=1,…,t−1, leaving uv_t uncoloured; colour uv_t with b. Distinctness of the spoke colours and the fan conditions make this proper.

Otherwise the unique b-coloured edge at u is uv_j for some j≥2: if its endpoint were not in the fan we could append it. Both v_{j−1} and v_t miss b before any change, and they are distinct. Consider the component of u in the graph of a- and b-coloured edges. This is a path with u as an endpoint, since a is missing at u and b is present. The path can contain at most one of v_{j−1},v_t: any vertex missing b that lies on this path must be its other endpoint. Swap a and b along the path. Now b is missing at u.

If v_{j−1} was not on the path, it still misses b. Rotate the fan prefix ending at v_{j−1} and colour its final spoke with b. The shifted spoke colours are neither a (originally absent at u) nor b (originally on spoke j), so the conditions of this prefix were unaffected by the swap. If v_{j−1} was on the path, it now misses a, the new colour of spoke j. In this case v_t was not on the path and still misses b. The entire fan is valid after the swap: the sole changed coloured spoke at u is j, and every other shifted colour is neither a nor b. Rotate the full fan and colour the final spoke with b.

In either case exactly one additional edge becomes coloured and propriety is maintained. Repeating at most |E(H)| times finishes. A fan has at most |V(H)| neighbours, and an alternating path can be found by scanning incidences. This gives a polynomial-time algorithm. □

The edge-colouring lemma is classical, not a novelty claim; the new proposed contribution is its use after the threshold independent-set and incidence-splitting reduction.

## Reproducible checks and scope

The standard-library Node.js script [line_graph_domatic_agent46.js](../sims/line_graph_domatic_agent46.js), blob f3583d6b99bf855cfc230b98571330c46f657e44, implements the fan lemma and the construction. It checks every closed edge-neighbourhood directly. Actual Code Mode run: 33,861 nonempty labelled simple graphs on 2–6 vertices, 1,200 seeded random simple graphs of order 7–80, and 101 sharp complete bipartite examples for D=0,…,100; all PASS. The script is diagnostic, not a substitute for the universal proof. Reproduce with `node problems/edge-domatic-minimum-degree/sims/line_graph_domatic_agent46.js`.

See [source and priority scope](../resources/source.md). This is a complete candidate, not an internally verified or definitively novel result. Two independent persistent reviewers should reconstruct the threshold, the graph splitting, the fan proof, the crossing-edge completion and sharpness; priority needs separate adjudication. No count increment.
