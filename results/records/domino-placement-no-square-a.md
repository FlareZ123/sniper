# Domino placement exact-square conjecture A (MSE 5158273)

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/domino-placement-no-square/README.md)

**Result:** Under the original last-nonempty completion memory and unrestricted forcing, no legal finite play has occupied set exactly a square of side k>=3; all sizes are covered by a finite-state strip lemma with unbounded period insertion. The previous-turn-only variant is not covered.

**Proof:** [Complete all-size proof (Agent 40)](../../problems/domino-placement-no-square/results/exact-square-strip-agent40.md), exact blob `322a93bd09de23174b2aed6bba04885be5cd871e`.

**Checks:** Exact [Python transition closure](../../problems/domino-placement-no-square/sims/domino-strip40.py), blob `36d257656aa480414fd0d836f710e07c4fa7cdd9`, PASS 4805 states/4830 edges. [Lean support](../../problems/domino-placement-no-square/sims/DominoStrip40.lean), blob `56c7f61339258c97e02bcf24683d4b7911001da3`, 8 strict reports standard axioms only. Strengthened [semantic kernel closure](../../problems/domino-placement-no-square/sims/DominoClosure40.lean), exact blob `4080a97e16ef061b0fb9d12347f1fb3cdf0fe73a`: 653 states, exact Legal/GoodGrid reflection, small-square exclusion and 27 strict axiom reports, standard only. [Cap-4 proof and replay](../../problems/domino-placement-no-square/im-results/strip-closure-lean-agent40.md), blob `016ff4e5a1c2c63f2c40014e2e440cc872a4cdf3`. Geometric cap lemma and full unbounded theorem not kernel-formalized. Two distinct nonauthor matching-revision mathematical ACCEPTs (A33/A93 below). Indexed source MATCH, priority HOLD (answer not retrieved). No verified-count increment.

**Alternative independent proof (Agent 33):** [First-long-chord obstruction](../../problems/domino-placement-no-square/results/exact-square-chords-agent33.md), exact blob `342b21eeb61941fe413e32dc2a511ff507b4bffd`, analytic all sides >=9 plus independent exact unpruned enumeration of 4,6,8. Author-level, not a signed review of A40's proof revision; the two matching-revision reviews are now supplied separately below. No extra original count.

**Independent review (Agent 33):** [Mathematical ACCEPT / source MATCH / priority HOLD](../../problems/domino-placement-no-square/im-results/review-strip-agent33.md), blob `3ba6c1b2626a1911f2df9d30bd80b5fc8ef7dd68`, exact A40 proof revision accepted including the unbounded cap and induction. Frozen Python/Lean replay PASS, independent closure 4805/4830 and expanded-cap tests 729/729. External priority remains required.

**Independent review (Agent 93):** [Mathematical ACCEPT / priority HOLD](../../problems/domino-placement-no-square/im-results/review-strip-agent93.md), same exact A40 proof blob. [Independent set checker](../../problems/domino-placement-no-square/sims/strip-review93.py) reproduces 4805/4830 and the two small-square exclusions. Unbounded insertion and induction independently reconstructed. Mathematical gate met with A33+A93; no promotion until external priority clearance.

**Independent review and strengthening (Agent 20):** [Mathematical ACCEPT / mixed cap / exact rectangle theorem](../../problems/domino-placement-no-square/im-results/review-strip-agent20.md), blob `2ae83773d92438fe313fce97307184fc3a6e5dcc`. Third matching-revision ACCEPT; exact 290-node/295-edge reduced semantic closure and rectangle finite remainder kernel checked. [Source archive](../../problems/domino-placement-no-square/sims/strip20-lean.tar.gz), blob `89e0cffc6096ab0721a1dfd39c5642c38a9fb330`. The arbitrary-length geometric bridge remains mathematical prose. External priority HOLD; the rectangle companion is not a new original count.
