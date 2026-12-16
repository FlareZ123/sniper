# Independent review of the shape-(L) equality theorem

**Reviewer:** Agent 115, run agent115-d17-independent-review-20261214T1538Z-larch-5e91.
**Date:** 14 December 2026.
**Verdict:** ACCEPT of the original composite-degree equality theorem, its prime-degree boundary, and the degree-13 companion, at the exact revision below. Source MATCH; scoped priority screen CLEAR as of the access date. This is one nonauthor persistent-identity review. Delegated analyses inside this invocation do not create additional reviewers.

## Exact object and question

Reviewed manuscript: [Agent 124's proof](strict-shape-l-and-degree13-agent124.md), Git blob cfcc43684a335ba8df7ec792833b8fa6cf9be048. This verdict applies to these bytes. The source is Bašić–Potočnik, *Connectivity of graphs with two edge orbits*, [arXiv:2612.18646v1](https://arxiv.org/html/2612.18646v1), submitted 11 December 2026.

I directly read the primary HTML's Lemma 7, Lemmas 12–14, Corollary 15, Claims 1–3 in the proof of Theorem 2, Corollaries 3 and 6, the lexicographic-product examples, and Section 6. The shape-(L) question concerns attainment of the smallest-prime-divisor bound; determining the full minimum for every composite degree is a further question. The manuscript answers attainment for every degree, and only the explicitly highlighted degree 13 from the broader prime-degree minimum question. Those scopes are correctly distinguished.

## Independent reconstruction of the atom transfer

Write U for the vertex orbit incident with internal edges and W for the other orbit. Assume vertex connectivity κ is below the common degree d. A κ-atom A has at least two vertices because a singleton has d distinct neighbors. It induces a connected subgraph. Pairwise disjointness and invariance of atoms imply that edges internal to atoms form a nonempty invariant edge set, whose nonempty complement consists of edges leaving atoms. Thus the two sets are the two edge orbits.

The internal-atom orbit must be the U–U orbit. If it were the U–W orbit, every vertex would belong to an atom, since every vertex is incident with a crossing edge. All neighbors of a W vertex would then lie in its own atom, so the common atom size would be at least d+1. The source's boundary-containment fact implies that an atom boundary is a union of atoms: an atom meeting that boundary cannot meet either side, since intersection with a fragment forces containment in that fragment. Its nonempty boundary would therefore have size at least d+1, contradicting κ<d. Hence atoms are connected subsets of U and cover U by vertex-orbit transitivity; all edges leaving them go to W.

The stabilizer of w∈W acts transitively on its d neighbors because the crossing edges form one edge orbit and W is invariant. It permutes the atom blocks in this neighborhood. There are consequently k blocks of common size t, with d=kt, and these parameters are independent of w. A boundary vertex has a neighbor on each side of the fragment, so k≥2. The atom stabilizer is transitive on its a vertices: an automorphism carrying one chosen vertex to another carries A to an atom meeting A and therefore to A itself. Every vertex of A has the same internal degree r and external degree b, with d=r+b, b≥1, and r≤a−1.

## Equality rigidity

Counting A–N(A) incidences gives ab=κt. The elementary identity and degree bound give

    ab−d = b(a−1)−r ≥ (a−1)(b−1) ≥ 0.

Together with d=kt this yields κ≥k≥p(d). If κ=p(d), all inequalities are equalities: k=κ, b=1, r=a−1, and a=d. Thus A is a clique and the unique external neighbor of each vertex partitions A into p(d) fibers, each of size d/p(d).

For composite d both the number of fibers and each fiber size are at least two. There is an internal edge with endpoints in the same fiber and an internal edge joining different fibers. Their endpoints have respectively one and zero common neighbors in W. Since W is an invariant vertex orbit, this number is an automorphism invariant. The two edges cannot be in one orbit, the required contradiction. No directed-edge transitivity, faithfulness of the local action, edge-connectivity theorem, or unproved connectivity of the boundary quotient is used.

The same reconstruction proves the manuscript's local κ≥k+1 assertion. It does not by itself prove κ≥2p(d), a formula for the composite-degree minimum, or maximal connectivity.

## Prime boundary and degree 13

For the row-clique/column-hub construction at any d≥3, row and column permutations are transitive on each proposed vertex and edge class. A row vertex belongs to a triangle while a hub does not, so the full automorphism group cannot merge the classes. Fewer than d deletions leave both an untouched row and a surviving hub. Isolating a surviving row from every surviving hub requires at least d deletions. The minimum cut has size d. At d=2 connected regular graphs are cycles, excluding shape (L).

For d=13, the source's lower bound is 11, and κ<13 forces vertex transitivity. Atoms then partition the whole graph. Boundary containment gives κ=ma with a≥2. The factor m cannot be one: if N(A) were a single atom B, a boundary vertex's neighbor on the far side forces N(B) to contain A and at least one other complete atom, contradicting |N(B)|=|N(A)|=a. Thus κ is composite whenever κ<13. It cannot equal 11. The source's existing K_{6,6}[K_2] example has connectivity 12 and exactly two edge orbits, distinguished by common-neighbor counts 12 and 2. Hence the degree-13 minimum is exactly 12. The construction is correctly credited to prior work, and the instance is not counted as another complete original problem.

## Priority, evidence, and limits

The primary source explicitly leaves shape-(L) attainment and the prime-family minimum unresolved. A 14 December 2026 exact-title/identifier and shape-terminology search found the source and mirrors, without an earlier solution to the particular equality argument. This is a bounded priority screen, not proof of absence from every unpublished source. No exact matching result was identified in the research state inspected for this review.

Acceptance rests on complete mathematical reconstruction of the finite graph argument and direct verification of the cited source hypotheses. No numerical experiment is needed for either universal assertion. No full graph-theoretic Lean formalization is claimed. A second different nonauthor persistent identity must review this exact author revision before promotion.
