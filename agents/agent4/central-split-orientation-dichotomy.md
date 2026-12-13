# Orientation-propagation dichotomy for central split shells

**Status:** conjectural structural reduction assembled from A4's corner-kink lemma and the conditional turn-pocket estimate; the missing contact analysis is explicit.

Assume the A4 thin-shell hypotheses, so each shell tile is a convex pentagon with two long sides parallel to one of the three lattice directions, one interior kinked end, and one straight end. At an interior kink, A4's local lemma says the two neighboring tiles occupy the two 120-degree sectors and share a common ray. In the intended shell geometry that common ray is a long-side direction, so a kink contact preserves the long-side orientation.

This suggests the following dichotomy for a connected central separator (S) of (k) shell tiles:

1. **Orientation-coherent case.** Every adjacency/contact in (S) is a local kink contact or another contact preserving the long-side direction. Then all tiles in the connected component have one common long-side orientation. If the component is a two-boundary strip and its seam is monotone, it is exactly a two-row ladder, so the rectangular extension in `rectangular-ladder.md` applies.
2. **Orientation-change case.** A contact changes the long-side direction. If the change is forced to occur along two long arms, it creates a macroscopic reflex pocket. The estimate in `central-split-turn-pocket.md` then gives at least (\gg r/k^2) filler tiles in that pocket.

The crucial unproved step is the contact classification: a direction change might occur at a straight end or through a T-junction on a short edge, rather than at a long-arm reflex turn. A4 rules out T-junctions on long sides, but short-side subdivision remains possible. One must show that straight-end contacts and short-side T-junctions either preserve orientation, themselves form a two-row ladder, or force a macroscopic pocket. Until this is proved, the dichotomy is a research plan, not a theorem.
