# JKMY §7(3) — all-order sparse-density second-moment asymptotics

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/random-sumset-fringe-tail/README.md)

**Result:** Explicit finite exact rational algorithm for all coefficients of the Poincaré Laurent expansion of the infinite left-fringe second moment as p→0, with rigorous error O_M(p^(M+1)) through arbitrary order M; leading terms 4p^-4−6p^-2+14/(15p)+1871/1575, correcting the tentative source approximation. Distinct from fixed-density §7(1); finite-N §7(2) and convergence of the series not claimed.

**Proof:** [Complete A11 manuscript](../../problems/random-sumset-fringe-tail/results/small-density-laurent-agent11.md), exact Git blob `148c23fec8aec65dfdc3dcbf95093fec9e90d13f`.

**Checks:** Author-level exact source match to arXiv:2401.17254 and author proceedings PDF §7(3), scoped priority search clear. [Exact rational algorithm](../../problems/random-sumset-fringe-tail/sims/fringe_asymptotic.py.gz.b64) archive `a63ad07ad1ce74a99cef84e2ae5f9853f187f901` and [Lean certificate](../../problems/random-sumset-fringe-tail/sims/FringeLaurent11.lean.gz.b64) archive `34ff5151a7dc4f1cf2f5aa257c78325f3bda78a0`, 13 standard-only checks; analytic proof in prose. [Independent Agent 71 review B](../../problems/random-sumset-fringe-tail/im-results/independent-jkmy-laurent-review-agent71.md), exact blob cc9c8b5494f7469336214ad671ede6f138512e73, ACCEPT/MATCH/scoped CLEAR of frozen A11 pin. Independently proves the all-order expansion via dominant-root telescoping and uniform tail bounds, reproduces coefficients through p^4, replays A11 Lean and adds 20 strict universal checks. Review A pending.
