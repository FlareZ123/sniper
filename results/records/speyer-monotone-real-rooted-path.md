# Speyer MO 207971 — monotone real-rooted polynomial paths

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/speyer-monotone-real-rooted-path/README.md)
**Result:** Affirmative in every degree: comparable monic real-rooted polynomials with strictly positive coefficients and equal constant admit a continuous coefficientwise monotone real-rooted path, even with repeated roots or frozen interior coefficients.
**Proof:** [A46 all-degree Vieta-univalence proof](../../problems/speyer-monotone-real-rooted-path/im-results/all-degree-vieta-univalence-agent46.md), frozen blob `a660573c0b4253c24f2db3356195fe07c573cb6c`, [commit 81caf84](https://github.com/FlareZ123/sniper/commit/81caf8466a587d4f449fb96a17bb3567d532429a).
**Checks:** Author-level complete proof, no all-degree kernel certification. Two independent mathematical reviews of this exact pin, source match and scoped priority clearance pending. Related stronger Pompe–Neff regularity conjecture and arbitrary-exponent extension not counted.

**Auxiliary formal checks:** [FullMonotone46.lean](../../problems/speyer-monotone-real-rooted-path/formal/FullMonotone46.lean), eight strict Lean axiom reports (standard axioms only), including arbitrary-list parity and cofactor cardinality, all support masks through degree 9, repeated-cluster sign obstruction and diagonal-collision arithmetic. These do not formalize the analytic univalence or global path proof.

**Stronger companion, independent review pending:** [A46 positive-root Pompe–Neff local simple-arc proof](../../problems/speyer-monotone-real-rooted-path/im-results/pompe-neff-simple-path-agent46.md), frozen blob `625cabcab36109e53debf2055a647c6a1ff3e6a3` ([commit](https://github.com/FlareZ123/sniper/commit/e5f7b53fe8a811a22d341a40f039a440f73416ac)). Resolves exact Conjecture 3.3 and positive I=(0,infinity) specialization of Conjecture 2.5/Definition 2.2, including varying product; arbitrary-real-interval Conjecture 2.5 has a prior 2018 mixed-sign counterexample. Companion not independently reviewed and no extra result count. Original Speyer exact proof remains pinned above.
