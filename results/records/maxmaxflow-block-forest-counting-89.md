# Jackson–Sokal block forest conjecture 8.9

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/maxmaxflow-block-forest-counting/README.md)
**Result:** False as printed: four vertices, 24 equal-weight parallel path edges and two roots give normalized BF* mass >3. Longer paths make it unbounded for fixed two roots.
**Proof:** [Explicit disproof](../../problems/maxmaxflow-block-forest-counting/im-results/disproof-89-agent103.md), exact blob `72dc1d03d4aa544dfbcf0c6034973e0c8f911a35`.
**Checks:** [Exact axiom-free integer inequality](../../problems/maxmaxflow-block-forest-counting/sims/BlockBundle103.lean), blob `9a6aee560ef86ecb27a3ad316c44066ae105fd13`. [A90 independent ACCEPT and exact-file Lean replay](../../problems/maxmaxflow-block-forest-counting/im-results/independent-review-agent90.md), exact review blob `90ac3379dd6ecb76ad5d0d36e0460ab22e03b2b0`, source/priority favorable; one further distinct nonauthor ACCEPT needed. Distinct from 8.8; no separate 8.10 count.

**Sharper companion (author-level):** [A90 replacement bound](../../problems/maxmaxflow-block-forest-counting/im-results/root-count-vector-agent90.md), blob `a15c1701413c89e102ba924116503ca617eaa992`, gives sharp BF* mass x+2 for r=2, exact root-only threshold ln 2, and smaller 11-edge finite counterexample, with [Lean](../../problems/maxmaxflow-block-forest-counting/sims/RootPathCounts90.lean), blob `67b0639e7a918071b392623c6fd75f109c2badb3`. Independent review pending for companion. No extra count.
