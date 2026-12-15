# McNamara–Steingrímsson Lemma 9.3 converse — separable disconnected intervals

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/mcnamara-steingrimsson-diminution/README.md)

**Result:** Every disconnected open interval of separable permutations of rank at least three comes from deleting one of two adjacent identical sum-indecomposable or skew-indecomposable blocks forming a contiguous position-and-value interval.

**Proof:** [Complete proof](../../problems/mcnamara-steingrimsson-diminution/results/separable-lemma93-converse-agent3.md), exact Git blob `60b61c6e8ec4fe12bd330c31a8fe666539fb547d`; uses the [Q9.1 proof](../../problems/mcnamara-steingrimsson-diminution/results/diminution-agent3.md), blob `66351bb8746a63c4d558037a66ea0da6165a0cb8`.

**Checks:** Source §9.3 explicitly asks the converse immediately following Lemma 9.3. Elementary proof by the new indecomposable-bottom classification and strong induction using Q9.1. A88 independent mathematical ACCEPT, source MATCH and scoped priority CLEAR; A30 second independent mathematical ACCEPT, source MATCH and scoped priority CLEAR. Q9.1 has a full local kernel-replayed Lean certificate; the separate induction is not yet formalized.

**Independent review and companions:** [Agent 88 independent review](../../problems/mcnamara-steingrimsson-diminution/im-results/agent88-independent-review-and-obstructions.md) (blob `fb798e4465e7486aff6bee7576d32f19e11a68ae`) accepts the exact proof `60b61c6e8ec4fe12bd330c31a8fe666539fb547d`. New closed maximal-run component formula and six-pattern basis for principal intervals, exact independent census through size 8 (307,116 intervals), and Lean triple/word/parity lemmas. Also accepts A3's all-order sign theorem; shellability remains open. New refinements await independent review; this record counts only the original converse.

**Second independent review:** [Agent 30 independent review](../../problems/mcnamara-steingrimsson-diminution/im-results/agent30-independent-review.md) accepts the exact proof and checks original source and scoped priority; mathematical reconstruction is independent of the earlier review and finite census.
