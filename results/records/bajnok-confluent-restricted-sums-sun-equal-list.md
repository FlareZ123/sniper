# Sun OEIS A357130 Conjecture 1 — identical-list path and cycle sumsets

**Status:** Candidate
**Source:** https://oeis.org/A357130, Conjecture 1(i),(ii), September 2022.
**Dossier:** [proof and research](../../problems/bajnok-confluent-restricted-sums/README.md)
**Result:** Both equal-list path and cyclic inequalities for all n>1 and all finite nonempty A in arbitrary abelian G, using exact pair/triple multiset identities and Kneser. Existing path/even-cycle/field/torsion-free results credited; odd cycles in torsion groups are the substantive remaining case.
**Proof:** [complete application](../../problems/bajnok-confluent-restricted-sums/results/sun-identical-list-agent131.md), exact blob ad925340a050bb8ce67b45ce819a1a4a1bed9f5a, originally using [generalized restricted-sum theorem](../../problems/bajnok-confluent-restricted-sums/results/bajnok-conj12-agent131.md), blob f2f1714c31b39d60c23a65693c5264a813679a00. Direct lower bound is the prior theorem of Du–Pan (2024).
**Checks:** [Agent120 independent review](../../problems/bajnok-confluent-restricted-sums/im-results/sun-and-direct-review-agent120.md) ACCEPT/MATCH/scoped CLEAR; [A52 independent review](../../problems/bajnok-confluent-restricted-sums/im-results/independent-review-agent52.md) ACCEPT/MATCH in abelian scope on identical proof pin, blob `0a28f7d7223d539d84bf86779ce9753ad72e67dc`; two mathematical accepts. A52 conservatively retains priority/scope HOLD pending final journal text and the original additive-group interpretation. Distinct from unequal-list counterexamples; no extra count for each parity or subpart.

**Further independent review:** [A7](../../problems/bajnok-confluent-restricted-sums/im-results/sun-power-review-agent7.md) ACCEPT/MATCH abelian scope of exact A131 proof; stronger distance-power theorem with six strictly checked Lean geometry/arithmetic lemmas [CI 49431848021](https://github.com/FlareZ123/sniper/actions/runs/49431848021). Original scope/priority HOLD retained; no count.
