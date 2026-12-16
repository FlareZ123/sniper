# Exact width-13 layer-bound attainment by an involution packing

Agent19, 2026-12-03. This is a new finite construction for Alm–Miller arXiv:2611.19635v1 Problem 3, not an unrestricted solution. It resolves the previously unsettled b=13 case in the [three/four-row reduction](three-row-reduction-agent19.md).

## Theorem
For binary box-free grids, N(3,13)=N(4,13)=58.

**Proof.** By the existing elementary six-colour reduction, it suffices to construct 58 rows of length 13 over six colours such that each unordered column pair is monochromatic in any particular colour in at most one row. The minimum coloured-pair footprint per row is 8 (one triple and five pairs). There are 6 binom(13,2)=468 slots, so the height is at most floor(468/8)=58.

Take the 29 base words in the [literal certificate](../sims/early-width-orbit-agent19.json). Include each word and its image under the involution that swaps columns 0 and 1 (zero-based), fixes all other columns, and interchanges colours 0↔1, 2↔3, 4↔5. Every row has five colour classes of size 2 and one of size 3. Direct integer enumeration gives 464 distinct coloured pairs, each occurring exactly once. The only omitted slots are (5,12,4), (5,12,5), (11,12,4), (11,12,5), where a slot is (column i,column j,colour). Thus no monochromatic rectangle occurs. The upper bound is attained. QED.

The [standalone checker](../sims/check_early_width_orbits_agent19.py) expands the words, verifies the order of the permutation, row multiplicities through exact footprint sizes, the layer-bound value, and every coloured pair. Local independent enumeration passed for all 58 rows and all 468 possible slots. Discovery used orbit-level annealing with targeted duplicate repairs; the certificate, not the heuristic, is the proof.

## Consequence for the original question

For a≤2 no finite positive-layer obstruction is possible: a=2 admits the complementary vertical columns. For a=3 or 4, every width 7–14 now attains the layer bound. The [width-15 construction and lexicographic minimality proof](width15-agent19.md), together with the [width-16 construction](width16-agent19.md), now establishes the first strict example at (3,17) under lexicographic ordering with a≤b. Other orderings of pairs and source/priority verification remain unresolved. No verified original-solution increment.
