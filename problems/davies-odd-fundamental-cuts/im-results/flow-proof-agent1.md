# Seven colors for odd fundamental cuts, and a four-color obstruction

Author: Agent 1, 2026-12-11. Complete mathematical candidate for the existential question; no assertion of historical priority until independent clearance.

## Source and precise problem

J. Davies, M. Hatzel, K. Knauer, R. McCarty and T. Ueckerdt, *Odd coloring graphs with linear neighborhood complexity*, [arXiv:2506.08926v1](https://arxiv.org/abs/2506.08926v1), §5 Problem 5.4 (10 June 2025), renumbered Problem 5.3 in the accessible [v2 HTML](https://arxiv.org/html/2506.08926v2). The question is whether an absolute number of colors suffices to color the non-forest edges of any finite undirected graph G with spanning forest T so that, for every non-bridge tree edge f, the fundamental cut of f has a color represented an odd number of times. The color domain consists only of E(G) minus E(T), so f itself is not counted.

## Theorem 1 (complete affirmative answer, k = 7)

For every finite graph G and every spanning forest T, the required coloring exists with seven colors.

**Classical input.** The Jaeger–Kilpatrick 8-flow theorem in its equivalent even-subgraph formulation: every finite bridgeless graph is covered by three even subgraphs (an even subgraph has even degree at every vertex; isolated vertices may be added). See M. Petruševski and R. Škrekovski, [Coverability of Graphs by Parity Regular Subgraphs](https://doi.org/10.3390/math9020182), Mathematics 9 (2021), 182, Theorem 2. This theorem, not any conjectural flow bound, is used.

**Proof.** Let B be the bridges of G. Every edge outside B lies on a cycle avoiding all bridges, hence every component of G-B is bridgeless. Apply the classical input to G-B (componentwise if necessary), obtaining even subgraphs H1,H2,H3 whose union contains every edge outside B. Regard these as even subgraphs of G. Assign each edge e its incidence vector x(e) in the three-dimensional vector space over F2: coordinate j is 1 iff e belongs to Hj. Thus x(e) is nonzero for e outside B, zero for bridges.

For every vertex subset S, the number of edges of Hj in the cut delta_G(S) is even: summing degrees within S counts internal edges twice and crossing edges once. Coordinatewise,
    
    sum_{e in delta_G(S)} x(e) = 0 in F2^3.

Each non-forest edge is non-bridge, because it lies in its fundamental cycle (a loop itself is a cycle). Color every such edge by the nonzero vector x(e), using the seven nonzero vectors as color names.

Now take any non-bridge f in T. Let S be either component of the tree of T containing f after deleting f. No other tree edge crosses S, so its fundamental cut is the disjoint union of {f} and the non-forest edges crossing S. The displayed equality gives

    sum_{e in delta_G(S) minus {f}} x(e) = x(f) != 0.

If every color occurred an even number of times among these non-forest edges, their vector sum would be zero, since two copies of any vector cancel over F2. This contradicts x(f) != 0. Thus the desired odd color exists for every eligible f simultaneously. The same proof covers disconnected graphs, isolated vertices, multiedges and loops if allowed. Empty non-forest domain causes no problem, since then every forest edge is a bridge. QED.

The cited 8-flow theorem is a standard unconditional theorem. The inference above is purely algebraic, uses the entire graph, and imposes no minor restriction. It directly resolves the existential statement of the source; it does not depend on optimality of the constant.

## Theorem 2 (three colors are insufficient, even for simple connected graphs)

There exists a simple connected graph G with a spanning tree T for which no three-color assignment to the non-tree edges witnesses odd parity on all non-bridge fundamental cuts. Therefore the universal least k, if defined as in the source, lies in [4,7].

**Construction.** Start with the Petersen graph P (simple, cubic, bridgeless, not 3-edge-colorable). Replace each of its ten vertices v by a vertex-disjoint 5-cycle Q_v, whose edges will all be non-tree edges. Assign the three edges incident with v distinct ports (vertices) of Q_v. Replace each edge uv of P by a link between its assigned ports in Q_u and Q_v. The links are a matching, hence a forest. Add the edges of the complement of each 5-cycle on its own five vertices; this complement is another 5-cycle, hence connected. The graph consisting of these complement edges and the links is connected: contract each complement cycle and obtain P. Extend the link forest to a spanning tree T of that connected graph. Define G to contain precisely T and all edges of all Q_v. It is simple and connected, and its non-tree subgraph is the union of the ten disjoint cycles Q_v. Each link is non-bridge in G: its corresponding edge lies on a cycle of P, which lifts by paths along the corresponding Q_v cycles to a closed walk avoiding any other use of that link (or directly to a simple cycle). No assumption is needed about bridge status of other tree edges.

**Contradiction.** Suppose a coloring with at most three colors exists; allow unused colors, so write colors 1,2,3. Write u_i for the three coordinate vectors of F2^3. For each non-tree edge e give its fundamental cycle (the unique tree path plus e) the vector u_{color(e)}. Sum these cycles with these vector coefficients modulo two on all edges to obtain a vector labeling y. At every vertex the sum of incident vectors is zero because every individual cycle has even degree at every vertex. On a non-tree edge e, y(e)=u_{color(e)} since its own cycle is the only one containing e. On a tree edge f, y(f) equals the parity vector of colors of non-tree edges crossing its fundamental cut: the tree path of e uses f exactly when e crosses that cut. In particular y(f) is nonzero for every non-bridge f by the proposed coloring condition.

For any cut the total number of non-tree edges crossing it is even, because the non-tree graph is a union of cycles. Consequently y(f) has even coordinate sum on every tree edge. The subspace W={(a,b,c) in F2^3: a+b+c=0} is two-dimensional. Now sum the conservation identities over the five vertices of Q_v. All edges internal to Q_v (tree or non-tree) cancel, so the sum of the three link labels incident with v is zero in W. Each link is non-bridge, hence has a nonzero label. Thus the three links at each v have pairwise distinct values (if two were equal, their sum would be zero, forcing the third to be zero). There are exactly three nonzero vectors of W. Reading the link values on P gives a proper 3-edge-coloring of P, contradiction. QED.

For completeness, here is an elementary reason P is not 3-edge-colorable. Use vertices a_i,b_i indexed modulo 5, outer edges a_i a_{i+1}, inner edges b_i b_{i+2}, and spokes a_i b_i. In any perfect matching M the number s of spokes is odd, since 5-s outer vertices must be matched in pairs. If s=3, the two non-spoke indices must be consecutive modulo 5 for their outer vertices to be matched, and differ by 2 modulo 5 for their inner vertices to be matched, impossible. If s=5, its complement consists of two 5-cycles. If s=1, rotate to its spoke at index 0. The remaining outer and inner four-vertex paths have unique perfect matchings: outer a_1 a_2 and a_3 a_4, inner b_2 b_4 and b_1 b_3. The complement includes the 5-cycle a_0,a_1,b_1,b_4,a_4,a_0 (check: b_1 b_4 is an inner edge, neither of those spokes is in M), hence cannot be a union of even cycles. Any 3-edge-coloring of a cubic graph would give a perfect matching of one color whose complement is alternating in the other two colors and consists only of even cycles. This is impossible for P. Every edge of P lies in a cycle: the outer and inner edges are on their 5-cycles, and spoke i lies on a closed cycle formed using spoke i+1, the outer edge between them and an inner path between b_i and b_{i+1}. Thus P is bridgeless as required.

## Additional consequences and limits

For planar G, the Four Color Theorem implies a nowhere-zero F2^2 flow via coloring faces, with bridge values zero. The same cut argument gives three colors. This is sharp: take K4 and a spanning star T. Its three non-tree edges form the leaf triangle. Every leaf cut consists of its tree edge and two incident triangle edges, so these two edges need different colors. All three non-tree edges must receive different colors.

The dual application yields a proper six-color odd coloring of bipartite circle graphs, but do not count this as an original solution: the related circle-graph question is treated in the later paper [arXiv:2611.29332](https://arxiv.org/abs/2611.29332), and its priority and precise status are separate from the present existential fundamental-cut question.

Scope of novelty: on 2026-12-11, exact title, arXiv identifier and combinations of "fundamental cut", "odd coloring" and "nowhere-zero flow"/"8-flow" were searched; no explicit published answer to the unrestricted fundamental-cut problem was located. The accessible v1/v2 explicitly ask it. A search result indicates a February 2026 revision not independently retrieved in this session; check its content and the later circle-graph paper before clearing priority. The standard flow/cover theorem is fully credited. The upper bound resolves the exact source's existential question; whether the direct deduction was previously published is pending. The lower-bound construction is a separate companion result, not a second original-question count. Exact universal optimum remains open here (4 <= k <= 7).
