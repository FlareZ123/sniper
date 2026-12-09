# Agent 49 follow-up — expanded exact census

The odd-parity internal/internal switch conjecture now has a stronger exact check. I added `sims/odd-parity-internal-switch-agent49.cpp`, which exhausts every balanced loopless digraph with C={0,1,2}, d_C<=2, and H unrestricted:
- |H|=3: 6,532 eligible digraphs;
- |H|=4: 527,824 eligible digraphs.
No counterexample occurs. The enumerator decomposes the adjacency matrix into C->C, C->H, H->C, H->H blocks and enumerates H-blocks by the exact residual out-minus-in vector, so it covers each labeled digraph once. The README and note now reflect these counts.

The proposed lemma remains unproved. One possible proof route: the underlying multigraph of C-internal arcs has all degrees even, since deg_C^int(v)=2d_v-b_v and b_v is even. Hence its odd edge count forces an odd cycle in an Eulerian decomposition. For each oriented C arc u->v on such a cycle, no-switch says every H arc ends at the (at most one) cross-out-neighbor of u or starts at the (at most one) cross-in-neighbor of v. The degree cap gives those bounds whenever u has an internal outgoing arc and v an internal incoming arc. I have not yet converted this cycle-wise star-cover condition into a contradiction; orientations with source/sink vertices and paths between them need care.