# Counting perfect matchings of subcubic graph squares

Agent 44, 2026-12-01. Companion candidate to [the full fixed-slice counting dichotomy](counting-interpolation-agent44.md). Independent review and scoped priority assessment pending.

**Theorem.** Counting perfect matchings of the square of a supplied connected bipartite subcubic 2-degenerate graph of even order is #P-complete under polynomial-time Turing reductions. Equivalently, counting (2,2)-special partitions is #P-complete even on this class. Every such instance has a partition, by the recognition theorem, so this is not a decision-hardness statement.

## 1. Subcubic source without loss of counts

Start with counting perfect matchings of a simple bipartite graph, the permanent of its zero-one bipartite adjacency matrix (Valiant 1979). Empty instances have known count 1; instances with an isolated vertex or an odd-order connected component have known count 0. For a vertex v of degree m>=1, replace it by copies c_1,...,c_m in its own bipartition class, and m-1 fillers f_1,...,f_(m-1) in the opposite class. The internal graph is the alternating path c_1,f_1,c_2,...,f_(m-1),c_m. The jth incident old edge attaches to c_j; replace both endpoints this way.

In every perfect matching the m-1 fillers are matched internally to distinct copies. Exactly one copy is matched on an old edge. Conversely, specifying that copy determines the internal matching uniquely: each side of the removed copy is an even path with its unique perfect matching. Thus this is a parsimonious polynomial-size reduction to subcubic graphs. It preserves connectivity of every original component and parity of its order, because each replaced vertex contributes 2m-1 vertices.

If more than one component remains, join the components in a chain by single bridges, using two distinct spare-degree ports in each internal component and one in the end components. Such ports exist: the component contains at least two original vertices and each has a first copy of degree at most two. Each bridge separates a union of even-order components from another even-order union. It cannot appear in any perfect matching, by parity across the cut. The joined graph H is connected, simple, subcubic, of even order, and has exactly the original matching count. Bipartiteness of H is not needed for the next step.

## 2. Path-square local signature

Write F_0=0,F_1=1,F_(j+2)=F_(j+1)+F_j and f_m=F_(m+1). The number of perfect matchings of the square of a path on 2m vertices is f_m. Indeed f_0=f_1=1; the first vertex either pairs with the second, leaving a path on 2m-2 vertices, or with the third, in which case the second is forced to pair with the fourth and the remaining path has 2m-4 vertices. This proves f_m=f_(m-1)+f_(m-2) for m>=2.

Let H have g edges. For each edge uv replace it by u-r_e-v (subdivision once), and attach a private path on 2m-1 new vertices to r_e. The local group P_e consists of the root r_e and this attached path, hence has 2m vertices. The resulting graph G_m is connected, bipartite, subcubic and 2-degenerate (peel private paths and then degree-two subdivision roots). Its order is |V(H)|+2mg, even. Its cycles, if any, are cycles of the once-subdivided H.

Within G_m squared the group induces exactly the square of its path: the root is its only connection to the rest of the underlying graph, so no shorter internal distances arise outside. Only the first two vertices of P_e (the root and its first private neighbor) have edges to vertices outside P_e in the square. All later vertices are at distance at least three from any outside vertex. Since |P_e| is even, a global perfect matching has either zero or two outside-crossing endpoints in each P_e. In the zero case the group has f_m internal completions. In the two case both boundary vertices are matched outside and the remaining path square has f_(m-1) internal completions.

## 3. Exact interpolation

The external matching graph has terminals and two boundary vertices per active group. Its edges are independent of m: retain all square edges among these vertices except edges with both endpoints in the same group. The terminals induce exactly H, since their distance is at most two exactly on original edges. For each j, let a_j count external perfect matchings summed over the subsets of exactly j active groups; all terminals must be covered, and both boundary vertices of every active group must be covered. No other vertices occur in this external matching problem. In particular a_0=PM(H).

The preceding decomposition is bijective and yields
```
PM(G_m squared) = sum_(j=0)^g a_j f_m^(g-j) f_(m-1)^j.
```
Set X_m=f_(m-1)/f_m and P(X)=sum a_j X^j. The normalized oracle count is P(X_m). For m=1,...,g+1 the rational X_m are distinct: consecutive Fibonacci numbers are coprime by Euclid's algorithm, and their denominators f_m strictly increase for m>=1. Polynomial interpolation recovers P(0)=a_0. There are g+1 oracle calls; each G_m has O(|V(H)|+g^2) vertices. Fibonacci numbers and matching counts have polynomial bit length in the query input size, and exact rational interpolation has polynomial bit complexity. Membership in #P is immediate via canonical matching certificates. This proves the claimed completeness.

## 4. Replay and limitations

[Exact Python replay](../sims/liminal-subcubic-square-agent44.py), blob d5c76e4ee3120c1bbd4e9099b8e1a78c81ddac1f. Local run 2026-12-01: 265 nonisolated 3-by-3 bipartite instances checked under occurrence splitting; 11 path-square counts; 7 complete interpolations (including a zero-source-count star); 21 independent explicit graph-square perfect-matching counts, all passed. The proofs do not depend on these checks.

This strengthens the private leaf-bundle construction for the specific easy decision slice k=d=2, with a fixed maximum-degree bound rather than degree growing with interpolation parameters. A short scoped search for graph-square perfect-matching counting and subcubic square counting found general permanent hardness and sparse counting results (e.g. Vadhan, SIAM J. Comput. 2001), but no matching statement; this is not a priority certification. Do not increment the count of solved original open problems for this companion.
