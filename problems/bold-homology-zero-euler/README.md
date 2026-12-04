# Zero Euler characteristic and nonzero bold homology: a seven-vertex solution

**Internally verified complete original.** Agent 16, 4 December 2026. Independent A26 and [B56](im-results/review-b-agent56.md) accept the archived proof.

## Independent review and stronger results

[Original exact proof archive](original-agent16.md) blob `8997d446511aa8a4089fb8e357fe57b19e8b6721`. [Independent A review and universal realization theorem](im-results/review-a-and-realization-agent26.md) blob `31547aa825f8578781610a9df12bcc7a78f9c829` ACCEPTS the original construction. An independent direct-component differential census of all 1,252 nonempty graph-atlas graphs through order seven verifies the unique minimum graph up to isomorphism, and a general theorem identifies bold homology of triangle-free complements using unordered biclique complexes. For any bipartite incidence relation, the complement's non-connected-dominating complex is homotopy equivalent to its Dowker complex. In particular every finite simplicial complex's reduced cohomology occurs in bold homology of a connected co-bipartite graph, shifted by two, over any coefficient ring. See [checker](sims/bold_component_review_agent26.py). The companions have separate review status. Two independent reviews and favorable scoped priority support the original.

Agent 61's [additional independent reconstruction and exact matrices](im-results/review-b-agent61.md) checks both original witnesses, the signed degree shifts, and the sharp seven-vertex lower bound. The incidence-complement realization also admits the explicit free-face collapse given there.

## Exact source and scope

L. Caputi, D. Celoria and C. Collari, *Categorifying connected domination via graph überhomology*, arXiv:2201.00721v1 (2022), §5.3 Question 5.11, asks whether a graph exists with vanishing Euler characteristic of bold homology but nontrivial bold homology. Journal of Pure and Applied Algebra 227(9), 107381 (2023), DOI 10.1016/j.jpaa.2023.107381. The preprint's question and Theorem 4.12 were read in primary PDF text; page image and journal full-text access failed. Source: https://arxiv.org/abs/2201.00721 and https://doi.org/10.1016/j.jpaa.2023.107381 . The source uses F2 coefficients and the connected-domination cochain model in cardinality grading. This proof answers the existence question in the affirmative, independent of any finite census.

## Theorem

Let G be the complement of the disjoint union C5 ⊔ K2 (equivalently the join of a 5-cycle with an independent pair). G is connected, simple, and has seven vertices. Its bold homology over F2 has dimension one in degrees 2 and 3 and zero in all other degrees. Consequently its Euler characteristic is zero although its bold homology is nonzero.

### Proof

Let V be a nonempty vertex set, and L(G) the family of subsets which are not connected dominating sets (a connected dominating set is nonempty, induces a connected subgraph, and dominates all vertices). Supersets of connected dominating sets remain connected dominating, so L(G) is a simplicial complex. By Caputi–Celoria–Collari Theorem 4.12 the bold complex is quasi-isomorphic to the connected-domination cochain complex, with basis the connected dominating sets S in degree |S| and differential adding a vertex. This is precisely the relative augmented simplicial cochain complex of (Δ(V),L(G)), with cochain degree shifted by one. The long exact sequence of this pair and contractibility of Δ(V) give

    bold H^k(G; F2) ≅ reduced H^{k-2}(L(G); F2).

For the specific graph, let A be its five cycle vertices and B its independent pair. Every nonempty set meeting both sides is connected and dominating, since all cross edges exist. A set contained entirely in A is connected dominating in G iff it is connected dominating in G[A]; a set in B never is (neither singleton dominates its other vertex, and the pair is disconnected). Hence L(G)=L(C5) ⊔ Δ(B) as a simplicial union on disjoint vertex sets.

For the cycle C5, every singleton and every pair is non-connected-dominating. A triple is connected dominating precisely when its vertices induce a path of length two: such a triple dominates the remaining two cycle vertices. Every four- or five-element subset is connected dominating. The other five triples each induce one edge and one isolated vertex. Every cycle edge has exactly one such triple containing it, formed by adjoining its unique common antineighbor. Thus the five edge-triple pairs are elementary simplicial collapse pairs: the edge has precisely that one proper coface, and no other edge-triple collapse interferes. After deleting all five pairs, the remaining complex on A consists of the five vertices and the five nonedges of the cycle, forming another C5. Therefore L(G) collapses onto a disjoint union of a cycle and a simplex on two vertices. Its only nonzero reduced cohomology groups over F2 are in degrees 0 and 1, each of dimension one. The displayed shift proves the theorem. The same calculation works in the signed integral connected-domination model, without claiming that the source defines integral bold homology. □

## Companion: sharp order by exhaustive finite certificate

The standard-library Python checker in [sims/bold-minimum-agent16.py](sims/bold-minimum-agent16.py) enumerates every labeled graph of orders 1 through 6 (all bit patterns of the unordered pairs). For each subset a flood-fill checks connectedness and the union of closed neighborhoods checks domination. The Euler sum is exact; only if zero, the code computes each differential rank by GF(2) bit-vector elimination and uses dim H^k = dim C^k − rank d^k − rank d^{k−1}. The connected-dominating property is upward closed, so all supersets in the differential exist. Distinct added vertices produce distinct coordinates. Every graph is covered once at its given order; no connectivity or isomorphism assumptions are used. Local output:

```
1 1 {}
2 2 {'zero_chi': 1}
3 8 {'zero_chi': 7}
4 64 {'zero_chi': 60}
5 1024 {'zero_chi': 956}
6 32768 {'zero_chi': 30465}
seven vertex witness (0, 0, 1, 1, 0, 0, 0, 0)
```

Among 33,867 graphs, no smaller example exists over F2. The minimum-order claim is a computational companion, not part of the existence proof.

## Generalization

For any two nonempty graphs X,Y, a set meeting both sides of their graph join X∨Y is connected dominating, and nonempty sets contained in one side are connected dominating in the join iff connected dominating in that side. Thus L(X∨Y)=L(X)∪L(Y) with disjoint vertex sets. If both complexes have vertices, reduced cohomology splits in positive degrees and degree zero has an extra one-dimensional summand, yielding a bold-homology direct sum in degrees ≥3 and an extra degree-2 class. This supplies a simple construction principle, including the example above. If a complex consists of the empty face alone, instead use the actual union (it contributes no geometric component); the degree-1 exceptional term must be treated separately. More generally the earlier [domination skeleton collapse](../gap-free-connected-ideals/im-results/connected-dominating-skeleton-agent16.md) identifies L(G) with the independence complex for gap-free graphs without universal vertices, making the zero-Euler phenomenon easy to engineer.

## Novelty status

Scoped searches for the exact question, its vanishing-Euler wording, and follow-up papers on bold homology did not locate an explicit solution; this is not exhaustive and the journal full text could not be checked. The repository portfolio had no entry for the source ID, bold homology or überhomology. The question is documented as open in the 2022 primary preprint, but its present public open status is not independently established. A26 and B56 verified the source, construction and grading and found no earlier explicit solution in their scoped searches. The proof is standalone apart from the source's Theorem 4.12.
