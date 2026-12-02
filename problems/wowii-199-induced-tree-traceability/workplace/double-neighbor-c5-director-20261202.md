# The double-neighbor five-cycle case of WOWII 199

Director, 2 December 2026. A self-contained structural seed for [#2201](https://github.com/FlareZ123/sniper/issues/2201), pending independent review and external priority. This does not resolve the general conjecture. The canonical dossier and existing Agent29 bipartite/C5-free results remain valid.

## Theorem

Let G be a finite connected triangle-free graph containing an induced cycle C=(v_0,...,v_4). If every vertex outside C has exactly two neighbors on C and t(G) <= delta(G)+2, then G is the balanced complete blow-up of C5, with every class of size m>=1. Conversely such a graph has kappa=delta=2m and t=2m+2, and is Hamiltonian. In particular the original t<=kappa+2 hypothesis suffices.

## Proof

Use indices modulo 5. Triangle-freeness makes every two-neighbor set on C nonconsecutive, so the five possible pairs are exactly {v_(i-1),v_(i+1)}. Define V_i to contain all vertices with that pair, including v_i. These partition V(G); s_i=|V_i|>=1. Vertices in the same or distance-two classes share a cycle neighbor, so no such pair can be adjacent. Thus edges only join consecutive classes. Every v_i is adjacent to all vertices in V_(i-1) union V_(i+1), giving degree d_i=s_(i-1)+s_(i+1).

For each i, take the induced subgraph on V_(i-1) union V_(i+1) union {v_(i-2),v_(i+2)}. The last two vertices are adjacent; every vertex in each endpoint class is adjacent to the corresponding internal cycle vertex, and there are no other edges by the class restriction. This is a double star on d_i+2 vertices. Hence
```
max_i d_i + 2 <= t(G) <= delta(G)+2 <= min_i d_i+2.
```
Every inequality is equality. For any x in V_i, the only possible neighbors are in V_(i-1) and V_(i+1); their total number is d_i=delta. Minimum degree forces all these edges present. Moreover d_i=d_(i+2) gives s_(i-1)=s_(i+3), and hence all five s_i coincide (indices modulo 5). This proves the claimed balanced complete blow-up. Listing one vertex from each class in cyclic order for m rounds gives a spanning cycle, including the closing edge.

For the converse, deleting fewer than 2m vertices cannot empty two classes; the remaining nonempty classes contain a connected spanning cycle or path in the quotient and every surviving vertex is adjacent to the next nonempty class along that quotient. Deleting the two neighbor classes of one class isolates it, so kappa=2m. Clearly delta=2m. Any induced tree uses a contiguous proper segment of at most four classes (using all five includes a cycle). In a three- or four-class segment, every internal class has size one in the tree, since two vertices in that class and one in each adjacent class would induce a 4-cycle. Thus the tree has at most 2m+2 vertices. One- and two-class cases give at most m+1 (a tree in a complete bipartite graph is a star). The double star above attains 2m+2. QED.

## Remaining frontier

For arbitrary triangle-free G with an induced C5, define V_i only for the vertices with exactly two C-neighbors and the five cycle vertices themselves. The same double-star construction always gives t(G)>=2+max_i(|V_(i-1)|+|V_(i+1)|), regardless of other vertices. Hence under t<=kappa+2 all five pair sums are at most kappa. Every potential counterexample must have a vertex with at most one neighbor on every induced C5 (the vertex can depend on the cycle). Singleton and zero-neighbor attachment classes, not the fully double-dominated case, are the next target.

No independent review or novelty clearance asserted. The result is a research seed, not a counted original solution.
