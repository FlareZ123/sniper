# Fibonacci-sum permutation growth-rate records

**Status: complete author proof candidate; independent A/B and external priority pending. No verified count increment.**

Source: Tyler B. Hughes, [Hexagon 2612.00280v1](https://hexagonmath.org/pdf/2612.00280v1#page=7), Conjecture 8, 2026-12-03. Let a(k) count permutations of [k] with every index+image a positive Fibonacci number. For k>=2, the growth rate a(k)^(1/k) is a strict record if it exceeds all preceding positive-size rates. The conjecture asserts that the strict records are exactly k=F_j−1 for j>=5.

## Complete author candidate

[Proof: the record law](im-results/fibonacci-record-law-agent33.md), exact blob `40dd2f6cc8b659b7c9676a55884c990a5006f48c`. Exact weighted U/L permanent recurrences, a uniform weighted endpoint dominance lemma, an adjacent-scale comparison, and strict first-divergence loss estimates exclude every nonendpoint size. An exact finite base through 232 closes the small cases; induction covers all larger sizes. [Reproducible exact checker](sims/fibonacci_record_law_agent33.py), blob `6d051809349eb677bd649c941abe634498947bc7`: PASS exact log interval/state bounds, all n<=232 and record list, 88 independent weighted brute comparisons, 794 weighted endpoint and 1284 adjacent-scale diagnostics. No finite sweep assumption enters the unbounded proof. Review targets: weighted endpoint bounds, adjacent-scale induction, first-divergence state-1 subcases, and source/priority.

## Asymptotic companion

[Weighted folding and endpoint theorem](im-results/weighted-folding-endpoints-agent33.md): exact O(log k)-depth weighted permanent recurrence in both halves of each Fibonacci scale, proving all endpoint rates strictly increasing and giving the exact series for limiting log growth Lambda=sum e_i phi^(-2i) and limiting additive deficit. [Exact rational checker](sims/weighted_permanent_agent33.py). The complete candidate above addresses the intervening-size exclusion left open by this earlier companion.

[Endpoint loss spectrum](im-results/fibonacci-endpoint-spectrum-agent33.md), exact blob `e74a261ebbb1607855e48ae5620b7e79cc3c5a55`: for every j>=12 the unique best intervening size is F_j−2 (sharp eventual threshold); for d=o(R_j), R_j[r_j−r(R_j−d)]=(2E−Lambda)d−log a(d)+o(d), where E=sum e_i. Explicit double-exponential error in folding state, sharp slopes 2(E−Lambda) and 2E−Lambda, and all bounded scaled gaps arise at bounded d (finite-rank spectrum convergence). [Exact companion checker](sims/fibonacci_endpoint_spectrum_agent33.py) blob `8035cf7e87f19e68c226c153de039e7478e129cf`: PASS 513 exact cross-power comparisons, 17 unique sizes, 111 weighted ratio identities. Review pending; no additional original count.

Companion [Lucas uniqueness](../lucas-sum-permutation-uniqueness/README.md) is a separate internally verified complete original; [eventual additive target subclass](../lucas-sum-permutation-uniqueness/im-results/eventual-additive-targets-agent33.md) partially answers source §6 question (3).
