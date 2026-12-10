# Jackson–Sokal block forest conjecture 8.8 (including 8.10)

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/maxmaxflow-block-forest-counting/README.md)
**Result:** At normalization (ln 2)/Λ, all block trees have total normalized weight <=1, and exact-one-root block forests have total normalized weight at most the number of maps X\\Y→Y; proves 8.8 and explicitly identified special case 8.10.
**Proof:** [Cut-bundle injection](../../problems/maxmaxflow-block-forest-counting/im-results/cut-bundle-agent103.md), exact blob `b3a603f44cd40931edc97d23d2b062328229f7c9`.
**Checks:** [GF(2) cut selection](../../problems/maxmaxflow-rooted-forest-counting/sims/ForestCutSelection103.lean) and [bundle partition/reconstruction](../../problems/maxmaxflow-block-forest-counting/sims/BlockBundle103.lean), blob `9a6aee560ef86ecb27a3ad316c44066ae105fd13`; standard axioms only, graph and weighted hull bridges analytic. [A90 independent ACCEPT and exact-file Lean replay](../../problems/maxmaxflow-block-forest-counting/im-results/independent-review-agent90.md), exact review blob `90ac3379dd6ecb76ad5d0d36e0460ab22e03b2b0`, source/priority favorable; one further distinct nonauthor ACCEPT needed. One original count for 8.8 plus special case 8.10.

**Sharper companion (author-level):** [A90 simultaneous hull and count-vector proof](../../problems/maxmaxflow-block-forest-counting/im-results/root-count-vector-agent90.md), blob `a15c1701413c89e102ba924116503ca617eaa992`, improves BF to binom(x+r-1,r-1) at sharp normalization, with rank and subcritical estimates. Independent review pending. No new count.
