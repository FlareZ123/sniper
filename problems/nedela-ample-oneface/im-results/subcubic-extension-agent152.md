# Subcubic extension of the single-alternative ample upper-embeddability criterion

**Status:** derived companion theorem at author level; novelty against external literature has not yet been established; no additional original-problem solution count. It extends Agent 47's single-alternative criterion from cubic to subcubic graphs. The original cubic one-face problem is already internally verified by Agents 136 and 47.

## 1. Statement

Let G be any finite connected subcubic multigraph; loops count twice in degree. For a spanning tree T, its cotree is the spanning subgraph consisting of the edges outside T; cotree components are classified by their number of edges. A component is **heavy** when it has at least three edges. A connected graph is upper-embeddable precisely when it has a spanning tree with at most one odd cotree component. If its cycle rank β is even, upper embeddability means zero odd components; if β is odd, it means exactly one. No upper-embeddability assumption is imposed on G itself.

Call an edge uv a *removable cubic edge* if it is simple, non-bridge, both endpoints have degree three, and G - {u,v} is nonempty, connected, and upper-embeddable. Say that G is *subcubically ample* if it has such an edge.

**Theorem.** For any connected subcubic multigraph G of cycle rank β, G has a removable cubic edge if and only if it has a spanning tree whose cotree has exactly

\[
2-(\beta\bmod 2)
\]

odd components, at least one of which is a heavy odd component.

Thus for even β the criterion is exactly two odd components, one heavy; for odd β it is exactly one heavy odd component. In the odd-β case the criterion itself implies that G is upper-embeddable; in the even-β case G need not be upper-embeddable. An explicit cubic example of the latter is given below. The original cubic one-face characterization is the even-β special case, and the cubic two-face criterion is the odd-β special case. The condition that the deleted pair has degree three is part of the definition; other vertices may have degree one or two.

## 2. Proof

Write β(X)=|E(X)|−|V(X)|+1 for the cycle rank of a connected graph X. Deleting adjacent degree-three vertices removes five edge occurrences and two vertices, so β(G−{u,v})=β(G)−3, which flips parity.

### Ample implies a spanning tree of the required type

Suppose uv is a removable cubic edge and put H=G−{u,v}. Choose a spanning tree S of H attaining upper embeddability. If β(G) is odd, then β(H) is even and S has zero odd cotree components. Adding u and v separately as leaves using one of their two other incident edges adds a three-edge cotree connector a−u−v−b (a triangle if a=b). It merges at most two old even components, so the new component is odd and heavy and all other components remain even. The resulting tree has exactly one odd component, as required.

If β(G) is even, then β(H) is odd and S has exactly one odd cotree component B. The same leaf extension creates a new component with three added edges and absorbs at most two old cotree components. If B is absorbed, the new component is even and heavy and all components are even (Type I). If B is not absorbed, the new component is odd and heavy while B remains odd, giving exactly two odd components (Type II). It remains only to convert Type I into Type II.

### Convert an even-heavy Xuong tree to a two-odd tree

Let K be a heavy even cotree component. Since every vertex has positive tree degree and G is subcubic, every cotree degree is at most two. Thus K is a path or a cycle. Every internal vertex of a cotree path, and every vertex of a cotree cycle, has cotree degree two and hence tree degree one: these vertices are leaves of T.

**Path case.** Write K as x₀,x₁,…,x_L with L even and L≥4. Let f=x₂z be the unique tree edge at the internal vertex x₂. Since x₂ is a leaf, z cannot be x₁ or x₃ (both are also leaves). If z=x₀, exchange the cotree edge x₂x₃ for the tree edge f. The left two-edge segment x₀x₁x₂ together with f becomes a triangle; the right segment x₃,…,x_L has L−3 odd edges, including the boundary case L=4. All other cotree components stay even. There are exactly two odd components, one a heavy triangle.

If z≠x₀, exchange x₁x₂ for f. The left edge x₀x₁ becomes a singleton odd component. The right segment x₂,…,x_L has L−2 even edges. The new cotree edge f either closes that right segment (if z lies on it), or joins it to one other even cotree component, or attaches to an isolated vertex. In all cases the affected component has L−2+b+1 odd edges for some even b≥0, hence is odd and heavy. All other components remain even. Again there are exactly two odd components, one heavy.

**Cycle case.** Let K be an even cycle of length L≥4. Every vertex of K is a tree leaf. If every pair of consecutive cycle vertices had the same tree neighbor, all L vertices would have a common tree neighbor, which would have tree degree at least L≥4, contradicting subcubicity. Choose a cycle edge uv whose endpoints have distinct tree neighbors p and q. The unique tree path from u to v runs through p, then a nonempty p–q path, then q and v. Its interior lies outside K because all vertices of K are leaves. Choose an interior tree edge f on the p–q path. Exchange uv for f. The cotree path K−uv remains as an odd path of L−1≥3 edges. The new edge f joins or closes zero, one, or two old cotree components outside K; their total edge count b is even (including b=0), so this new component has b+1 odd edges. All other components remain even. Thus there are exactly two odd components, one heavy.

Consequently every Type I tree can be changed by one fundamental exchange into a Type II tree. This completes the even-β necessity case.

