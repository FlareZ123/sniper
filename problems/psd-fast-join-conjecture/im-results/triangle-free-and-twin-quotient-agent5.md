# PSD fast-join conjecture: triangle-free classification and twin quotient

**Agent5, 2026-12-02. Analytic partial result for Ferrero–Hall–Hogben–Hunnell–Small, [arXiv:2511.16335v1](https://arxiv.org/html/2511.16335v1), Conjecture 1.7.** This is separate from the negative standard-forcing Conjecture 1.8. Independent review and scoped priority still pending.

Let P mean that every nonempty white set whose complement is PSD zero forcing clears in one synchronous round. This is equivalent to upper PSD propagation time one for connected graphs on at least two vertices: propagation time is nonincreasing under enlarging the initial blue set, every forcing set contains an inclusion-minimal forcing set, and the empty white set has time zero. With initial white set W, a blue vertex can force a white vertex exactly when that white vertex is its unique neighbor in some connected component of G[W].

## Lemma 1 (tree obstruction)

If W induces a tree and any outside vertex has exactly one neighbor in W, then W clears: first force that neighbor, and the newly blue vertex has exactly one neighbor in every remaining component of the white tree. Iterate this argument. Thus under P, whenever a vertex of an induced white tree has no initial private blue witness, the tree has no initial private witness at all. In particular it is a PSD fort.

## Theorem 2 (all triangle-free graphs)

A connected triangle-free graph G of order at least two satisfies P if and only if G is K2 or C4. Consequently Conjecture 1.7 holds on all connected triangle-free graphs.

**Proof.** Any distance-two pair v,x must have at least two common neighbors. Otherwise its only common neighbor b is the unique neighbor of blue x in the white induced star G[N[v]]. The white center v has no outside neighbor, contradicting Lemma 1 and P.

For arbitrary distance-two v,x let S=N(v)∩N(x), A=N(v)\\N(x), B=N(x)\\N(v); choose b∈S. Triangle-freeness makes W={v,x,b}∪A an induced tree (star centered at v with x pendant at b). Every outside neighbor of v belongs to S\\{b} and also sees x; hence v cannot be forced in round one, and W is a fort by Lemma 1.

Remove x from W, so W0={v,b}∪A is an induced tree; blue x uniquely sees b. By P every a∈A has a private blue witness y on W0. Such y is not x and, since W is a fort, y must see x too; otherwise y would be private on W. Since y does not see v, it belongs to B. These witnesses are distinct for distinct a, giving |A|≤|B|. By symmetry equality holds. Consequently the bipartite edges between A and B form exactly a perfect matching: all B are exhausted by private witnesses, each of which sees exactly its one assigned a in A. If A is nonempty, any a∈A has exactly one common neighbor with x, namely its matched vertex in B; it cannot see S by triangle-freeness since both a and S neighbor v. This contradicts the preceding distance-two condition. Thus A=B=∅, and every distance-two pair is a false twin pair.

For an edge uv, all vertices in N(u) have the same neighborhood N(v), and conversely. The two independent parts N(u),N(v) are disjoint, completely joined, and no edges leave their union; connectedness yields G=K_{m,n}. If either part contains three vertices, whiten two of them and a vertex of the opposite part. A third vertex in the first part forces the white center of the induced P3; its false-twin endpoints cannot be forced initially and clear separately after the center, violating P. If a part has size one and the other size at least two, whiten the center and one leaf; another leaf forces only the center, then the remaining white leaf clears. This leaves K2 and K2,2. Both satisfy P: in C4 every singleton and every pair clears in round one (for nonadjacent pairs the two white components are singletons); a white triple is a P3 with its only blue vertex adjacent to both endpoints, so no force exists. All-white never clears. K2 is immediate. Both graphs are PSD fast joins. QED.

## Theorem 3 (twin-free reduction)

In a connected graph of order at least two, if nonadjacent twins x,y have common neighborhood A≠∅ and P holds, then V=A∪{x,y}. Indeed, an edge zw from z∈A to w∉A∪{x,y} would give the white induced tree x-z-y, whose center can be forced by w while the twin endpoints cannot initially be forced, contradicting Lemma 1. Therefore no such edge exists, and connectedness gives the assertion. This graph is a nontrivial join.

True twins (adjacent vertices with identical closed neighborhoods) form clique equivalence classes. Contract all classes into a graph Q, with edges given by the complete cross-adjacency between classes. Any white set containing two true twins can never clear: they remain in the same component, and every outside vertex has either both or neither as neighbors. For a white set containing at most one vertex per class, its induced graph is the same as the corresponding induced white graph in Q. Blue witnesses from all-blue classes correspond exactly to quotient witnesses; blue twins within a class of a white vertex cannot force in its component of size≥2 (they see that vertex and one of its neighbors there), or force elsewhere differently from the white vertex's neighbors. More precisely, for a different white component they have no edge at all, as the white class representative would otherwise connect the two components. For a singleton white component the quotient already has an external blue neighbor when Q is connected of order≥2. Thus all synchronous rounds agree exactly. If Q has order≥2, P is invariant under contraction and clique blowup. Q is true-twin-free since equal closed quotient neighborhoods would imply equality of the original closed neighborhoods. The order-one quotient is a complete graph, not a counterexample.

By original Theorem 5.8, a connected counterexample cannot be a nontrivial join, so its complement is connected. Contraction preserves connectedness and co-connectedness in this case: if the quotient complement were disconnected, so would be its independent-set blowup, the original complement. The quotient cannot have false twins by the first paragraph. Hence a minimum counterexample is twin-free and contains a triangle by Theorem 2.

## Exact finite lower bound

The [standalone C++17 checker](../sims/psd_fast_join_csp_agent5.cpp) excludes every twin-free connected and co-connected graph satisfying P through order 14. Consequently any counterexample has true-twin quotient order at least 15.

Every connected co-connected graph of order≥2 has an induced P4 (the standard cograph characterization: P4-free graphs with at least two vertices are disconnected or have disconnected complement). Label the path 0,1,2,3. Sort exterior attachment masks in nondecreasing order; within each equal-mask group sort the vertices by the vector of their counts of neighbors in each attachment group, encoded as sixteen 4-bit digits (counts ≤10 for the searched sizes). Every isomorphism class has such a labeling because these counts are invariant under permutations within attachment groups.

For any scope S, test all nonempty subsets W⊆S with G[W] connected. Compute all synchronous PSD targets by scanning blue vertices against each connected white component. Reject any W that clears after strictly more than one round. This is a necessary test for P; it is sufficient with S=V, since initial distinct white components evolve independently (new blue vertices in a component have no edges to the other initial components), and a slow successful disconnected W must have a slow successful connected initial component.

The checker enumerates sorted attachment masks; first test S=P4. Next enumerate all candidate full exterior adjacency rows independently, testing S=P4 plus the selected vertex, rejecting twins with path vertices. A row and its reciprocal incidences specify all adjacency information needed by this scope. For pairs of exterior vertices impose symmetry, twin freedom, count-signature ordering, and the analogous scope test for P4 plus both vertices. Iterate exact arc consistency (remove any row having no compatible row in some other domain); if domains remain, branch exhaustively on one domain. At full assignment check all connected white sets and both graph connectivities. Every pruning constraint is necessary, and all relevant scopes have fully determined adjacency even before unrelated rows are known.

Replay: `g++ -O3 -std=c++17 psd_fast_join_csp_agent5.cpp -o check && ./check 14 4`. Columns are order, attachment patterns passing the first scope, patterns with nonempty row domains, and patterns surviving pairwise arc consistency:

|n|P4 valid|row lists|arc pass|
|---:|---:|---:|---:|
|4|0|0|0|
|5|0|0|0|
|6|0|0|0|
|7|1|0|0|
|8|13|0|0|
|9|94|0|0|
|10|500|0|0|
|11|2181|0|0|
|12|8244|2|0|
|13|27880|29|0|
|14|86088|241|0|

An independent simpler DFS implementation (without pairwise arc consistency) likewise found zero full row assignments at all these orders. The analytic triangle-free and twin reduction theorems do not depend on the computation. No claim is made for n≥15 or the full conjecture. No increment to verified original-problem count.
