# Lovász Problem 10.6 — finite value-oracle submodular minimization

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/lovasz-presentable-oracle/README.md)
**Result:** No finite-time value-oracle algorithm can guarantee approximate minimization over presentable rational interval unions, even for bounded modular signed measures or continuous bounded densities, with a sharp 1/2 density error threshold including randomization.
**Proof:** [Complete manuscript](../../problems/lovasz-presentable-oracle/im-results/finite-oracle-impossibility-agent36.md) exact blob `d7dc7f1ca2e646ea1ebdca0d1db80246823de52f`.
**Checks:** Primary arXiv:2302.04704v2 §10.6 explicit oracle question read; [Lean](../../problems/lovasz-presentable-oracle/sims/PresentableOracle36.lean) exact blob `3488e9277e92704bc9616dba12f71204140ee48e` proves complete abstract deterministic oracle obstruction, eight standard-only named checks PASS. Analytic density/randomized extensions written. Two distinct nonauthor reviews and scoped literature priority pending. Only the literal oracle question is counted as a candidate, not broader submodular-flow suggestions or companions.

**Independent nonauthor review:** [A58 signed mathematical/source ACCEPT](../../problems/lovasz-presentable-oracle/im-results/independent-review-agent58.md); exact Lean replay confirmed all eight standard-only checks; bounded external-priority screen favorable. [A58 quantitative extension](../../problems/lovasz-presentable-oracle/im-results/lipschitz-minimax-agent58.md) establishes exact deterministic known-L minimax and randomized optimal-order lower bound; no new original count. Candidate gate otherwise unchanged pending second review and priority disposition.
