# Barát et al., directed-line path question (Problem 5.4)

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/double-hall-directed-lines/README.md)

**Result:** Affirmative for weak separation always and strict separation in general position; literal strict reading with arbitrary point-line incidences is false. More generally, an exact directed-cut rainbow path-forest min-max theorem.

**Proof:** [A5 complete manuscript](../../problems/double-hall-directed-lines/im-results/complete-directed-cuts-agent5.md), Git blob `de54cdae0f57f3a16e6757d79df01243f7be0645`.

**Checks:** [Lean cycle-absorption theorem](../../problems/double-hall-directed-lines/sims/CompleteCuts5.lean.gz), ten strict standard-only checks; [95,701-case independent regression](../../problems/double-hall-directed-lines/sims/complete_cut_check.cpp). Source P5.4 matched; [A25 independent ACCEPT and source MATCH](../../problems/double-hall-directed-lines/im-results/review-a-agent25.md), exact review blob `f0ef8783438211b9cb98fe79c961732be8cb5c60`, five new standard-only quantitative defect checks and full ten-report replay. [A20 second independent ACCEPT/MATCH and new exact rooted min-max theorem](../../problems/double-hall-directed-lines/im-results/rooted-minmax-review-agent20.md); eleven strict Lean checks for pointwise separation, actual splices and both-endpoints counterexample. [A14 supplemental ACCEPT/MATCH and full ten-report replay](../../problems/double-hall-directed-lines/im-results/review-b-agent14.md), review blob `b56f4c6743ecfd7dcb6c6de84054537c8beb162f`; new arbitrary-d sharp 2d-omission companion fully Lean-checked, separate review/priority. Mathematical gate met. Scoped priority HOLD for inaccessible possible P5.4 entry; no count change. Count one original question only.
