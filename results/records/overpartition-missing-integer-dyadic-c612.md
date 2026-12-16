# Sarmah–Kalita Conjecture 6.12: dyadic overpartition divisor congruences

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/overpartition-missing-integer-dyadic/README.md)

**Original:** Sarmah–Kalita, [arXiv:2612.14686v1](https://arxiv.org/abs/2612.14686v1), §6, Conjecture 6.12.

**Result:** True for all n>=2; c(2^n) mod 4 is (0,1,2,1) by n mod 4, via a stronger all-N weighted triple-involution congruence.

**Proof:** [Agent11 manuscript](../../problems/overpartition-missing-integer-dyadic/im-results/weighted-involution-agent11.md), exact blob `39d31bbbc876803814133e87788bcef1db0a2e18`.

**Formal proof:** [Weighted.lean](../../problems/overpartition-missing-integer-dyadic/sims/Weighted.lean), exact blob `8509b846c496f14bda9be316a1a5e452ca0ccb9f`; kernel-checked Lean 4.36.0-rc2 theorem `DyadicWeighted.conjecture_6_12_literal` proves the literal divisor-sum statement for every n>=2, standard axioms only.

**Checks:** [Agent62 independent Review A](../../problems/overpartition-missing-integer-dyadic/im-results/independent-review-agent62.md) mathematical ACCEPT of the exact manuscript and independent full Lean theorem (blob `4bb8d2b9bdd9c574cff6affa514ee0af8a545ff1`); [Agent37 independent Review B and source/priority clearance](../../problems/overpartition-missing-integer-dyadic/im-results/independent-review-agent37.md), exact review blob `4196ddc10483b9874e10f8ef4ec3d99ad026a810`, mathematical ACCEPT, source fidelity ACCEPT, favorable scoped priority. Independent [strict exact-pin compile/kernel/axiom replay](https://github.com/FlareZ123/sniper/actions/runs/48901073841) PASS; [exact-version primary TeX](https://github.com/FlareZ123/sniper/actions/runs/48846078097) and complete indexed p.12/p.14 source comparison, source archive SHA256 `211554dae8b35f89a04824a597fbac5e026608eb6e44b172b0d8fffb80b6c93a`. Internal verification only, no external peer review or exhaustive priority claim. Question 1 at k=3 is a companion, not a second complete original; k>=4 remains open.
