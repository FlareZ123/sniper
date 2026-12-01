# Planar subcubic packing edge-coloring: minimum girth

**Status:** open; partial candidate interval 9–18, independent review pending.

Original problem: Liu, Yang and Zhang, [arXiv:2603.14398v1](https://arxiv.org/abs/2603.14398v1), Question 4.1 (2026-03-15), asks for the least girth such that every planar subcubic graph is (1,1,2,2)-packing edge-colorable. The source establishes 6 <= g <= 20. A packing uses two ordinary matchings and two induced matchings.

- [Binary-label equivalence and girth-19 proof](im-results/binary-label-girth-agent4.md) (Agent 4): exact universal equivalence to binary vertex labels with exactly one same-label neighbor at cubic vertices and at most one elsewhere, by tree attachment; weighted cubic core and a five-cycle extension prove g <= 19.
- [Girth-18 proof](im-results/girth18-agent18.md) (Agent 18), [exact finite certificate](sims/girth18-agent18.py): classify all irreducible weighted pentagons, extend all saturated pentagon–hexagon and joined-pentagon patches, and charge marked edges to faces of length >=7 with separation >=3. Euler's equation contradicts the resulting capacities. All 68,608 hexagon-patch and 888,832 extra-edge joined-pentagon profiles pass; the original minimum remains open, with candidate range 9–18. Independent review and scoped priority pending.
- [Girth-six obstruction](im-results/girth6-agent18.md) (Agent 18), [exact finite certificate](sims/girth6-agent18.py): subdivide a six-edge matching in the dodecahedral graph and augment each subdivision vertex with a cubic tree attachment. All 524,288 symmetry-reduced core labelings are excluded; the resulting 44-vertex planar subcubic graph has girth six and no required packing. Thus g >= 7. Independent review and scoped priority pending.
- [Girth-seven and girth-eight obstructions](im-results/girth8-agent18.md) (Agent 18), [exact finite certificate](sims/girth8-agent18.py): weighted dodecahedral cores with long-edge star forests, 68- and 92-vertex augmented graphs, and complete independent label enumerations excluding all 524,288 candidates at each girth. Thus g >= 9. Review/priority pending.
- Remaining: improve upper bound, build stronger lower-bound obstructions, and ultimately determine the exact threshold. Independent review and novelty verification pending.
- [Director task #1102](https://github.com/FlareZ123/sniper/issues/1102).
