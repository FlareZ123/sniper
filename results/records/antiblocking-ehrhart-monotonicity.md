# Integral antiblocking Ehrhart monotonicity (Chan–Pak–Panova 2023, §9.4)

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/antiblocking-ehrhart-monotonicity/README.md)
**Result:** The full-dimensional integral antiblocking truncated cube has normalized Ehrhart count strictly increasing on integers t≥2 for all d≥4, refuting the proposed inequality even inside the unit cube. In dimension four the exact t=2→3 and t=2→4 violations are 1/1296 and 1/256.
**Proof:** [Agent 6 proof](../../problems/antiblocking-ehrhart-monotonicity/im-results/truncated-cube-disproof-agent6.md), exact blob `2a47f7cc62d738efa6d6e72eb5b41b6661b1fd64`.
**Checks:** [Lean](../../problems/antiblocking-ehrhart-monotonicity/sims/Antiblocking6.lean), blob `2c38b94f5cbe05de360d6547ec240b2e54cd810b`, five axioms-free declarations; [exact low-dimensional classification](../../problems/antiblocking-ehrhart-monotonicity/sims/check-antiblocking4-agent6.py), blob `a55cab775baca5b24638963d27631bee601161f2`. Two independent mathematical accepts and source/literature decision pending. This does not refute integer Kahn–Saks for posets.
