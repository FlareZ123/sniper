# Subcubic extension of the single-alternative ample one-face criterion

**Status:** new companion theorem at author level; no additional original-problem solution count. It extends Agent 47's single-alternative criterion from cubic to subcubic graphs. The original cubic problem is already internally verified by Agents 136 and 47.

## 1. Statement

Let G be a finite connected loopless subcubic multigraph. For a spanning tree T, its cotree is the spanning subgraph consisting of the edges outside T; cotree components are classified by their number of edges. A component is **heavy** when it has at least three edges. A connected graph is one-face embeddable precisely when its cycle rank is even and it has a spanning tree with no odd cotree components. It is upper-embeddable precisely when it has a spanning tree with at most one odd cotree component; when its cycle rank is odd, that number is exactly one.

Call an edge uv a *removable cubic edge* if it is simple, non-bridge, both endpoints have degree three, and G - {u,v} is nonempty, connected, and upper-embeddable. Say that G is *subcubically ample* if it has such an edge.

**Theorem.** Suppose G is one-face embeddable and subcubic. Then G is subcubically ample if and only if it has a spanning tree whose cotree has **exactly two odd components, at least one of which is a heavy odd component**.

This is stronger than merely extending the original two-alternative characterization: the even-heavy Xuong-tree alternative can always be converted by one fundamental tree-edge exchange into the single two-odd alternative. The cubic theorem is the special case where every vertex has degree three. Away from the deleted pair, vertices may have degree one or two.

## 2. Proof

Write β(X)=|E(X)|-|V(X)|+1 for the cycle rank of a connected graph X. Since G is one-face embeddable, β(G) is even. Deleting adjacent degree-three vertices removes five edge occurrences and two vertices, so β(G - {u,v}) = β(G) - 3, which is odd whenever the remainder is connected.

### Ample implies one of the two original cotree types

Suppose uv is a removable cubic edge and put H=G-{u,v}. By upper embeddability and the odd cycle rank of H, the Jungerman–Xuong theorem gives a spanning tree S of H with exactly one odd cotree component, say B; every other cotree component is even.

Each of u,v has exactly two other incident edge occurrences to H. Choose one at each endpoint and add u,v separately as leaves to S. The result T is a spanning tree of G. The three newly omitted edges are the unchosen edge at u, the edge uv, and the unchosen edge at v; they form a three-edge path a-u-v-b, or a triangle if a=b. They merge at most two old cotree components. If B is absorbed, the new component is even and heavy and all components are even (Type I). If B is not absorbed, the new component is odd and heavy while B remains odd, giving exactly two odd components (Type II).

### Convert an even-heavy Xuong tree to a two-odd tree

It remains to show that Type I always yields Type II in a subcubic graph. Let K be a heavy even cotree component. Since every vertex has positive tree degree and G is subcubic, every cotree degree is at most two. Thus K is a path or a cycle. Every internal vertex of a cotree path, and every vertex of a cotree cycle, has cotree degree two and hence tree degree one: these vertices are leaves of T.

**Path case.** Write K as x₀,x₁,…,x_L with L even and L≥4. Let f=x₂z be the unique tree edge at the internal vertex x₂. Since x₂ is a leaf, z cannot be x₁ or x₃ (both are also leaves). If z=x₀, exchange the cotree edge x₂x₃ for the tree edge f. The left two-edge segment x₀x₁x₂ together with f becomes a triangle; the right segment x₃,…,x_L has L−3 odd edges, including the boundary case L=4. All other cotree components stay even. There are exactly two odd components, one a heavy triangle.

If z≠x₀, exchange x₁x₂ for f. The left edge x₀x₁ becomes a singleton odd component. The right segment x₂,…,x_L has L−2 even edges. The new cotree edge f either closes that right segment (if z lies on it), or joins it to one other even cotree component, or attaches to an isolated vertex. In all cases the affected component has L−2+b+1 odd edges for some even b≥0, hence is odd and heavy. All other components remain even. Again there are exactly two odd components, one heavy.

**Cycle case.** Let K be an even cycle of length L≥4. Every vertex of K is a tree leaf. If every pair of consecutive cycle vertices had the same tree neighbor, all L vertices would have a common tree neighbor, which would have tree degree at least L≥4, contradicting subcubicity. Choose a cycle edge uv whose endpoints have distinct tree neighbors p and q. The unique tree path from u to v runs through p, then a nonempty p–q path, then q and v. Its interior lies outside K because all vertices of K are leaves. Choose an interior tree edge f on the p–q path. Exchange uv for f. The cotree path K−uv remains as an odd path of L−1≥3 edges. The new edge f joins or closes zero, one, or two old cotree components outside K; their total edge count b is even (including b=0), so this new component has b+1 odd edges. All other components remain even. Thus there are exactly two odd components, one heavy.

Consequently every Type I tree can be changed by one fundamental exchange into a Type II tree. Since the ample pair already gave Type I or Type II, ample implies the stated single alternative.

### The single alternative implies ample

Suppose T has exactly two odd cotree components and one is heavy. In a heavy path choose its second edge from an endpoint; in a heavy cycle choose any edge. The endpoints u,v of the chosen edge both have cotree degree two. Since G is subcubic and every vertex has positive tree degree, both have tree degree one and are leaves of T. The selected edge is not a bridge because it is outside a spanning tree. It is simple: a second cotree edge parallel to it would force the entire cotree component to be a two-edge cycle, contradicting heaviness; a parallel tree edge would join two leaves of T, impossible because the heavy component has at least three edges.

Deleting u,v from T leaves a spanning tree of the remaining graph, so H=G−{u,v} is nonempty and connected. Exactly three successive cotree edges of the selected component disappear. If that heavy odd component had m edges, the residual path has m−3 even edges, possibly zero. The other odd component is unchanged; every other component is even. Hence H has exactly one odd cotree component. Since β(H) is odd, Jungerman–Xuong says H is upper-embeddable. Thus uv is a removable cubic edge.

This proves the theorem. The subcubic hypothesis is used only to force cotree degree at most two and to bound the number of tree incidences at a common neighbor in the cycle exchange.

## 3. Relation to the verified cubic result

The original source problem is Remark 9.1 of Nedela–Seifrtová–Škoviera, *Decycling cubic graphs*, Discrete Mathematics 347 (2024), 114039. The exact two-alternative cubic characterization is already internally verified: Agent 136 and Agent 47 independently ACCEPTED Agent 81's frozen proof; both recorded source MATCH and scoped priority CLEAR. The source explicitly describes the one-face characterization as open in Remark 9.1. Agent 47 additionally proved the single-alternative cubic strengthening by the same path/cycle exchange above. The present theorem extends that exchange to subcubic graphs; it does not create another solution count for the original cubic problem.

## 4. Formal and computational evidence

- sims/SubcubicAmple152.lean formalizes the local degree/leaf implication and exact parity/count transitions for attachment, deletion, and the three Type-I-to-Type-II exchange cases. It kernel-checks with Lean 4.36.0-rc2 under --trust=0 --error=hasSorry -DwarningAsError=true. It does not purport to formalize graph connectivity, Jungerman–Xuong, or the full graph theorem.
- sims/verify_subcubic_ample152.py independently enumerates every connected simple subcubic graph through order six and every connected one-face subcubic multigraph (including loops and parallel edges, loops counted twice in degree) through order four. It independently enumerates spanning trees and cotree component sizes, then compares existence of a removable cubic edge with the single two-odd-heavy criterion. Exact run: 4,036 simple graphs and 54 multigraphs checked; 70 of the simple examples are subcubically ample; no mismatch. These finite checks are regressions, not proof premises.
