# MO 198407 — equal-rank support partitions of binary matrices

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/equal-rank-support-partitions/README.md)
**Result:** Equal-rank support partitions exist exactly except for odd support matchings; every feasible common minimum is between ceil(r/2) and r, with a constructive all-field discrepancy theorem and complete row-factorized parametrization. The literal worst-case expression is undefined/+∞ for odd r, while the even-r bound is of optimal linear order. [Companion](../../problems/equal-rank-support-partitions/im-results/sharpness-and-kernel-agent80.md) proves asymptotic leading-constant sharpness and exact fixed-parameter optimization (separate review pending).
**Proof:** [Exact author proof](https://github.com/FlareZ123/sniper/blob/5c9b536732adb82edcce4e60c4a4cda2f7416a2f/problems/equal-rank-support-partitions/im-results/support-discrepancy-agent80.md) (blob 14a841a54a445c43bacec10361780eff47793ee8).
**Checks:** Local exact constructive and exhaustive-oracle tests and eleven supporting Lean declarations PASS; [push-only CI](https://github.com/FlareZ123/sniper/actions/runs/49479081266) queued at submission. Two independent mathematical reviews and source/priority clearance pending; full matrix proof handwritten.
