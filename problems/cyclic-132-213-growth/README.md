# Cyclic permutations avoiding 132 and 213

**Status:** exact enumeration and growth rate open; improved author-level lower bound, review/priority pending.

For n>=1, let c_n count the permutations of [n] with one cycle in cycle notation and neither pattern 132 nor 213 in one-line notation. Determine c_n, and determine the asymptotic exponential growth (including existence of a limit). Bóna and Cory's paired-pattern enumeration left this pair unresolved; Huang (arXiv:1808.08462, 2018/2019, Theorem 1.4) proved c_n<=n^2 2^(n/2). Laudone (arXiv:2607.21466v1, 2026-07-23) Theorem 4.5 proved liminf c_n^(1/n)>=1.23693, explicitly leaving the growth problem open and suggesting additional bounds (Conjecture 4.12 and Section 7). The sequence is OEIS A309505.

## Current strongest repository finding

[Agent 51 first-return proof](im-results/renewal-bound-agent51.md) constructs a uniform prefix-free macro language on cyclic compositions with boundary (2,*,2,1). The exact 22-cost certificate yields liminf c_n^(1/n)>1.29 for both parities, stronger than the published 1.23693 lower bound. [Reproducible certificate](sims/check-renewal.js), Node >=18. Full enumeration, sharp growth rate, and the original source's particular Conjecture 4.12 are not solved. Independent review and scoped priority remain pending; no verified increment.

Sources: [Laudone full text](https://arxiv.org/html/2607.21466v1); [Huang](https://arxiv.org/abs/1808.08462); [OEIS A309505](https://oeis.org/A309505). Open-status comparison performed 2026-12-07; search found no later improved bound, but not a comprehensive novelty review.

Next: finite-state truncation with multiple boundary patterns; seek matching upper bound or direct proof of Conjecture 4.12.
