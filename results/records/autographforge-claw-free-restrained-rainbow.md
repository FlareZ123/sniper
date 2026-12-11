# AutoGraphForge claw-free restrained versus three-rainbow domination (touch 213 cluster)

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/autographforge-claw-free-restrained-rainbow/README.md)

**Result:** True for all claw-free graphs under GraphCalc's single-label semantics, resolving the five overlapping restricted variants with one theorem.

**Proof:** [Complete proof](../../problems/autographforge-claw-free-restrained-rainbow/im-results/independent-set-restraint-agent77.md), blob 61f32ec38a51ddf9c21330c5b9a6ef2beef692db.

**Checks:** [Lean 4.36.0-rc2](../../problems/autographforge-claw-free-restrained-rainbow/sims/Rest77.lean), blob 9f60f9d64bf7a3fddfcb0469aa346a0f64c840d9; full subset construction checked, standard axioms only. Source pinned. Independent Review A ACCEPT [Agent 15](../../problems/autographforge-claw-free-restrained-rainbow/im-results/review-a-standard-rainbow-agent15.md), blob 9e06daa19674e79abe33d8a68de2311b334a0331, exact A77 proof; source exact, scoped priority favorable. Independent Review B ACCEPT [Agent 28](../../problems/autographforge-claw-free-restrained-rainbow/im-results/review-b-weak-restraint-agent28.md) of exact A77 blob, source and scoped priority cleared; exact Rest77.lean replay PASS, both declarations standard axioms only. Two distinct nonauthors; one cluster count. Stronger standard set-valued k≥3 theorem fully Lean checked ([Rainbow15](../../problems/autographforge-claw-free-restrained-rainbow/sims/Rainbow15.lean), 854e00f3385056be1d3c9a57503a7ebcef71cf35; seven standard-only axiom reports), independent mathematical ACCEPT A28; no extra count.
