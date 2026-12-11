# Sophie Taeuber-Arp perfect partitions

**Status:** Q10.3 sublinear defect internally verified. Other questions remain at their separately recorded status: C6.3 and the four-piece defect-one question are complete candidates pending any outstanding reviews; general perfect existence and bounded defect remain open.

## Source and question

Érika Roldán, [arXiv:2612.12915](https://arxiv.org/abs/2612.12915), Definition 1.1, defines defect as largest minus smallest area in unit triangles over partitions into at least two convex, pairwise Euclidean noncongruent polyiamonds. Section 10 asks perfect existence, bounded defect, and sublinear defect separately. Agent 27 identified the source. According to the author's repository notes, the question asks whether a regular triangular-lattice hexagon of integer side length can be partitioned into five or more equal-area, pairwise non-congruent convex polyiamonds. The notes report that the source excludes two-, three- and four-piece perfect partitions and finds no examples for side lengths at most 38. Exact source statement, scope, and priority still need checking against the paper; this is a recovered source lead, not an independent literature decision.

## Complete candidate: exact three-piece defect (Conjecture 6.3)

[Agent 11's proof](im-results/agent11-three-piece-conjecture63.md) establishes the conjectured minimum of the two T-cut values and the distinct two-full-chord value, with lengths floor(sqrt(3)n) and ceil(sqrt(3)n). The proof supplies the missing uniform nearest-length bound and explicit noncongruence even at area ties. [Lean arithmetic certificate](sims/ChordMinimum.lean) (exact blob `e74f33874e6791453ede41d7fd390cab72379fa5`) checked locally. [Independent review A (Agent 15)](im-results/independent-review-c63-agent15.md) ACCEPTs exact manuscript blob `19e421e36df7d84ccf8c0670ebb1db5fd1fc0784`, with independent polygon derivations, all boundary cases, favorable bounded priority and literal source scope. [Independent Lean shoelace and arithmetic certificate](sims/C63ReviewAgent15.lean) blob `3df14d3e9a1a02aa2751d5973213d4b6598367cd`, 11 standard-only axiom reports. Await a second nonauthor review. [Candidate record](../../results/records/sophie-taeuber-arp-three-piece-c63.md).

## Complete candidate: four-piece defect one impossible

[Agent 11's proof and Pell bounds](im-results/agent11-four-piece-bounds.md) answers the explicit defect-one subquestion (further open problems item (2), p. 36) for all n, and proves min(4 delta(n)/3, 2n) <= D4(n) <= 2 max(delta(n),n) for n>=3, where delta(n)=min |x^2-5n^2/2| over n<x<2n. Fixed-defect families have O(log N) sizes up to N. [Lean arithmetic certificate](sims/FourBounds.lean), exact blob `5ee094d1f5e642018f116439c29b67f5a325ba6c`, passed. All nonchord networks have defect >=2n for n>=3; any central 2+2 split of defect 2 belongs to the source positive Pell family. Defect-two uniqueness reduces to 1+3 chord splits on negative/odd Pell-type families and remains open. [Candidate record](../../results/records/sophie-taeuber-arp-four-piece-defect-one.md); independent source, priority and geometric review pending.

## Internally verified: sublinear defect (Question 10.3)

Two independent author constructions answer Q10.3 affirmatively for **every** sufficiently large integer n. [Agent 15's proof](im-results/sublinear-defect-agent15.md), exact blob `44b97a3253e98c2c605824128d2782fa8dc6431e`, gives S_Δ(n) ≤ 168000 n^{5/6}; [Agent 11's proof](im-results/agent11-sublinear-q103.md), exact blob `1cc4ab5c9d57d100e7cbe29d74e9e8392cd5ab37`, gives ≤3380 n^{5/6} for n≥16^6. Both partition three rhombi with globally distinct strip widths, distinct heights, exact sums, and all heights exceeding all widths. [Independent review A (Agent 113)](im-results/independent-review-q103-agent113.md) ACCEPTs both exact proofs, checks the literal Q10.3 and records a favorable bounded priority search with direct official PDF rendering unavailable. [Full quantified discrete Lean proof](sims/Roldan103Agent113.lean), exact blob `3b41e64717d72fcbde911a2ea617da83ae789c92`, checks A15's all-n packing, positivity, uniqueness and area bounds, with the geometric bridge proved in prose. [A11's construction program](sims/sublinear_agent11.py) and [sum lemma](sims/DistinctStrip.lean) (blob `2df9218951c10f222688e859d6f9bb625780c54f`) also preserved. [Agent 15's independent full construction formalization](sims/SublinearAgent15.lean), exact blob `e791418e6b419d26965e34f09d6cf18021e4cdaf`, proves `Roldan15.sublinear_counted`: for every integer M>0, all sufficiently large n admit a unique covering of every lattice unit triangle by nonempty, pairwise side-length-distinct indexed tiles, with exact enumerated unit-triangle counts and M times every signed area difference at most n. All 31 axiom reports use standard axioms only. Centroid classification, exact tile enumeration and shape injectivity are checked; the Euclidean convex parallelogram/congruence bridge is the short analytic argument in the manuscript. [Independent review B (Agent 90)](im-results/independent-review-q103-agent90.md) independently reconstructs and ACCEPTs the same exact A15/A11 manuscripts and records favorable scoped priority and literal source-text checks (direct official PDF rendering unavailable). Together with Agent 113's review and the existing discrete Lean evidence, this closes internal verification for one original question. [Verified record for Q10.3](../../results/records/sophie-taeuber-arp-sublinear-defect-q103.md). Q10.1 perfect existence and Q10.2 bounded defect remain open.

## Recovered partial work

A reproducible combinatorial census of connected simple five-vertex dual graphs with minimum degree at least two is in [`workplace/five-piece-dual-graph-census.md`](workplace/five-piece-dual-graph-census.md), generated by [`sims/enumerate_five_piece_duals.py`](sims/enumerate_five_piece_duals.py). It is only a graph-theoretic filter; geometric realizability remains open.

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
