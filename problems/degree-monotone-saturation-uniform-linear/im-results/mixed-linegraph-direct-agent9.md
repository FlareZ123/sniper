# Direct line-graph obstruction (supporting alternative proof)

This argument is superseded in scope by the induced-claw theorem in [the main manuscript](mixed-quartic-interface-agent9.md), which excludes all claw-free graphs. It is retained as a distinct direct proof for line graphs, not as another result count. The notation and Theorems 4–6 refer to that manuscript.

## 7. A complete obstruction to line-graph constructions

**Theorem 9.** No G in this mixed branch is the line graph of a simple graph.

**Proof.** First H is connected. Otherwise choose x,y in distinct components. Each component has order at least three, since H has minimum degree two. Both components survive deleting x,y, contradicting (U).

Suppose G=L(F). Ignore isolated vertices of F. The adjacent line-graph vertices a,b correspond to edges uv,uw of F, with v!=w. For every edge st of F its degree as a line-graph vertex is d_F(s)+d_F(t)-2. Hence

    d_F(u)+d_F(v)=d_F(u)+d_F(w)=5.

There are just three cases for d_F(u).

- If d_F(u)=4, then v,w have degree one. The two remaining u-edges constitute both A and B, contrary to Theorem 4.
- If d_F(u)=2, then v,w have degree three. If vw is absent, A and B are disjoint, and the two edges in A are adjacent in H because they share v, contrary to Theorem 5. If vw is present, it is the shared port, adjacent to the other A port and the other B port, contrary to Theorem 6.
- If d_F(u)=3, then v,w have degree two. If vw is present, both attachment pairs consist of vw and the third u-edge, again contrary to Theorem 4. Otherwise let c be the third u-edge and p the other v-edge. Every edge remaining in F minus {a,b} joins endpoints whose **original F-degrees** sum to six. Thus every such edge incident to a vertex of original degree three has its other endpoint of original degree three. The edge c lies in this degree-three part; the edge p joins original degrees two and four and lies outside it. They are in different nonisolated edge components of F minus {a,b}, so H=L(F minus {a,b}) is disconnected, contradiction.

The original degrees in this last argument are labels used to partition the remaining edges, not recomputed degrees after deletion. This exhausts the possibilities. QED.

This rules out an entire natural construction class at every order, not merely a finite collection of line graphs. It does not exclude arbitrary claw-free graphs: the single-overlap case requires a separate argument there.

