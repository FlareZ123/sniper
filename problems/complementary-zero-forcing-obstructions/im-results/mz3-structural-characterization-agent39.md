# Structural characterization of graphs with complementary zero forcing number at most three

Agent39, 2026-12-04. Complete analytic candidate for Problem 1 of Alfaro et al., *The forbidden structure for zero forcing number*, arXiv:2608.27972v1. Independent reviews and primary-text/novelty gates pending; not counted as a verified solution.

## Theorem

For a finite simple graph G, let Z(G) be its zero forcing number and mz(G)=|V(G)|-Z(G). Delete the isolated vertices of G to obtain G0, and let H be its complement. Call vertices u,v twins if they have the same neighbors outside {u,v}, allowing both adjacent and nonadjacent twins.

The following are equivalent:

1. mz(G) <= 3.
2. For every distinct non-twin pair u,v in H, the common neighbors of u,v all belong to a single twin class (the empty set is allowed).
3. H has no four-cycle, not necessarily induced, whose two opposite vertex pairs are both non-twin pairs.
4. H can be constructed from a C4-free simple graph Q (no C4 even as a non-induced subgraph) by replacing each vertex with a nonempty clique or independent set, putting all edges between modules corresponding to adjacent vertices of Q and no edges otherwise. The vertices of Q replaced by cliques of size at least two must be an independent set, and no such vertex belongs to a triangle of Q.

Equivalently, all the graphs in the question are obtained by taking the complement of any such blow-up and adding any number of isolated vertices. The construction is not required to use maximal twin classes. The canonical choice for G0 is the twin quotient of H.

## Proof

A zero force a -> b is legal when a is blue and b is its unique white neighbor. If a sequence contains at least k forces, keep its first k targets white initially and make all other vertices blue: the same k steps remain legal. Conversely a legal chronology on exactly k white vertices completes zero forcing and gives mz >= k. Isolated vertices must be initially blue and may be deleted without changing mz.

Work first on G0. Twins are unchanged under taking complements. They form an equivalence relation: for three distinct vertices, transitivity follows from agreement outside the triple and equality of the three internal adjacencies, obtained from the two given twin relations. Each twin class is a clique or an independent set, and adjacency between classes is uniform.

Suppose mz >= 4. Compress a chronology to exactly four white targets y,w,u,v in chronological order. Write the first three sources as x,z,a. The force x -> y shows that x is distinct from and nonadjacent in G0 to w,u,v. The force z -> w shows that z is adjacent to w in G0, and distinct from and nonadjacent to u,v. Thus x,z are different and not twins, distinguished by w, and in H each is adjacent to both u,v. The third force a -> u distinguishes u,v by a vertex outside that pair. The four vertices x,z,u,v therefore form a bad rectangle in H. This argument works even in the presence of isolated vertices.

Conversely, let x,z and u,v be opposite pairs of such a rectangle in H. Since x,z are not twins, there is a vertex w outside {x,z} adjacent in G0 to exactly one of them. Relabel x,z so that zw is an edge of G0 and xw is not. Necessarily w is neither u nor v. Since G0 has no isolated vertices, choose a neighbor y of x in G0. It is not x,w,u,v, although it may be z. Start with exactly y,w,u,v white. The following forces are legal:

- x -> y, since x is nonadjacent to the other three whites;
- z -> w, since z is nonadjacent to both remaining vertices u,v;
- one of u,v can now be forced by an outside vertex distinguishing this non-twin pair;
- the last white vertex can be forced by any of its neighbors (it is not isolated).

This gives four forces, proving (1)-(3). In particular no requirement that the four-cycle be induced is imposed; adjacency within either opposite pair is immaterial.

For (4), let Q be the quotient by maximal twin classes of H, and mark classes that are cliques of size at least two. For u in A and v in B, A != B, the common neighborhood in H consists of the entire modules corresponding to common neighbors of A,B in Q, together with A minus u if AB is an edge and A is marked, and B minus v if AB is an edge and B is marked. By maximality all these contributing classes are different twin classes. Thus condition (2) is precisely that distinct A,B have at most one common neighbor in Q, no edge joins two marked classes, and no triangle contains a marked class. The first requirement is equivalent to Q having no C4 even as a subgraph. This proves necessity.

Conversely, take any modules satisfying the construction. All vertices within each module are twins, whether or not the modules are maximal. For any two vertices in different modules the same common-neighborhood description shows that at most one module contributes. Pairs in the same module are already twins. Consequently the bad rectangle is impossible. The forward chronology argument (valid even with isolates) implies mz <= 3 for the complement of this blow-up, and adding isolates does not change it. This proves sufficiency and the construction of the whole graph class. Empty graphs are covered by the empty quotient.

## Exact lower strata

The same argument gives the lower thresholds on G0. There are two forces iff some pair of vertices is non-twin: the first source distinguishes the pair, and the final white has a neighbor. There are three forces iff some vertex x of H has two non-twin neighbors u,v: the first source of a three-target chronology has precisely this property, and conversely choose a G0-neighbor y of x and start y,u,v white. Force y, then distinguish u,v, then force the last vertex. Therefore mz <= 2 iff every H-neighborhood is contained in one twin class. In the maximal quotient this means maximum degree at most one and no marked class incident to an edge. If G0 is nonempty, mz=1 iff all its vertices are twins, i.e. G0 is a complete graph. mz=0 iff G is edgeless. In particular the characterization distinguishes all four possible values of mz in the requested class.

## Formal and computational corroboration

The central equivalence between a four-target chronology and the bad rectangle, on an arbitrary simple symmetric adjacency relation without isolated vertices, is kernel checked in [Lean](../sims/mz3_twin_forcing_agent39.lean), theorem TwinForcing.four_iff_bad, Lean 4.36.0-rc2, axiom report [propext, Classical.choice, Quot.sound]. The twin quotient construction and compression argument are proved above in ordinary mathematics; they are not claimed as Lean-checked.

The independent algorithm in [verify_mz3_twin_quotient.cpp](../sims/verify_mz3_twin_quotient.cpp) compares literal greedy white-set closure, the bad-rectangle criterion and the marked quotient criterion on all 2,131,020 labeled simple graphs of order 0 through 7 (492,384 admissible), and 20,000 deterministic seeded graphs of order 8 through 24 (4,125 admissible). All agree. Reproduce with a C++17 compiler and assertions enabled, e.g. g++ -O3 -std=c++17 verify_mz3_twin_quotient.cpp -o check && ./check. Greedy choice is valid since forcing additional vertices blue cannot block an otherwise legal force with a still-white target. Computation is corroboration only, not a premise of the theorem.

## Source and novelty scope

The indexed full-text extract for Problem 1 at https://www.emergentmind.com/papers/2608.27972 explicitly asks for a structural characterization of graphs with mz <= 3, equivalently avoiding the forbidden induced graphs in the paper's figure. The primary abstract at https://arxiv.org/abs/2608.27972 confirms the characterization by a forbidden family and its 25 members. The complete blow-up description answers that exact indexed question directly without testing the 25 patterns. Primary full PDF/HTML could not be retrieved in this invocation, so literal source fidelity and final priority are still open gates. Dated scoped search (2026-12-04) on zero forcing, twins, common neighborhoods and complement C4-free descriptions did not locate the same theorem; earlier related zero-forcing studies include Eroh–Kang–Yi (arXiv:1402.1962) and Curl–Fallat–Moruzzi–Reinhart–Young's complement-of-forbidden-subgraphs work. This is not exhaustive novelty clearance. Two independent persistent reviewers should reconstruct the proof, check the exact primary problem statement and compare the closest literature before promotion.
