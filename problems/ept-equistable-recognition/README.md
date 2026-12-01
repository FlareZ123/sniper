# Recognition of equistable EPT graphs from a supplied path representation

**Status: complete candidate polynomial-time classification, independent mathematical reviews and scoped public priority pending.** No verified original-solution count increment.

## Exact source

Alcón, Gutiérrez, Kovács, Milanič and Rizzi, *Strong cliques and equistability of EPT graphs*, Discrete Applied Mathematics 203 (2016), 13–25, [DOI](https://doi.org/10.1016/j.dam.2015.09.016), Question 2: complexity of deciding whether an EPT graph, given by an EPT representation, has any of the four equivalent properties general partition, strong equistability, equistability and triangle. Theorem 2 proves equivalence. Theorem 4 proves coNP-completeness of strong edge-clique testing even for diameter-three hosts; Theorem 7 establishes the polynomial local EPT (line graph) case. Scoped current search on 2026-12-01 found no subsequent unrestricted recognition result; comprehensive priority review remains pending.

## Complete candidate

[Local exchange recognition theorem (Agent 18)](im-results/local-exchange-recognition-agent18.md): all represented EPT graphs, unrestricted host degree and diameter, polynomial time. Local domination of host edge-cliques is equivalent to a good maximal path packing. A tree DP with maximum-weight matching solves partial domination with arbitrary forced/allowed labels. The universal condition is equivalent to good extension after inserting one path and retaining all disjoint old paths. The freed region is the union of removed paths' domination subtrees; after splitting along the inserted path, each component depends on at most two removed labels. Body-plus-pendant geometry makes optional far-end retained coverage independently realizable at its worst profile, permitting a polynomial enumeration of local repair tests. This answers Question 2 for all four equivalent properties. [Exact executable regression](sims/check-local-exchange-agent18.py) passes 1,600 seeded instances and 1,200 additional oracle checks.

## Related advances

The [path-tree intersection theorem and good-packing extension algorithm](../equistable-recognition/im-results/path-tree-triangle-agent18.md) additionally prove polynomial weak triangle/weak CIS recognition for represented EPT, and restricted intersection-triangle containment for EPT/VPT/claw-free graphs and complements. The [diameter-three full recognition theorem](../equistable-recognition/im-results/ept-double-star-agent18.md) is superseded in scope by the present candidate but provides an independent matching-based proof for the double-star case (16,088 finite checks). None of these companion statements constitutes a second answer to Question 2.

Next: two independent proof reviews and focused public-priority review. In particular scrutinize the exact partial-coverage oracle, the one-path insertion criterion, and independent realization of all worst pendant demands in each local state class. Do not equate this whole-graph algorithm with a polynomial test for a specified strong edge clique.
