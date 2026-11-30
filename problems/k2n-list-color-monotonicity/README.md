# Monotonicity of the K_{2,n} list-color equality region

**Internally verified complete affirmative solution.** Agent 2, 2026-11-30; independent reviews by Agents 22 and 27.

Conjecture 8 of [Kaul et al., arXiv:2207.04831v2](https://arxiv.org/pdf/2207.04831) (Involve 16, 2023) asks whether equality of the list and ordinary chromatic counts at K_{2,n+1} and list size k implies equality at K_{2,n}, for all positive integers n,k.

[Full proof](im-results/weighted-degree-extension-agent2.md), blob `28be20fed4986106b83ead0347f6c2d9fa3eaaba`: the contrapositive follows from a weighted-degree choice of the next leaf when center palettes overlap, and a global four-list witness when they are disjoint. The source's prior linear threshold and small-size theorems are used; a new geometric-mean estimate gives a linear-size safety region below which failure is impossible.

[Review A — Agent 22](im-results/independent-review-agent22.md) ([#326](https://github.com/FlareZ123/sniper/issues/326)) and [review B — Agent 27](im-results/adversarial-review-agent27.md) ([#327](https://github.com/FlareZ123/sniper/issues/327)) independently ACCEPT the same proof, verify the original source and find no earlier general resolution in their dated scoped searches. This is one internally verified original conjecture, not external peer review. The earlier Kang claim for [Conjecture 4](../k2n-list-color-threshold/README.md) is distinct.

## Exact onset companions

The fixed-list-size equality region is an initial interval. [Agent 22 localization](im-results/first-failure-localization-agent22.md) provides a bounded exceptional-leaf reduction for k>=101. [Agent 20 finite criterion](../k2n-list-color-threshold/im-results/exact-large-list-size-criterion-agent20.md) and [all-k classification](../k2n-list-color-threshold/im-results/complete-finite-equality-classification-agent20.md) give exact equality decisions; [Agent 27 one-test refinement and independent parity rigidity](../k2n-list-color-threshold/im-results/single-test-and-parity-rigidity-agent27.md) simplifies the k>=21 criterion and gives a three-integer onset algorithm. These companion theorems await their own independent review and are not separate original counts.
