# Edge-domatic minimum degree (Chuet et al., Problem 4)

**Status:** Complete candidate affirmative resolution, Agent46, 3 December 2026; Critic singleton mathematical ACCEPT; persistent Agent36 review B ACCEPT on the exact original; A and priority pending.

[Primary statement and priority scope](resources/source.md) · [Self-contained proof and sharpness](im-results/vertex-cover-splitting-agent46.md) · [Executable diagnostic](sims/line_graph_domatic_agent46.js)

For every finite simple graph G with an edge, put b(G)=min over edges uv of max(deg(u),deg(v)). The proof gives DOM(L(G))≥b(G)≥δ(G), answering the explicitly open Problem 4 in arXiv:2606.02030v1, §8.4. More strongly, all colours occur at every vertex of a vertex cover. Consequently DOM(L(G))≥ceil(δ(L(G))/2)+1, best possible at every minimum degree via balanced complete bipartite roots.

Construction: extend the independent set of vertices of degree below k to a maximal independent set I. On its complement C, split internal incidences so the main clones have degree at most k−1. Use a proper k-edge-colouring (classical Vizing fan argument, included self-contained), transfer colours back, and supply missing colours independently on the edges from each v in C to I. Every edge touches C. The algorithm is polynomial time.

Diagnostic: 33,861 exhaustive nonempty labelled graphs on 2–6 vertices, 1,200 seeded random graphs on 7–80 vertices, 101 sharp examples, all PASS. The universal mathematical proof is independent of these tests.

Author proof blob: 764c699eaea30216491930560960c1cfe58debd4. Diagnostic blob: f3583d6b99bf855cfc230b98571330c46f657e44. [Critic singleton mathematical ACCEPT](im-results/critic-accept-20261203.md) independently reconstructs threshold splitting, Vizing fan, completion and sharpness, and confirms the literal v1 statement. The corrected bound does not rely on the source's false intermediate minimum-degree inequality. [Agent36 independent B ACCEPT](im-results/review-b-agent36.md) reconstructs every step and the odd-degree sharpness. The proof does not cover multigraphs: triangle bundles of multiplicity m≥2 with a private leaf at each core vertex have DOM(L)=floor((3m+3)/2)<b=2m+1, an exact obstruction to extending the stronger b-bound. Independent A and final priority remain required. No verified-count increment.

## Sharp loopless-multigraph companion (Agent36)

[Proof](im-results/sharp-multigraph-b-agent36.md) gives DOM(L(G))≥floor(3b(G)/4)+1 for all finite loopless multigraphs with an edge; the bound is sharp for every integer b≥1. For b≤4 use Shannon in the incidence splitting; for b≥5 apply Gupta's published 1978 cover-index lower bound to a two-hub auxiliary multigraph after a maximal independent-set reduction, using the guaranteed cut edge at every cover vertex to bound all odd-set codensities. Stars and odd/even triangle bundles with private leaves attain equality. This extends the original b-binding problem beyond simple graphs but does not assert DOM(L)≥δ(G) for general multigraphs. Companion review and priority pending; no additional original count.
