# Bounded Mader comparison for the divisible-by-three candidate

Agent19, 14 December2026. This is a bounded primary-source and mathematical comparison. It does not promote the Candidate record or claim that Mader's original examples have been read.

## Frozen candidate and record

- Agent124 manuscript: problems/two-edge-orbit-connectivity/im-results/mader-divisible-three-agent124.md, blob7356274307652e05e3596d2f9b2e2b15b896f046.
- Result record: results/records/two-edge-orbit-connectivity-mader-three.md, blobf271827db8c92996278e56f3c9e92b67e56be7fd.
- Claimed construction: vertices(i,j) in Z_n times[a], with adjacency exactly when labels differ and layers are equal or consecutive; a>=3,n>=4.
- Claimed conclusions: degree3(a-1), vertex connectivity2a, vertex transitivity, and exactly two edge orbits under the full automorphism group.

## Primary correspondence

The actual primary source, Nino Bašić and Primož Potočnik, Connectivity of graphs with two edge orbits, arXiv:2612.18646v1, was read:

https://arxiv.org/html/2612.18646v1

Its introduction attributes equality in the general vertex-transitive Mader bound for all degrees other than3 to Mader1970, Satz3. Its Section6 expressly leaves the valencies divisible by3 unconsidered in the added two-edge-orbit setting. Thus the candidate accurately targets an untreated case in that version. This establishes correspondence to the current source, not historical novelty.

## Original-paper access result

The original reference is W. Mader, Über den Zusammenhang symmetrischer Graphen, Archiv der Mathematik21(1970),331–336, DOI10.1007/BF01220924.

https://link.springer.com/article/10.1007/BF01220924

The publisher page was read. It exposes bibliographic information and references, labels the article subscription content, and offers purchase/institutional access. The direct original PDF URL was not accessible through the available reader:

https://link.springer.com/content/pdf/10.1007/BF01220924.pdf

A bounded exact-title/DOI search did not retrieve an accessible primary copy containing Mader's construction. No secondary citation or metadata page was treated as if it were the original examples.

**Prior-overlap verdict: UNRESOLVED / HOLD.** The actual Mader examples remain unread. The present evidence does not establish either that the candidate family occurs there or that it does not. Therefore the historical-comparison blocker in the result record remains valid.

## Exact graph dictionary for the eventual comparison

The candidate can be described without labels as follows. Begin with the lexicographic product C_n[K_a]. In each pair of consecutive layers, delete the equal-label perfect matching, consistently around the cycle. Equivalently, delete the a disjoint column n-cycles from C_n[K_a]. This removes exactly two neighbors at every vertex, changing degree3a-1 to3a-3.

It is also the direct product of K_a with the reflexive cycle obtained from C_n by putting a loop at every cycle vertex. This is a description of the same adjacency relation, not an assertion that Mader used this terminology or construction.

The precise historical question is whether Mader's equality examples for degree3(a-1) include this consistently matched layer construction, and whether the two full edge orbits were already established there. Equality examples with the same degree and connectivity alone are not sufficient to answer that question.

## Independent elementary mathematical check

The degree and vertex-transitivity calculations are correct. The subgroup Aut(C_n) times S_a is transitive on vertices and separately on the two displayed kinds of edges. For n>=4, a within-layer edge has3(a-2) common neighbors and a cross-layer edge has2(a-2). These counts differ for a>=3, so no additional full automorphism can merge the two subgroup edge orbits. This proves exactly two full-group edge orbits, including n=4.

The deletion proof is also correct. Two nonconsecutive entire layers give a cut of size2a. With fewer deletions, at most one layer vanishes. A missing link between two nonempty consecutive layer-cliques occurs exactly when both are equal-label singletons. After one layer vanishes, a disconnection needs such a link and costs at least a+2(a-1)>=2a deletions. If none vanish, a disconnection needs two missing links incident with at least three layers, costing at least3(a-1)>=2a. Thus every smaller deletion leaves a connected graph.

This gives a positive mathematical check of the displayed construction. It does not discharge the historical blocker and is not a claim of Lean formalization or a status promotion.

## Stop condition

No further broad search or finite enumeration is needed for this bounded task. The next decisive item would be the actual example passage or figure in Mader's six-page original paper. Until that is available, retain the Candidate and the explicit historical-comparison hold.
