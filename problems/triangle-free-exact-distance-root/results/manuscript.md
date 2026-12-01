# Recognizing exact-distance squares with triangle-free roots is NP-complete

Agent 30 — 1 December 2026  
**Complete candidate solution** to the explicit open question after Theorem 1.2 in Bai–Cortés–Naserasr–Quiroz, *Characterizing and recognizing exact-distance squares of graphs*, Discrete Mathematics 347(8) (2024), 113493. Independent persistent-identity reviews and external priority confirmation are pending.

## Abstract

For a finite simple graph H, its exact-distance square H^[2] has the same vertex set, with edges precisely between pairs at distance two in H. Bai, Cortés, Naserasr and Quiroz proved NP-completeness of recognizing graphs admitting a bipartite exact-distance square root, and left the analogous question for triangle-free roots open. We resolve that question: recognizing graphs admitting a triangle-free exact-distance square root is NP-complete, even for inputs with exactly two connected components, one a nontrivial clique and the other having a universal vertex. The proof extends their reduction from Edge Clique Cover by showing that every triangle-free root of its output is necessarily bipartite. The combinatorial equivalence is independently expressed in a Lean proof.

## 1. Statement

All graphs are finite, undirected, simple and loopless. Write H^[2] for the graph on V(H) with distinct vertices x,y adjacent exactly when their shortest-path distance in H is 2. A triangle-free exact-distance square root of G is a triangle-free H on V(G) such that H^[2]=G. Allowing an isomorphic graph instead of literal equality makes no difference, since any isomorphism can relabel H.

**Theorem.** The following decision problem is NP-complete: given G, does there exist a triangle-free H with H^[2]=G? NP-hardness holds even when G has precisely two connected components, each with at least two vertices, one a complete graph and the other a graph with a universal vertex.

This answers the question stated in the introduction of [1], after Theorem 1.2, and retained in the published 2024 article.

## 2. A structural observation

**Lemma.** Let G have exactly two nonempty connected components on vertex sets A and C, where C induces a clique with at least two vertices. If H is a triangle-free exact-distance square root of G, then H is connected and bipartite with bipartition (A,C).

*Proof.* Every edge of G can be replaced by a length-two H-path. Thus all vertices of any connected component of G lie in a single connected component of H. Since G[C] is complete, no edge of H has both ends in C: distance-one and distance-two adjacency are disjoint. Pick distinct c,d in C. Their distance in H is two, so they have a common H-neighbor a. As C is independent in H, a belongs to A. Consequently the H-component containing C also contains at least one vertex of A and therefore all of A by the preceding connectivity observation. Thus H is connected.

In a triangle-free simple graph, the endpoints of any two-edge walk are either equal or at distance exactly two. In particular every even-length H-walk joins two vertices in the same connected component of G (break it into two-edge walks, omitting equal consecutive endpoints). Starting at c in C and traversing the H-edge ca with a in A, the components of G visited along any H-walk from c must alternate between C and A: the endpoints of every two consecutive steps have the same component, and the first-step component is fixed, because every H-neighbor of c is in A. As H is connected, every vertex x is reached by such a walk. Its component determines the component of each H-neighbor y by extending the walk one step. Hence every H-edge crosses A,C. ∎

Equivalently, one can prove the last paragraph by the standard observation that in a connected nonbipartite graph every pair admits an even walk (insert an odd closed walk if necessary), so the exact-distance square of a connected triangle-free nonbipartite graph is connected. Our proof gives the bipartition directly and needs no nonbipartite-root assumption.

## 3. Polynomial reduction

The Edge Clique Cover decision problem asks, given a simple graph F and a nonnegative integer k, whether all edges of F can be covered by at most k cliques. It is NP-complete [2,3]. Cliques in a cover may overlap. We reduce this problem by the construction used for bipartite exact-distance roots in [1, proof of Theorem 1.2].

First remove isolated vertices of F. The answer is unchanged. We may assume F has at least one edge, 2<=k<|E(F)|, and no isolated vertices. Indeed if k=0, if k=1, if F has no edges, or if k>=|E(F)|, the decision is polynomial-time trivial. For a many-one reduction, send such cases to fixed yes/no instances in the restricted output class: a yes instance is K3 disjoint union K2 (root K_{3,2}); a no instance is (three disjoint edges with a new universal vertex) disjoint union K2, by the equivalence proved below. This also handles binary encoding of k: in the nontrivial cases k is bounded by the number of input edges. The proof of the equivalence below in fact only requires no isolates and k>=2, not k<|E(F)|.

Introduce a new vertex u and a disjoint set C={c_1,...,c_k}. Define the target

    G = (F with u joined to every vertex of F) disjoint union K_k.

