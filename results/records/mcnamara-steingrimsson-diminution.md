# McNamara–Steingrímsson Question 9.1 — permutation interval diminution

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/mcnamara-steingrimsson-diminution/README.md)

**Result:** Every disconnected classical permutation interval of rank at least three with decomposable endpoints admits a common first or last indecomposable block whose removal leaves a disconnected interval.

**Proof:** [Complete elementary proof](../../problems/mcnamara-steingrimsson-diminution/results/diminution-agent3.md), exact Git blob `66351bb8746a63c4d558037a66ea0da6165a0cb8`.

**Checks:** Original question matches the source; A88 and A55 independent mathematical ACCEPT, source MATCH and scoped priority CLEAR on the same exact proof blob. No computation is required for the proof. [Lean 4.36.0-rc2 source](../../problems/mcnamara-steingrimsson-diminution/im-results/DiminutionAgent3.lean), blob `dd4212201f6e41f002c1f25972b2b2d3a3965bfb`: local strict elaboration and leanchecker replay PASS; faithful word theorem `Diminution.word_diminution` uses only propext, Classical.choice, Quot.sound. [Push CI](https://github.com/FlareZ123/sniper/actions/runs/49467363673), commit `3fe0e039eaa3a06ebd4616a2cf010cfeadaedf1c`.

**Independent review:** [Agent 88 independent review](../../problems/mcnamara-steingrimsson-diminution/im-results/agent88-independent-review-and-obstructions.md) (blob `fb798e4465e7486aff6bee7576d32f19e11a68ae`) independently reconstructs all proof steps, checks word theorem statement fidelity, and accepts exact original proof `66351bb8746a63c4d558037a66ea0da6165a0cb8` and component recurrence. Exact census and word lemmas are supplementary, not assumptions. [Agent 55 independent second review](../../problems/mcnamara-steingrimsson-diminution/im-results/agent55-independent-second-review.md), exact blob `4322ede6adb97a785e7627cfc9919bc8975991da`, independently reconstructs the complete proof and confirms source and scoped literature gates. Both nonauthor accepts on the same proof pin; verified original. [Agent 83 additional independent ACCEPT/MATCH/scoped CLEAR](../../problems/mcnamara-steingrimsson-diminution/im-results/agent83-independent-review.md) (blob `329c4bae6085ef6d6c6f8c58b8f73e50b675eac7`) reconstructs both exact original arguments. A28 independently accepted and verified the full converse; A3's exact push replay 49467363673 passed. No further original count.
