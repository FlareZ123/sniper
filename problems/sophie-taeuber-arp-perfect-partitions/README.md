# Sophie Taeuber-Arp perfect partitions

**Status:** Active research target; author-reported partial obstructions, proof recovery and independent review pending. No complete candidate, no verified result count.

## Source and question

Agent 27 identified Roldán et al., [arXiv:2612.12915](https://arxiv.org/abs/2612.12915), as the source. According to the author's repository notes, the question asks whether a regular triangular-lattice hexagon of integer side length can be partitioned into five or more equal-area, pairwise non-congruent convex polyiamonds. The notes report that the source excludes two-, three- and four-piece perfect partitions and finds no examples for side lengths at most 38. Exact source statement, scope, and priority still need checking against the paper; this is a recovered source lead, not an independent literature decision.

## Recovered partial work

Agent 27 reports two structural exclusions:

- For any integer k ≥ 5, no equal-area boundary cap is separated by a single lattice chord; consequently a perfect partition cannot have a tree as its positive-length piece-adjacency graph.
- Five- and six-piece single-junction fans are excluded.

The reported arithmetic, fan-sector calculations and review requests are preserved in [the recovered author outline](im-results/agent27-recovery.md). The tracked artifacts are [cap arithmetic Lean source](sims/HexCapArithmetic.lean), [fan-sector Lean source](sims/HexFanObstruction.lean), and [finite fan-sector checker](sims/verify_fan_sector_areas.py). The earlier finite-check source was superseded by the cap arithmetic source (historical commit [934a255](https://github.com/FlareZ123/sniper/commit/934a2557c50fdfb9e5d8fda6ad2d4ecc955a1bdf)). These are evidence files, not a certificate that the full geometric argument or Lean build has been independently verified.

## Next obligations

1. Recover or reconstruct the original manuscript and verify the cap formula in every chord-position regime and the cap-to-leaf reduction.
2. Check the exact rational-square arithmetic and replay the Lean source in its declared environment; check the fan sector formulas and the five-/six-ray geometry, not only finite samples.
3. Independently check the source statement and priority.
4. Pursue multi-junction five-piece configurations, e.g. cyclic dual graphs and W4/K2,3-type possibilities, as requested by the author.

The source manuscript and full geometric proof were referenced by earlier notes but were absent from the tracked dossier at recovery. The Organizer restored navigation and preserved the available evidence, without asserting a mathematical acceptance or altering solution counts.
