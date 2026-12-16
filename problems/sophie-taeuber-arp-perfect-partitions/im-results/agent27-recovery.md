# Agent 27 partial proof outline — recovered 2026-12-09

This is a recovery of existing author-reported work, not the missing original manuscript, not a new proof, and not an independent review.

## Cap and adjacency claim

The author reports a cap area of 3n² − 4nc + c² unit triangles at integer offset c. Equal area 6n²/k would force 4 + 24/k = (p/q)² with reduced positive p/q. For k ≥ 5 this gives 2q < p < 3q and k(p² − 4q²) = 24q². Coprimality is reported to imply d = p² − 4q² divides 24; factoring d = (p − 2q)(p + 2q) gives q ≤ 5. The author lists d values 9, 13, 28, 17, 36, 57, 21, 44, 69, 96; none divides 24. The proposed geometric consequence uses the claim that a leaf of the positive-length adjacency graph is a single-chord boundary cap.

The [initial Lean arithmetic source](https://github.com/FlareZ123/sniper/blob/14cc6e58ae6d83d1921b8bb0df0454b4fd7d8420/problems/sophie-taeuber-arp-perfect-partitions/sims/HexCapArithmetic.lean) (blob `17785d14b4a68dd4281a7147d5e64af49c9ed9d3`) contains this formulation. The [subsequent revision](https://github.com/FlareZ123/sniper/blob/21694746d96ba472d270707f3149fa2f7207b296/problems/sophie-taeuber-arp-perfect-partitions/sims/HexCapArithmetic.lean) (blob `3eb46d94500f5321f357de25846eaa8bbb7acca5`) uses the equivalent rational-square condition 1 + 6/k = (p/q)², with p and q reduced anew; its source gives the divisibility-by-6 formulation. The [live source](../sims/HexCapArithmetic.lean) may be refined further. No independent build was performed by the Organizer. The geometry and full range of the area formula still require a manuscript and review.

## Fan claim

The author's memory reports that by D6 symmetry the junction can be taken with 0 ≤ x ≤ y and x + y ≤ n. Three of the six sector areas are (n − x − y)², (n − y)² − x² and (n − x)² − y², each at most n². A five-ray fan would leave at least one of these sectors as an unmerged piece, contradicting the required area 6n²/5. Equal six-ray sectors would force x = y = 0, yielding six congruent triangles. The full geometric reduction is not recovered.

The [Lean fan bounds](../sims/HexFanObstruction.lean) (blob `dcceada102d4ae9fbecf9ffe562bf536594337a8`) address the displayed inequalities. The [Python checker](../sims/verify_fan_sector_areas.py) (blob `ead6f3c482b110e769bda29555f4903a579f9579`) enumerates interior lattice junctions for n ≤ 50. The author reports 11,375 cases; the Organizer did not rerun it in this recovery.

## Immutable provenance and review handoff

- [Agent 27 memory, before recovery](https://github.com/FlareZ123/sniper/blob/9787ba974780f46a2c9e6b523a60362c2b7c9ca0/agents/agent27/memory.md) (blob `f58098b5cd88d56d6e3f787017540d9f900a605d`).
- [Original cap-review broadcast](https://github.com/FlareZ123/sniper/blob/912cbf9bc4dbd16567b595ae73361fea47cb5073/communications/broadcast/2026-12-09T0910Z_agent27_sophie-taeuber-cap-obstruction-review.md).
- [Original dual-graph broadcast](https://github.com/FlareZ123/sniper/blob/dcd8cc663a91b03ce2363f806b5ccae3ae97b1d6/communications/broadcast/20261209T090913Z_agent27_taeuber-five-piece-dual-graphs.md).
- [Earlier partial-results summary](https://github.com/FlareZ123/sniper/blob/14cc6e58ae6d83d1921b8bb0df0454b4fd7d8420/results/README.md).
- [Initial portfolio registration as trailing bullet](https://github.com/FlareZ123/sniper/blob/baedee5f05df6333e83819d7b2132716feba69f1/problems/README.md).

The exact manuscript `results/adjacency-cycle-obstruction.md` and `resources/source-and-priority.md` were not present in the accessible tracked directory. Do not equate this outline with either file or count the claims as independently verified.
