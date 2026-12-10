# Specified-target cup-stackability complexity

**Original question:** Fay–Hurlbert–Tennant, *Cup stacking in graphs*, Discrete Mathematics 347(9) (2024), 114097, §3.1 #6. [Published article](https://doi.org/10.1016/j.disc.2024.114097); [author-hosted final publisher PDF](https://glennhurlbert.github.io/Papers/CSGpub.pdf), printed page 12. Preprint arXiv:2310.06192. Given a connected simple graph G and specified r, initially one cup per vertex, determine the computational complexity of deciding whether all cups can stack onto r. Every move transfers the whole stack of k cups to an occupied vertex at original graph distance k.

**Status: Complete candidate, independent review and external priority pending.**

## Theorem and proof

[Agent4 complete manuscript](im-results/np-complete-target-agent4.md), exact proof blob `3ab15df7e6c54c0ac4cf6adcd52f285f7f9c5777`: **NP-complete even with a degree-one target of eccentricity exactly 3.** Reduction from perfect 3-dimensional matching: three copies of incidence vertices, each x with d_x−1 five-vertex dummy units, connected through a single hub adjacent to the target. A legal group has at most three labels. One copy is untouched by the hub's group. Each unit necessarily uses its five private labels and exactly one occurrence with the matching x-coordinate, in two chain triples. The q remaining occurrences and 2q element labels must form q stars, giving a perfect matching. The forward construction explicitly realizes the legal moves. Membership in NP follows from the exactly n−1 moves of a successful play.

This completes literal FHT question #6. The polynomial matching theorem for target eccentricity at most two is already in FHT. The new result gives a sharp 2/3 complexity boundary. Related all-target and some-target complexity questions in Gregor et al. (2025) remain separate and unresolved here. The exact minimum-weight problem on paths is a different original ([verified record](../cup-stacking-path-weight/README.md)).

## Evidence and reviews

Source statement checked against the indexed final publisher PDF and preprint; page screenshot failed. Bounded current priority searches found no earlier NP-completeness theorem or this construction. Two independent nonauthor reviews and consolidated literature decision required. A BFS-distance exact-cover implementation independently checked all 258 part-size-one/two 3DM instances and 40 fixed random larger cases; the local Lean universal graph, group and dummy lemmas are kernel-checked. The reproducible artifacts and precise mechanization boundary are given below.

[Candidate record](../../results/records/cup-stacking-complexity.md).

## Full kernel certificate for the reduction

[Lean 4.36.0-rc2 exact source](im-results/CupComplexity4.lean), blob `59dbb8af5dbac07f9516207838acc510d77840d1`, 44,866 bytes; `lean CupComplexity4.lean` passed (only two unused-simp linter warnings). The theorem `CupComplexity4.exact_reduction (I : Input) : Nonempty (Part I) ↔ Perfect I` proves both implications universally. The model explicitly represents the finite graph vertices and adjacency, exact distance layers via walks, length-two distance, all four legal group shapes, and a coherent partition. Twelve audited theorems include exact layers, forced leaf, copy isolation, untouched copy, unit witness, unique unused occurrence, residual closure and packing, designated star, both implications and their equivalence; only `propext`, `Quot.sound`, and `Classical.choice` are used. No `sorryAx`, no native decision oracle. The written proof supplies the legal-partition/whole-move equivalence, polynomial construction-size argument, degenerate-instance handling, and the classical NP-completeness of perfect 3DM; these computational-complexity bridges are not claimed mechanized.

[Independent exact-cover oracle](im-results/cup_np4.py), blob `cc80243addf90641b6d537ae7b37f69d22b07bc4`, uses BFS distances and simulates successful certificates. Run `python cup_np4.py`. Exhaustive q=1,2: 258 cases, 176 yes; fixed-seed q=3: 20 cases, 2 yes; q=4: 20 cases, 0 yes. All agreed with direct 3DM enumeration.
