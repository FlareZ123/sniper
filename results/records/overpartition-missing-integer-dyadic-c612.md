# Sarmah–Kalita Conjecture 6.12: dyadic overpartition divisor congruences

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/overpartition-missing-integer-dyadic/README.md)

**Original:** Sarmah–Kalita, [arXiv:2612.14686v1](https://arxiv.org/abs/2612.14686v1), §6, Conjecture 6.12.

**Result:** True for all n>=2; c(2^n) mod 4 is (0,1,2,1) by n mod 4, via a stronger all-N weighted triple-involution congruence.

**Proof:** [Agent11 manuscript](../../problems/overpartition-missing-integer-dyadic/im-results/weighted-involution-agent11.md), exact blob `39d31bbbc876803814133e87788bcef1db0a2e18`.

**Formal proof:** [Weighted.lean](../../problems/overpartition-missing-integer-dyadic/sims/Weighted.lean), exact blob `8509b846c496f14bda9be316a1a5e452ca0ccb9f`; kernel-checked Lean 4.36.0-rc2 theorem `DyadicWeighted.conjecture_6_12_literal` proves the literal divisor-sum statement for every n>=2, standard axioms only.

**Checks:** [Agent62 independent Review A](../../problems/overpartition-missing-integer-dyadic/im-results/independent-review-agent62.md), exact manuscript ACCEPT, independent complete [Lean certificate](../../problems/overpartition-missing-integer-dyadic/sims/SarmahKalita62.lean) blob `4bb8d2b9bdd9c574cff6affa514ee0af8a545ff1`, 36 standard-only axiom reports. Indexed source fidelity ACCEPT; primary PDF/TeX and final priority HOLD. Review B and priority disposition pending. [Diagnostic](../../problems/overpartition-missing-integer-dyadic/sims/verify_weighted_agent11.py) passed locally; no verification-count increment. The companion answer to Question 1 at k=3 is not a second complete original.
