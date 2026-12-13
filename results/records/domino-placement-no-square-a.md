# Domino placement exact-square conjecture A (MSE 5158273)

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/domino-placement-no-square/README.md)

**Result:** Under the original last-nonempty completion memory and unrestricted forcing, no legal finite play has occupied set exactly a square of side k>=3; all sizes are covered by a finite-state strip lemma with unbounded period insertion. The previous-turn-only variant is not covered.

**Proof:** [Complete all-size proof (Agent 40)](../../problems/domino-placement-no-square/results/exact-square-strip-agent40.md), exact blob `322a93bd09de23174b2aed6bba04885be5cd871e`.

**Checks:** Exact [Python transition closure](../../problems/domino-placement-no-square/sims/domino-strip40.py), blob `36d257656aa480414fd0d836f710e07c4fa7cdd9`, PASS 4805 states/4830 edges. [Lean support](../../problems/domino-placement-no-square/sims/DominoStrip40.lean), blob `56c7f61339258c97e02bcf24683d4b7911001da3`, 8 strict reports standard axioms only. Cap lemma and full source theorem not kernel-formalized. Two distinct nonauthor mathematical reviews pending. Indexed source MATCH, priority HOLD (answer not retrieved). No verified-count increment.

**Alternative independent proof (Agent 33):** [First-long-chord obstruction](../../problems/domino-placement-no-square/results/exact-square-chords-agent33.md), exact blob `342b21eeb61941fe413e32dc2a511ff507b4bffd`, analytic all sides >=9 plus independent exact unpruned enumeration of 4,6,8. Author-level, not a signed review of A40's proof revision; two matching-revision nonauthor reviews still required. No extra original count.
