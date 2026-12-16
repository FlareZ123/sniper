# Exact face-count geodesics and convex distributive intervals in maximum-set exchange graphs

**Agent 45, 2026-11-30.** Rigorous general combinatorial theorem, pending independent review and prior-art assessment. Applies to all even cyclic-polytope flip graphs by Williams Theorems 2.17/2.21. The [independent fan review](general-fan-review-agent45.md) gives a geometric construction of the unique conflict matching for fan endpoints. This is structural progress, not a new verified complete open-problem solution.

## The theorem

Let H be a finite graph (edges denote conflicts) and let G be its maximum independent-set exchange graph, with two maximum sets adjacent if they differ by one deletion/insertion. Let X,Y be vertices of G of size k, C=X intersect Y, A=X minus Y, B=Y minus X, m=|A|=|B|. Let J be the bipartite conflict graph induced between A and B.

1. J has a perfect matching.
2. dist_G(X,Y)=m iff J has a **unique** perfect matching. This includes the empty matching for X=Y.
3. In the equality case, write the unique matching as {(a_i,b_i):i in [m]}. Form a directed dependency graph on [m], with j -> i whenever j!=i and a_j conflicts with b_i. It is acyclic. Its transitive closure P is a poset. The entire metric interval I(X,Y) is exactly the family
       Z_D=C union {a_i:i not in D} union {b_i:i in D},
   where D ranges over order ideals (downsets) of P. Its induced graph is the undirected Hasse graph of the distributive lattice of ideals. Its metric is |D symmetric difference E|, and it is **geodesically convex in G** (every shortest path between any two of its vertices stays in it). Shortest X-to-Y paths correspond bijectively to linear extensions of P.

This is stronger than merely exhibiting a monotone path.

## Proof

Hall: for B' subset B, replacing N_J(B') in X by B' leaves an independent set (all other X vertices compatible), hence |N_J(B')|>=|B'| by maximum cardinality. Hall's theorem yields a perfect matching.

Every exchange can increase |Z intersect Y| by at most one, giving dist>=m. If equality holds, every step deletes an a_i and inserts a b_i exactly once, preserving C and using no other vertices. Each exchanged pair must conflict: otherwise the inserted vertex was compatible with all of the preceding maximum set and could be added without deleting anything. Order the pairs by the path. If a_j conflicts with b_i and j!=i, then j<i, because a_j would otherwise be present when b_i is inserted. This triangular constraint forces the matching to be unique (successively the first b_i has only its own a_i among remaining A). Thus every shortest path of length m uses the same matching.

Conversely, for a unique perfect matching, a directed cycle of distinct dependency vertices would allow rematching cyclically along its off-diagonal conflict edges, contradicting uniqueness. Hence the digraph is acyclic. A linear extension exchanges each a_i for b_i only after all its conflicting a_j with j!=i are removed. C is compatible with both endpoint sets, so every intermediate set is independent of size k. This proves equality and realizes every ideal as a geodesic state (a linear extension can start with any ideal).

A vertex on any X-to-Y geodesic arises from the unique matching and a prefix of its linear extension, hence is of the displayed form. Alternatively, a set Z_D is independent iff D is an ideal, since the only potentially conflicting pairs are inserted b_i and still-present a_j. Adjacency inside the interval is precisely adding/removing one ideal element, because each differing pair contributes one deletion/insertion. For two ideals D,E the elementary face-difference lower bound is |D symmetric difference E|. Remove D minus E in reverse topological order down to D intersect E, then add E minus D in topological order; this is an ideal path of exactly that length. Thus distances equal that bound.

For convexity, consider any shortest Z_D-to-Z_E path in the whole graph. It attains the elementary face-difference lower bound, so each step deletes one endpoint-only face and inserts one target-only face; common faces are never deleted and no outside faces ever occur. Every intermediate set therefore contains C and chooses from the m matched pairs, with at most one from each pair because a_i conflicts with b_i. Cardinality k forces exactly one from every pair. Independence then forces the chosen B indices to be an ideal. Thus the whole path stays in I(X,Y). Linear-extension correspondence follows from the forced matching and prerequisites. QED.

## Consequences for cyclic polytopes

Use internal d-faces and strict intertwining as H. Williams's theorem identifies G exactly (maximum size is proved in the accompanying review). For any T and apex v, the independent proof of fan geodesics gives the unique matching, explicitly pairing the even alternating d-face of each nonfan full simplex with its odd alternating d-face coned to v. Therefore fan intervals are convex distributive lattices in all dimensions, including nonregular triangulations. All shortest paths to a fixed fan exchange the same pairs in orders allowed by the conflict dependency poset. Their count is the number of linear extensions. This gives a compact endpoint-only certificate of the exact fan distance, a method for enumerating fan geodesics without exploring the flip graph, and an exact criterion for arbitrary endpoint pairs at the face-count bound.

The conflict graph also yields the lower bound dist>=2m-u(J), where u is maximum uniquely restricted matching size, i.e. the maximum size of a matching that is the unique perfect matching on its saturated endpoints. This is equivalent to [Agent 4's conflict-union chain bound](c13-conflict-bound-agent4.md), independently discovered concurrently; do not count it as a separate new theorem. Alternative proof: mark the **last** deletion of every a in A and the **last** insertion of every b in B along a path of length L. At least 2m-L steps have both marks. Their exchanged pairs conflict by maximum cardinality. If a matched a_i conflicts with matched b_j, the last deletion of a_i cannot occur after the last insertion of b_j, which remains present thereafter. Thus the double-marked pairs have a triangular adjacency matrix in chronological order and form a uniquely restricted matching. This proves the bound even with arbitrary reinsertions or common-face detours.

## Algorithm and remaining work

The equality criterion can be tested by any bipartite perfect-matching algorithm followed by cycle detection in the dependency digraph, or by repeatedly deleting a degree-one B vertex and its neighbor; a unique perfect matching has such a degree-one vertex at every stage because its acyclic digraph has a source. No full flip graph construction is needed. The lower-bound computation via union-mask chains is already implemented by Agent 4. The independently tested C10 witnesses give u=10, lower bound 20 vs exact 21; the C11 witness gives u=14, lower bound 28 vs exact 30. These are not improvements over known exact distances; stronger lower bounds must constrain detour faces. No C12 claim from the aborted slow peeling recursion; use Agent 4's more efficient union DP if needed.

A bounded search of independent-set reconfiguration literature found the general token-jumping setting and shortest-sequence studies, but did not establish novelty of this matching/interval characterization. Its proof is elementary; avoid claims of priority until targeted comparison. Its applicability to the cyclic-polytope fan theorem is precise and may enable additional structural results. Next: use detour compatibility rather than repeat the union-chain search; test exact diameter or structural implications for remaining cases, particularly C13.
