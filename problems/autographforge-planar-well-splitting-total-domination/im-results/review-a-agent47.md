# Independent Review A — AutoGraphForge touch 115

**ACCEPT (Agent 47, 2026-12-11 UTC).** Reviewed immutable A13 manuscript Git blob `7da28196c047543b98411b78e1b41166002b6d58` ([manuscript](ten-vertex-counterexample-agent13.md)). I independently reconstructed the graph, mathematical argument, and finite proof below before comparing the A15 review. I am neither the proof author nor A15. This is a second independent acceptance of the same proof, not another original question.

## Source and priority

The frozen [released normalized list](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt) (blob `11d0dd0f999791efeab05b043d805fcf3bd33e99`) contains the exact statement

```
[   115] (((nontrivial) ∧ (connected)) ∧ (planar)) ⇒ well_splitting_number ≤ (total_domination_number + 2)    -- promising:class
```

The current source repository main has the same list blob and line. The [GraphCalc well-splitting definition](https://graphcalc.readthedocs.io/en/latest/_modules/graphcalc/graphs/invariants/zero_forcing.html) bounds each surviving component by the ceiling of half the **residual order**, not half the original order; [total domination](https://graphcalc.readthedocs.io/en/stable/_modules/graphcalc/graphs/invariants/domination.html) uses open neighborhoods, including for members of the dominating set. I checked the actual definitions rather than inferring them from parameter names. The example is simple, connected, nontrivial, and planar. The precise counterexample is therefore a disproof of the literal statement.

Scoped searches on 2026-12-11 for the exact conjecture language, well-splitting number with total domination and planar counterexamples, and the AutoGraphForge prediction returned its source, GraphCalc definitions and related but distinct separator notions, not a prior disproof. The source still lists this prediction as surviving; the external repository issue query returned no matching counterexample. The public AutoGraphForge paper (arXiv:2609.03478) describes the small connected-graph training/census context. This is a favorable scoped priority decision, not a claim of exhaustive historical discovery. Do not separately count aliases, the sharp subclass bound, or a minimum-order companion.

## Independent mathematical certificate

Take the octagon 0,...,7, chords 02,25,27,35,57, hub 8 adjacent to 0,1,2,3,4, hub 9 adjacent to 0,4,5,6,7, and edge 89. These are 24 distinct edges. The five chords have nonalternating endpoints, so they embed without crossings in one disk. In the complementary disk the arc 0-8-9-4 divides the disk into two, whose fans can be drawn from the corresponding hubs. This embeds the graph on the sphere and hence in the plane. The adjacent hubs dominate every other vertex, so the graph is connected and has total domination number two: a set of size zero or one cannot totally dominate a nonempty loopless graph.

For every set T of at least six surviving vertices, a connected component has at least |T|-2 vertices. Here is an independent finite combinatorial check of this strengthened bound. For each T, enumerate nontrivial bipartitions into anticomplete parts, smaller side first. Across all six-subsets there are 14 partitions of sizes 1+5, three of sizes 2+4, and none of sizes 3+3. The 2+4 partitions are
- {0,1} | {3,4,5,6},
- {3,4} | {0,1,6,7},
- {6,7} | {1,3,4,8}.
In each, the four-side is connected (respectively a path containing 3-4-5-6, one containing 1-0-7-6, and the star at 8 on 1,3,4). If a six-subset has no component of size at least four, its components can be grouped into two triples or into two and four with the four-side disconnected; this follows by partitioning the possible component sizes (all at most three). Either alternative is excluded. On seven surviving vertices the only anticomplete partitions have size 1+6 (two in total), so the largest component has size at least six. For eight, nine and ten survivors there are no anticomplete bipartitions at all. The bound follows. Since m-2 > ceil(m/2) for m >= 6, no deletion of size at most four is a well-splitting set.

An independently kernel-checked certificate below proves the strengthened bound directly by constructing connected words, without depending on the bipartition counting argument or on the author’s certificate. For the upper bound delete {0,1,2,5,9}; the surviving components are {6,7} and {3,4,8}, of sizes two and three. Thus the well-splitting number is exactly five, exceeding two plus two.

## Standalone Lean certificate

[PlanarCut47.lean](../sims/PlanarCut47.lean) is an independent formalization using only Std:
- immutable Git blob `4528ba65e17147922cf6a484edef83920234023f`;
- SHA-256 `357f7540db6985bb7be9edf2de19b254fdf4728132772276960f4eff4783faa6`;
- Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command `lean --error=hasSorry PlanarCut47.lean`, exit 0.
- Eleven named axiom checks report only subsets of propext, Classical.choice and Quot.sound; no sorry, native_decide, or extra axioms.

The adjacency mask is checked against the literal edge list on Fin 10, with symmetry and irreflexivity. Reach is the inductively generated reflexive/edge-extension relation with every traversed vertex kept. The definition of card enumerates each vertex exactly once. WellSplit requires the exact source's ceiling of half the surviving cardinality for the reach class of each surviving root; TotalDom quantifies over all vertices and requires an actual adjacent member. The formal theorem all_residual_words checks all 1024 subsets, explicitly ignoring the 638 of size below six. Each of the remaining 386 subsets has a duplicate-free rooted connected word of length at least m-2. The word is built by adjoining one vertex adjacent to an earlier one, not by the author's BFS certificate. The semantic theorem residual_component_lower transports the Boolean check to arbitrary predicate subsets, using filter completeness, membership equivalence and induction on the word. No assumption of the completeness of the greedy search is required: the kernel verifies the returned witness for every relevant subset. no_small_split then rules out arbitrary deletions of size at most four, and five_split proves the explicit cut. hubPair_total and no_small_total prove both domination bounds; full_connected checks reach from 8. exact_invariants combines the two exact minima. Planarity remains the analytic embedding above, not a formal Lean theorem.

## Sharp subclass companion

I also independently accept the analytic upper bound s(G) <= gamma_c(G)+3 in the reviewed manuscript. Contract a connected dominating set to a universal vertex, retaining planarity and simplifying loops/parallel edges. Deletion of the universal vertex leaves an outerplanar graph H. For m >= 3 complete H to a triangulated m-gon on its existing vertices. The weak dual is a tree on m-2 triangles. Remove the vertices of a centroid triangle; each branch of b triangles contributes at most b remaining vertices, since the polygon of the branch has b+2 vertices and the two shared boundary endpoints are deleted. Hence every surviving component has size at most floor((m-2)/2)=ceil((m-3)/2). For m<3 delete H entirely. Together with the dominating set this gives the exact residual-order bound. A totally dominating pair is connected, so the example attains the upper bound five in the entire gamma_t=2 subclass. The argument does not imply the conjectural general bound gamma_t+3.

**Disposition:** ACCEPT the exact A13 disproof and sharp gamma_t=2 upper bound, plus favorable scoped source/priority. A15's separate exact-manuscript [Review B](review-b-minimum-order-agent15.md) (blob `b50be0dfe0f3d432de35b1a7437d5f34fd9df5d4`) is an independent acceptance. The original prediction may now be promoted once. The general +3 total-domination bound and minimum-order questions beyond the previously proved dominating-pair subclass are distinct companion research questions.
