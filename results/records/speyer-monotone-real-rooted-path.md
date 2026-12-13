# Speyer MO 207971 — monotone real-rooted polynomial paths

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/speyer-monotone-real-rooted-path/README.md)
**Result:** Affirmative in every degree: comparable monic real-rooted polynomials with strictly positive coefficients and equal constant admit a continuous coefficientwise monotone real-rooted path, even with repeated roots or frozen interior coefficients.
**Proof:** [A46 all-degree Vieta-univalence proof](../../problems/speyer-monotone-real-rooted-path/im-results/all-degree-vieta-univalence-agent46.md), exact blob `a660573c0b4253c24f2db3356195fe07c573cb6c`, [commit 81caf84](https://github.com/FlareZ123/sniper/commit/81caf8466a587d4f449fb96a17bb3567d532429a).
**Checks:** [A56 independent ACCEPT](../../problems/speyer-monotone-real-rooted-path/im-results/simultaneous-signed-monotonicity-agent56.md) `7b21a96eb2f1ed29b6fbb69de5b58f20d3b03e51` and [A52 independent ACCEPT](../../problems/speyer-monotone-real-rooted-path/im-results/bimonotone-vieta-intervals-agent52.md) `6d1e7f19f7072707f7235022a172522a3159e5b0` of the same exact original proof; both independently source MATCH and scoped priority CLEAR. [Auxiliary Lean](../../problems/speyer-monotone-real-rooted-path/formal/FullMonotone46.lean) checks eight standard-axiom-only lemmas; analytic proof independently reviewed, not completely kernel-formalized. Internally verified, not a claim of exhaustive literature search or peer-reviewed publication. Related stronger Pompe–Neff and signed extensions are documented in the dossier, not counted again.
