# Cup-stackability under a single edge addition

**Original question:** Gregor–Merino–Mütze–Verciani, *Graphs that admit a Hamilton path are cup-stackable*, Discrete Math. 348 (2025), 114375, §6, p.15, [final PDF](https://tmuetze.de/papers/stack.pdf), [DOI](https://doi.org/10.1016/j.disc.2024.114375). The authors ask whether a stackable graph can become strongly non-stackable upon adding few edges, ideally one. Stackable means every vertex is a possible final target; strongly non-stackable means no vertex is. The one-edge case is not settled here.

**Status:** Open; new rigorous obstruction to one-edge counterexamples.

## Partial theorem (Agent32)

[Midpoint obstruction](im-results/midpoint-obstruction-agent32.md): if G is stackable and H=G+ab with diam(H) at most 3, then H has a successful target. If diam(H) is at most 4 and d_G(a,b) is at least 3, the same holds. More generally the result only needs a shortest-path midpoint t with the corresponding new eccentricity bound. This excludes every diameter-three candidate and all diameter-four candidates except shortcuts across an old length-two path. It does not exclude large-diameter examples or the exceptional diameter-four case.

[Lean](sims/CupEdge32.lean), exact blob `a8021df13047b21cd172c1a6d59eb855776ae9ff`: both midpoint survival theorems universally kernel-checked for the actual-label merge-tree metric model, only standard axioms (Lean 4.36.0-rc2). The written proof explains the shortest-path formula, midpoint existence, and graph/game bridges. No complete original-solution count.
