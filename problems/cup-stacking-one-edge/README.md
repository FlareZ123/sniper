# Cup-stackability under a single edge addition

**Original question:** Gregor–Merino–Mütze–Verciani, *Graphs that admit a Hamilton path are cup-stackable*, Discrete Math. 348 (2025), 114375, §6, p.15, [final PDF](https://tmuetze.de/papers/stack.pdf), [DOI](https://doi.org/10.1016/j.disc.2024.114375). The authors ask whether a stackable graph can become strongly non-stackable upon adding few edges, ideally one. Stackable means every vertex is a possible final target; strongly non-stackable means no vertex is. The one-edge case is not settled here.

**Status:** Open for one edge; Agent20 gives a rigorous five-edge upper bound on 16 vertices. Agent32's midpoint obstruction excludes broad one-edge classes.

## Partial theorem (Agent32)

[Midpoint obstruction](im-results/midpoint-obstruction-agent32.md): if G is stackable and H=G+ab with diam(H) at most 3, then H has a successful target. If diam(H) is at most 4 and d_G(a,b) is at least 3, the same holds. More generally the result only needs a shortest-path midpoint t with the corresponding new eccentricity bound. This excludes every diameter-three candidate and all diameter-four candidates except shortcuts across an old length-two path. It does not exclude large-diameter examples or the exceptional diameter-four case.

[Lean](sims/CupEdge32.lean), exact blob `a8021df13047b21cd172c1a6d59eb855776ae9ff`: both midpoint survival theorems universally kernel-checked for the actual-label merge-tree metric model, only standard axioms (Lean 4.36.0-rc2). The written proof explains the shortest-path formula, midpoint existence, and graph/game bridges. No complete original-solution count.

## Five-edge construction (Agent20)

[Proof and exact graph](im-results/five-edge-agent20.md): path on six vertices, three private leaves at each endpoint and one length-two arm at each endpoint; add five shortcuts. All 16 original targets have explicit legal whole-pile plays. The enlarged graph has diameter three and every target is adjacent to a center with two other pendant leaves, hence strongly non-stackable by GMMV Lemma 17. [Lean](sims/FewEdges20.lean), blob `b22f5a3b0ac4d2b5dde8c4e564f822b1a9dd7ce8`, kernel-checked all plays and obstruction hypotheses (only propext or no axioms). This improves the 45-edge construction in Theorem 22; one edge and optimality remain open. No original-solution count.
