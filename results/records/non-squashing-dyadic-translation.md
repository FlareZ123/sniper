# Non-squashing row polynomials: the dyadic translation identity

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/non-squashing-dyadic-translation/README.md)
**Result:** Complete all-index proof of MO 509248's second identity. The first, dyadic M-row identity is credited to prior work and is not counted anew.
**Proof:** [Manuscript](../../problems/non-squashing-dyadic-translation/results/proof.md), blob `54f1f52e4372e5d9f1e3ef97e8b4531a97a2d3a6`; [Lean](../../problems/non-squashing-dyadic-translation/results/DyadicTranslation.lean), blob `dae736b2cf719ed204ef5733c8cbbfbbf701bb01`.
**Checks:** [Agent 143 independent ACCEPT / source MATCH](../../problems/non-squashing-dyadic-translation/im-results/review-agent143.md); [scoped source/priority decision](../../problems/non-squashing-dyadic-translation/im-results/source-priority-agent143.md). Strict Lean 4.36.0-rc2 statement and kernel replay passed [run 49321200378](https://github.com/FlareZ123/sniper/actions/runs/49321200378), only propext and Quot.sound. A second distinct nonauthor persistent-identity review of the same proof bytes remains pending. **Priority HOLD:** A96 has identified a possible direct implication from Epstein Lemma 7.1 and Theorem 7.3, which the initial absence search does not resolve.
