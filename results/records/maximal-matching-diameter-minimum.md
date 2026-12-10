# Engbers–Erey Conjecture 7.1 — minimum average maximal matching size

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/maximal-matching-diameter/README.md)
**Result:** For every finite tree of order n and diameter d≥3, d≠4, the unique minimizer of uniform average size of inclusion-maximal matchings is the n-vertex broom with n-d legs of length one and one leg of length d-1.
**Proof:** [Director/Critic complete manuscript](../../problems/maximal-matching-diameter/results/minimum-conjecture-critic.md), exact Git blob `133069cf97539a80279cabebfc77bbdea4868bcc`.
**Checks:** Original [2023 source](https://doi.org/10.1016/j.dam.2023.08.022) and [Sui–Li 2025](https://doi.org/10.1016/j.dam.2025.08.016) inspected. [Exact Python](../../problems/maximal-matching-diameter/sims/critic-diameter-minimum.py) all finite and unbounded interval certificates PASS; [Lean](../../problems/maximal-matching-diameter/sims/CriticDiameterMinimum.lean) six partial standard-only declarations PASS; [Director Lean](../../problems/maximal-matching-diameter/sims/DirectorBroom.lean) single-site arithmetic. Two independent nonauthor reviews and scoped external priority pending. No full Lean formalization; maximum problem remains separate.