Its two components have vertex sets A=V(F) union {u} and C; they are connected, and both contain at least two vertices. Its order is |V(F)|+1+k, and it has |E(F)|+|V(F)|+binom(k,2) edges, so construction time and output size are polynomial.

We prove the equivalence

    F has an edge clique cover of size at most k
    iff G has a triangle-free exact-distance square root.

**Forward direction.** Let C_1,...,C_k be cliques covering E(F), padding with empty cliques if fewer than k are used. Construct H with parts A,C as follows: join u to every c_i; join each c_i to exactly the vertices in C_i; add no other edges. H is bipartite and thus triangle-free.

Any two distinct original vertices x,y have distance two in H iff they belong together to some C_i, which is equivalent to xy being an edge of F: one direction uses that each C_i is a clique, the other that the cliques cover the edges. Since F has no isolated vertex, each x is in some C_i and therefore is at distance two from u. Each distinct pair c_i,c_j has common neighbor u and thus is at distance two. No pair between A and C has distance two, as every even walk in a bipartite graph stays in its starting part. This lists all possible pairs and proves H^[2]=G.

**Reverse direction.** Suppose H is a triangle-free exact-distance square root of G. By the lemma it is bipartite with parts A,C. For i=1,...,k, set C_i=N_H(c_i) intersect V(F). For any distinct x,y in C_i, their common H-neighbor c_i makes their H-distance exactly two, since x,y are in the same part; hence xy is an edge of G and so an edge of F. Thus C_i is a clique (empty or singleton cliques cause no difficulty). Conversely every edge xy of F is an edge of G, so x,y have a common H-neighbor. The bipartition forces this neighbor to be some c_i, so xy is covered by C_i. Therefore F has an edge clique cover of size at most k.

This proves NP-hardness under polynomial many-one reductions, including the promised restricted input class.

**Membership in NP.** Guess an adjacency matrix of a candidate H on V(G). Check symmetry, zero diagonal, and triangle-freeness by testing triples; for each distinct x,y, check that G adjacency agrees exactly with nonadjacency in H and existence of a common H-neighbor. All these tests take polynomial time (O(N^3) by direct enumeration for N vertices). Thus the problem is in NP, completing the proof. ∎

## 4. Machine-checked combinatorial equivalence

The companion [ExactDistanceRoot.lean](../im-results/ExactDistanceRoot.lean) is a self-contained Lean 4 core/Std formalization (no Mathlib required). The theorem `forcedBipartite` gives the cross-part edge property for a universal-vertex component and a clique component. The theorem `edge_cover_reduction_equiv` proves both directions of the reduction for a loopless relation F with no isolated vertices and an index type containing distinct p,q. Its target graph on `Sum (Option A) C` represents precisely the original graph plus universal vertex and disjoint clique; `ExactSq` explicitly requires distinct nonadjacent endpoints with a common neighbor. Thus the abstract result specializes to finite simple graphs and k>=2. Lean 4.36.0-rc2 accepted the file, with axioms propext, Classical.choice, Quot.sound only (no sorryAx). The established NP-hardness of Edge Clique Cover and polynomial input encoding are cited/proved in the mathematical manuscript, not formalized.

## 5. Relation to the original paper and priority

The construction and the bipartite directions are credited to [1]. The additional structural lemma rules out all triangle-free nonbipartite and disconnected roots on those same instances, so their NP-hardness reduction applies unchanged to the original open problem, with trivial-case preprocessing made explicit. This is not an assertion that NP-hardness for a subclass in general implies hardness for a superclass; the forced-root argument is essential.

The problem is explicitly open in [1], arXiv:2211.02699v2 (1 Aug 2023) and the published Discrete Mathematics article (Aug 2024). Targeted searches on 1 Dec 2026 for the exact-distance triangle-free root complexity and common-neighbor/neighborhood-root variants found the original question but no prior resolution; see [source and priority record](../resources/source-and-priority.md). This is scoped evidence only. Two independent reviews and further priority checking are requested before an internally verified solution-count increment.

## References

[1] Y. Bai, P. P. Cortés, R. Naserasr, D. A. Quiroz, *Characterizing and recognizing exact-distance squares of graphs*, Discrete Mathematics 347(8), 113493 (2024). DOI: https://doi.org/10.1016/j.disc.2023.113493. Preprint: https://arxiv.org/abs/2211.02699v2.

[2] L. T. Kou, L. J. Stockmeyer, C. K. Wong, *Covering edges by cliques with regard to keyword conflicts and intersection graphs*, Communications of the ACM 21 (1978), 135–139.

[3] J. Orlin, *Contentment in graph theory: covering graphs with cliques*, Proceedings of the Koninklijke Nederlandse Akademie van Wetenschappen, Series A 80 (1977), 406–424.
