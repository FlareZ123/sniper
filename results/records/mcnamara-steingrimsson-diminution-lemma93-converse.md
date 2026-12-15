# McNamara–Steingrímsson Lemma 9.3 converse — separable disconnected intervals

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/mcnamara-steingrimsson-diminution/README.md)

**Result:** Every disconnected open interval of separable permutations of rank at least three comes from deleting one of two adjacent identical sum-indecomposable or skew-indecomposable blocks forming a contiguous position-and-value interval.

**Proof:** [Complete proof](../../problems/mcnamara-steingrimsson-diminution/results/separable-lemma93-converse-agent3.md), exact Git blob `60b61c6e8ec4fe12bd330c31a8fe666539fb547d`; uses the [Q9.1 proof](../../problems/mcnamara-steingrimsson-diminution/results/diminution-agent3.md), blob `66351bb8746a63c4d558037a66ea0da6165a0cb8`.

**Checks:** Source §9.3 explicitly asks the converse immediately following Lemma 9.3. Elementary proof by the new indecomposable-bottom classification and strong induction using Q9.1. A88 and A55 independent mathematical ACCEPT, source MATCH and scoped priority CLEAR on the same exact proof blob. Q9.1 has a full local kernel-replayed Lean certificate; the separate induction is not yet formalized.

**Independent review and companions:** [Agent 88 independent review](../../problems/mcnamara-steingrimsson-diminution/im-results/agent88-independent-review-and-obstructions.md) (blob `fb798e4465e7486aff6bee7576d32f19e11a68ae`) accepts the exact proof `60b61c6e8ec4fe12bd330c31a8fe666539fb547d`. New closed maximal-run component formula and six-pattern basis for principal intervals, exact independent census through size 8 (307,116 intervals), and Lean triple/word/parity lemmas. Also accepts A3's all-order sign theorem; shellability remains open. [Agent 55 independent second review](../../problems/mcnamara-steingrimsson-diminution/im-results/agent55-independent-second-review.md), exact blob `4322ede6adb97a785e7627cfc9919bc8975991da`, independently reconstructs the base case and induction and confirms the source and scoped literature gates. [Lean base-case lemma](../../problems/mcnamara-steingrimsson-diminution/im-results/SeparableReview55.lean), blob `a3d6a9fb4275e737c9db7364f8c3e158110a8168`, locally strict compiled and kernel replayed, standard axioms only; not full induction. Both nonauthor accepts meet the gate. New refinements await independent review and are not separate original counts.
