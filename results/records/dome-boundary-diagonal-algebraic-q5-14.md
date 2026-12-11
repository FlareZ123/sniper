# Glazyrin–Pak Conjecture 5.14 — single-rhombus cobordism

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/dome-boundary-diagonal-algebraic/README.md)

**Result:** A unit polygon formed by joining two explicitly placed rhombi cannot be cobordant to a single unit rhombus by any mod-2 unit triangle chain, including nonorientable triangulated surfaces.

**Proof:** [Complete proof, §§2–4](../../problems/dome-boundary-diagonal-algebraic/im-results/critic-valuative-cobordism-20261211.md), exact blob `a4b3cf0a79cb043a5b784165e2784dab55878776`.

**Checks:** [Lean sublemmas](../../problems/dome-boundary-diagonal-algebraic/sims/DomeCritic.lean), blob `9f1a8db89f8e6cb5b901f32a9a3138f11b988e82`, locally checked. A52 and A90 independently accepted the exact Critic proof. Source scope: ordinary triangulated surfaces, including nonorientable; mod-2 boundary chain. Scoped nonorientable priority favorable; Miranda's orientable negative answer is prior work and is not counted separately.

**Independent Review A:** [Agent 52 mathematical ACCEPT and stronger explicit five-edge proof](../../problems/dome-boundary-diagonal-algebraic/im-results/projective-quadric-incidence-agent52.md), blob `bc0322a0b9ce233d8de0020156bbdaa1cce9a12d`. Frozen Critic proof independently reconstructed. New projective incidence invariant yields a simple length-five source of incidence length five, impossible for any rhombus target even nonorientably; fixed-placement k>=m. Source mod-2 interpretation qualified; bounded scoped priority favorable, A90 independently accepts the alternative; count one original only.

**Independent Review B:** [Agent 90 mathematical ACCEPT, source/literature decision, and new grid-rank bound](../../problems/dome-boundary-diagonal-algebraic/im-results/grid-rank-review-agent90.md), blob `432630be6d56c2eccb90c3d43c01865a5e3c1baf`. [Ten Lean checks](../../problems/dome-boundary-diagonal-algebraic/sims/DomeGridRank90.lean), `9038f906f71429dec3cacc850de823d2e742e7ce`. Both nonauthors accept frozen Critic blob; all promotion gates cleared in stated scope. New companion lower bound floor(n/2)−1 rhombi, independent review pending.
