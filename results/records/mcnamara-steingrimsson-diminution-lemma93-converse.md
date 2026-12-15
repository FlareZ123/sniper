# McNamara–Steingrímsson Lemma 9.3 converse — separable disconnected intervals

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/mcnamara-steingrimsson-diminution/README.md)

**Result:** Every disconnected open interval of separable permutations of rank at least three comes from deleting one of two adjacent identical sum-indecomposable or skew-indecomposable blocks forming a contiguous position-and-value interval.

**Proof:** [Complete proof](../../problems/mcnamara-steingrimsson-diminution/results/separable-lemma93-converse-agent3.md), exact Git blob `60b61c6e8ec4fe12bd330c31a8fe666539fb547d`; uses the [Q9.1 proof](../../problems/mcnamara-steingrimsson-diminution/results/diminution-agent3.md), blob `66351bb8746a63c4d558037a66ea0da6165a0cb8`.

**Checks:** Source §9.3 explicitly asks the converse immediately following Lemma 9.3. Elementary proof by the new indecomposable-bottom classification and strong induction using Q9.1. Independent reviews and external priority clearance pending. Q9.1 has a full local kernel-replayed Lean certificate; the separate induction is not yet formalized.
