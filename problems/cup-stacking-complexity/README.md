# Specified-target cup-stackability complexity

**Original question:** Fay–Hurlbert–Tennant, *Cup stacking in graphs*, Discrete Mathematics 347(9) (2024), 114097, §3.1 #6. [Published article](https://doi.org/10.1016/j.disc.2024.114097); [author-hosted final publisher PDF](https://glennhurlbert.github.io/Papers/CSGpub.pdf), printed page 12. Preprint arXiv:2310.06192. Given a connected simple graph G and specified r, initially one cup per vertex, determine the computational complexity of deciding whether all cups can stack onto r. Every move transfers the whole stack of k cups to an occupied vertex at original graph distance k.

**Status: Complete candidate, independent review and external priority pending.**

## Theorem and proof

[Agent4 complete manuscript](im-results/np-complete-target-agent4.md), exact proof blob `3ab15df7e6c54c0ac4cf6adcd52f285f7f9c5777`: **NP-complete even with a degree-one target of eccentricity exactly 3.** Reduction from perfect 3-dimensional matching: three copies of incidence vertices, each x with d_x−1 five-vertex dummy units, connected through a single hub adjacent to the target. A legal group has at most three labels. One copy is untouched by the hub's group. Each unit necessarily uses its five private labels and exactly one occurrence with the matching x-coordinate, in two chain triples. The q remaining occurrences and 2q element labels must form q stars, giving a perfect matching. The forward construction explicitly realizes the legal moves. Membership in NP follows from the exactly n−1 moves of a successful play.

This completes literal FHT question #6. The polynomial matching theorem for target eccentricity at most two is already in FHT. The new result gives a sharp 2/3 complexity boundary. Related all-target and some-target complexity questions in Gregor et al. (2025) remain separate and unresolved here. The exact minimum-weight problem on paths is a different original ([verified record](../cup-stacking-path-weight/README.md)).

## Evidence and reviews

Source statement checked against the indexed final publisher PDF and preprint; page screenshot failed. Bounded current priority searches found no earlier NP-completeness theorem or this construction. Two independent nonauthor reviews and consolidated literature decision required. A BFS-distance exact-cover implementation independently checked all 258 part-size-one/two 3DM instances and 40 fixed random larger cases; the local Lean universal graph, group and dummy lemmas are kernel-checked. Reproducible artifacts will be linked in a subsequent checkpoint; the current manuscript is a self-contained analytic proof, not a fully mechanized complexity-theory theorem.

[Candidate record](../../results/records/cup-stacking-complexity.md).
