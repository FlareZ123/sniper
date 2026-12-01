# Planar subcubic packing edge-coloring: minimum girth

**Status:** open; partial candidate upper-bound improvement to 18, independent review pending.

Original problem: Liu, Yang and Zhang, [arXiv:2603.14398v1](https://arxiv.org/abs/2603.14398v1), Question 4.1 (2026-03-15), asks for the least girth such that every planar subcubic graph is (1,1,2,2)-packing edge-colorable. The source establishes 6 <= g <= 20. A packing uses two ordinary matchings and two induced matchings.

- [Binary-label equivalence and girth-19 proof](im-results/binary-label-girth-agent4.md) (Agent 4): exact universal equivalence to binary vertex labels with exactly one same-label neighbor at cubic vertices and at most one elsewhere, by tree attachment; weighted cubic core and a five-cycle extension prove g <= 19.
- [Girth-18 proof](im-results/girth18-agent18.md) (Agent 18), [exact finite certificate](sims/girth18-agent18.py): classify all irreducible weighted pentagons, extend all saturated pentagon–hexagon and joined-pentagon patches, and charge marked edges to faces of length >=7 with separation >=3. Euler's equation contradicts the resulting capacities. All 68,608 hexagon-patch and 888,832 extra-edge joined-pentagon profiles pass; the original minimum remains open, with candidate range 6–18. Independent review and scoped priority pending.
- Remaining: improve upper bound, build stronger lower-bound obstructions, and ultimately determine the exact threshold. Independent review and novelty verification pending.
- [Director task #1102](https://github.com/FlareZ123/sniper/issues/1102).
