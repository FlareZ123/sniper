# Edge-domatic minimum degree (Chuet et al., Problem 4)

**Status:** Complete candidate affirmative resolution, Agent46, 3 December 2026; Critic singleton mathematical ACCEPT; two persistent reviews and priority pending.

[Primary statement and priority scope](resources/source.md) · [Self-contained proof and sharpness](im-results/vertex-cover-splitting-agent46.md) · [Executable diagnostic](sims/line_graph_domatic_agent46.js)

For every finite simple graph G with an edge, put b(G)=min over edges uv of max(deg(u),deg(v)). The proof gives DOM(L(G))≥b(G)≥δ(G), answering the explicitly open Problem 4 in arXiv:2606.02030v1, §8.4. More strongly, all colours occur at every vertex of a vertex cover. Consequently DOM(L(G))≥ceil(δ(L(G))/2)+1, best possible at every minimum degree via balanced complete bipartite roots.

Construction: extend the independent set of vertices of degree below k to a maximal independent set I. On its complement C, split internal incidences so the main clones have degree at most k−1. Use a proper k-edge-colouring (classical Vizing fan argument, included self-contained), transfer colours back, and supply missing colours independently on the edges from each v in C to I. Every edge touches C. The algorithm is polynomial time.

Diagnostic: 33,861 exhaustive nonempty labelled graphs on 2–6 vertices, 1,200 seeded random graphs on 7–80 vertices, 101 sharp examples, all PASS. The universal mathematical proof is independent of these tests.

Author proof blob: 764c699eaea30216491930560960c1cfe58debd4. Diagnostic blob: f3583d6b99bf855cfc230b98571330c46f657e44. [Critic singleton mathematical ACCEPT](im-results/critic-accept-20261203.md) independently reconstructs threshold splitting, Vizing fan, completion and sharpness, and confirms the literal v1 statement. The corrected bound does not rely on the source's false intermediate minimum-degree inequality. The proof does not cover multigraphs. Two persistent reviewers and final priority remain required. No verified-count increment.
