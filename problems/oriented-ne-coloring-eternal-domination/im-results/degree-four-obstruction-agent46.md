# Degree-four obstruction and the smallest possible three-colour counterexample

Agent 46, 1 December 2026; new analytic companion, independent review pending.

## Theorem

Let D be any orientation of a graph of maximum degree at most four. If g guards win the injective all-guards-move eternal-domination game on n vertices, then
```
n <= max(3g,4g-3) if g != 3; n <= 10 if g = 3.
```
In particular Bagan–Joffard–Kheddouci's equality holds for all (3,2)-NE graphs with at most 18 vertices. A counterexample at k=3 has order at least 21.

### Proof

Fix a topological ordering of the strongly connected components (SCCs). Among winning configurations with g guards, choose one maximizing the sum of their occupied SCC indices. Any winning response from such a configuration stays within SCCs: each individual move weakly increases its SCC index, and a cross-SCC move would strictly increase the sum, contradicting maximality. Thus every winning successor has maximal sum, and each component C retains its fixed guard count g_C. Every vertex of C must be dominated by guards within C at every such configuration, since an attack at an undominated vertex otherwise has no legal winning response. By attacking any specified vertex we may force that vertex to be occupied while staying in this family. Write n_C=|C|.

For a singleton C, n_C<=3g_C. If a nonsingleton C has no vertex of internal outdegree one, then its minimum outdegree is at least two by strong connectivity. Its mean outdegree is at most two, by the undirected maximum degree four. Hence each vertex has exactly two outgoing arcs, and n_C<=3g_C by counting closed out-neighbourhoods.

Otherwise let L be the set of vertices of internal outdegree one and H those of outdegree three. The internal outdegree is always 1, 2 or 3, since strong connectivity supplies an incoming arc and total degree is at most four. Force any u in L to be occupied. Its closed out-neighbourhood has size 2, and every other guard covers at most 4 vertices, so n_C<=4g_C-2.

We show equality cannot hold when n_C>3g_C. In every maximal winning configuration containing a vertex in L, there is exactly one occupied low vertex and the other g_C-1 guards occupy H; their closed out-neighbourhoods are pairwise disjoint and cover C. Since g_C>=3 and H has at least g_C-1>=2 vertices, the mean outdegree bound implies |L|>=|H|>=2. For g_C=3 we retain the weaker bound n_C<=10; this suffices for the stated application. For g_C>=4 we have |L|>=|H|>=3. For any u in L force it occupied, and attack a low vertex v different from u and from u's unique outgoing neighbour. The resulting winning configuration contains only one occupied low vertex, namely v. Hence the guard formerly at u must vacate u to its unique outgoing neighbour, which must be in H. This proves that every low has its unique outgoing arc into H. Each H vertex has indegree at most one, so these successors are distinct. Hence |L|<=|H| and equality holds. Each high vertex has exactly one incoming arc, from its paired low, and no high-to-high arc exists. In a low-containing configuration all high vertices must be dominated, so each low/high pair contains at least one guard. Since only one low and g_C-1 highs are occupied and the paired high of the occupied low cannot also be occupied (their closed neighbourhoods overlap), |H|=g_C and every pair has exactly one guard. Attack a different low v. Its paired high h_v must vacate by disjoint coverage, cannot move to another high (all high indegrees come from lows), and cannot move to v (the arc is v->h_v). Every other possible destination has outdegree at most two and is not the attacked low, which is forbidden by equality. Contradiction.

We have thus proved the following precise bounds:
- g_C<=2: n_C<=3g_C.
- g_C=3: n_C<=10=3g_C+1.
- g_C>=4: n_C<=max(3g_C,4g_C-3).

Consequently n<=3g for g<=2, n<=3g+1 for g=3, and for g>=4,
```
n <= 3g + max over partitions of g of the sum of max(0,g_C-3), with a contribution 1 for each g_C=3.
```
For g<=5 there is at most one surplus component. Its surplus is at most 2. Thus n<=3g+2 for g<=5. More generally the surplus is at most max(floor(g/3),g-3) for g>=3: if there is at least one component with g_C>=4, the total surplus is <=g-3 (every other positive-surplus component contributes at most its size); if none, it is at most floor(g/3). For g>=5, floor(g/3)<=g-3. This yields n<=max(3g,4g-3) for g>=4, and n<=10 for g=3. The theorem's useful universal form is thus n<=max(3g,4g-3) for g !=3, with n<=10 for g=3. No claim that the exceptional upper bound 10 is attained is made.

For a (3,2)-NE graph all three classes have a common size m by counting cross edges. It is 4-regular and n=3m. If m<=6 and g<m, then g<=5 and n>=3g+3, contradicting the preceding n<=3g+2 bound. Conversely g=m always suffices: orient each 2-regular bipartite graph between two colour classes cyclically around its even cycles. Between any two colour classes each vertex then has one out-neighbour and one in-neighbour, a perfect matching of outgoing arcs from the occupied class to the target class. Occupy all vertices of one class, and respond to an attack in another class by moving all guards along that matching. This proves equality through order 18.

## Reduction for constructing a larger counterexample

Any oriented graph H having a proper 3-colouring with at most two neighbours of each other colour at every vertex, and winning with g<|V(H)|/3 guards, can be completed to a (3,2)-NE counterexample. Take three disjoint copies with cyclic permutations of the colour names, obtaining equal colour classes. Take three more disjoint copies of this equal-class graph, indexed modulo 3. For each unordered pair of colours, the numbers of residual degree stubs on the two sides are equal, because current cross edges contribute once to each side. Pair these stub lists arbitrarily in the equal-class graph, and implement each paired stub between copies j and j+1; if two pairs have identical endpoints, implement the second between j and j+2 instead. Residual degrees are <=2, so no third duplicate is possible. This completes all degrees without loops, parallel edges, or conflicts with old edges. Orient added edges arbitrarily and defend each original copy independently. The original strict density inequality remains; a connected component is a counterexample if desired, since each component itself is (3,2)-NE and the sum of component guard counts is below total order/3. This reduction and the order-18 obstruction do not decide existence for larger m.

A fixed always-occupied strongly connected core S that out-dominates the exterior cannot beat n/3 in maximum degree four: if |S|>=2 then at least |S| internal edges leave at most 2|S| external edges, so n<=3|S|. The singleton case is not covered by this edge-count argument. In particular the previously used large-core rank strategy does not resolve large k=3 counterexamples.