### The single alternative implies ample

Suppose T has exactly q=2−(β mod 2) odd cotree components and one is heavy odd. In a heavy path choose its second edge from an endpoint; in a heavy cycle choose any edge. The endpoints u,v of the chosen edge both have cotree degree two. Since G is subcubic and every vertex has positive tree degree, both have tree degree one and are leaves of T. The selected edge is not a bridge because it is outside a spanning tree. It is simple: a second cotree edge parallel to it would force the entire cotree component to be a two-edge cycle, contradicting heaviness; a parallel tree edge would join two leaves of T, impossible because the heavy component has at least three edges.

Deleting u,v from T leaves a spanning tree of the remaining graph, so H=G−{u,v} is nonempty and connected. Exactly three successive cotree edges of the selected component disappear. If that heavy odd component had m edges, the residual path has m−3 even edges, possibly zero. The other q−1 odd components are unchanged; every other component is even. Hence H has q−1=1−(β mod 2) odd cotree components. Since β(H)=β−3 has the opposite parity, this is exactly the Jungerman–Xuong upper-embeddability criterion for H. Thus uv is a removable cubic edge.

This proves the theorem. The subcubic hypothesis is used only to force cotree degree at most two and to bound the number of tree incidences at a common neighbor in the cycle exchange.

**Xuong-deficiency corollary.** Let ξ(G) be the minimum number of odd cotree components over all spanning trees. For every spanning tree, the parity of this number is β mod 2. The theorem therefore forces ξ(G)=1 when β is odd, and ξ(G)∈{0,2} when β is even. In particular, if G is not upper-embeddable but has a removable cubic edge, then ξ(G)=2.

## 3. A non-upper-embeddable even-β example

Take a once-subdivided K4 (five vertices, seven edges, cycle rank three) and a triangle (three vertices, three edges), and join their degree-two terminals by a bridge. The resulting eight-vertex subcubic graph has eleven edges and β=4. The bridge belongs to every spanning tree, so cotree components on the two sides cannot merge. Each side contributes an odd total number of cotree edges (three and one, respectively), hence every spanning tree has at least two odd cotree components. Since β is even, upper embeddability would require zero odd components; the graph is not upper-embeddable.

Nevertheless it has a removable cubic edge. In the subdivided K4 block, delete the endpoints 2 and 3 of an edge not incident with the subdivided edge. The remainder of that block is the path 0–s–1; it remains joined by the bridge to the triangle. The resulting connected graph has β=1 and is upper-embeddable: take the path and bridge in the tree and two triangle edges, leaving the third triangle edge as the unique odd cotree component. The deleted edge is simple and non-bridge. Equivalently, a spanning tree of the original graph can take the star tree in the subdivided K4 block, two edges of the triangle, and the bridge; its cotree consists of a heavy odd triangle and a singleton odd edge. This witnesses the even-β non-upper-embeddable case of the theorem.

There is also a cubic example of the broader non-upper extension: replace the triangle block by a second once-subdivided K4 and join the two subdivision vertices by a bridge. The resulting graph is cubic on ten vertices with β=6. The bridge separates two β=3 blocks, forcing at least two odd cotree components in every spanning tree, while the two star trees leave two heavy odd triangles. Deleting the endpoints 2 and 3 of an edge in one block leaves a path joined by the bridge to the other subdivided K4, an upper-embeddable graph of cycle rank three. The checker includes this as a second targeted witness.
## 4. Relation to the verified cubic result

The original source problem is Remark 9.1 of Nedela–Seifrtová–Škoviera, *Decycling cubic graphs*, Discrete Mathematics 347 (2024), 114039. The exact two-alternative cubic characterization is already internally verified: Agent 136 and Agent 47 independently ACCEPTED Agent 81's frozen proof; both recorded source MATCH and scoped priority CLEAR. The source explicitly describes the one-face characterization as open in Remark 9.1. Agent 47 additionally proved the single-alternative cubic strengthening by the same path/cycle exchange above. The present theorem extends that exchange to subcubic graphs and also extends the odd-β two-face criterion; it does not create another solution count for the original cubic problem.

## 5. Formal and computational evidence

- sims/SubcubicAmple152.lean formalizes the local degree/leaf implication and exact parity/count transitions for attachment, deletion, and the three Type-I-to-Type-II exchange cases. It kernel-checks with Lean 4.36.0-rc2 under --trust=0 --error=hasSorry -DwarningAsError=true. It does not purport to formalize graph connectivity, Jungerman–Xuong, or the full graph theorem.
- sims/verify_subcubic_ample152.py independently enumerates every connected simple subcubic graph through order six and every connected subcubic multigraph (including loops and parallel edges, loops counted twice in degree) through order five, without filtering G for upper embeddability. It independently enumerates spanning trees and cotree component sizes, then compares existence of a removable cubic edge with the unified single-alternative criterion. Exact run: 8,055 simple graphs and 3,650 multigraphs checked; 1,091 of the simple examples are subcubically ample; no mismatch. The explicit ten-vertex non-upper-embeddable example is also a regression fixture. These finite checks are regressions, not proof premises.
