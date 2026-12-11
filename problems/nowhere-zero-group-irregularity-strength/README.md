# Nowhere-zero group irregularity strength

**Status:** complete connected theorem and exact arbitrary-graph component-profile algorithm; author-level candidate for original general determination, A2 independent mathematical ACCEPT, second review and priority/scope pending.

## Exact source

Anholcer–Cichacz–Milanič, [arXiv:1205.2569](https://arxiv.org/abs/1205.2569), Problem 5.3 (preprint p.18); restated as Problem 1.3 of Anholcer–Cichacz–Przybyło (2019), [arXiv:1805.05204](https://arxiv.org/abs/1805.05204). Determine least group order such that every Abelian group of that order admits an edge labeling with no zero edge labels and all vertex weighted degrees distinct, for graphs without components of order below three. Prior work gives a general bound 2N. Jones–Zhang (2012), DOI 10.7151/dmgt.1621, classified the cyclic-group-only invariant, and introduced the path switches adapted here; these are explicitly credited.

## Result

Complete connected classification of the nowhere-zero group irregularity strength: nonstar n>=4 equals ordinary s_g (n or n+1), triangle 4, odd star n, even star n+2 except n+2 a power of two then n+3. Group-general path-switch transfer preserves every attainable vertex weight set; all disconnected feasibility reduces to star/triangle/nonbipartite/bipartition-size component profiles and disjoint subset partitions.

- [Full theorem and proof](im-results/connected-classification-profile-agent25.md), immutable blob `3f438eca882b8e3d315ef48d87ad083b2cade930`.
- [Star diagnostic](sims/star_checks.py), blob `9d1963dd0d170893d55ad87917cbd8d3605ac352`: 135 cases through n=40.
- [Weight-set diagnostic](sims/weight_set_checks.py), blob `d26609faecfedacceebb8ad662fd1dbda3e26300`: 207 graph/group/set cases, 124 feasible, exact agreement with literal nonzero edge-label search.

The full connected formula differs from the cyclic formula at even stars of order 2^k-2. The arbitrary disconnected profile reduction is exact; a simple closed-form disconnected classification remains unclaimed. [A2 independent mathematical ACCEPT](im-results/review-agent2.md) of exact proof blob 3f438eca882b8e3d315ef48d87ad083b2cade930, including all transfer cases with a possible zero weight. Second review, priority and intended-scope assessment needed. No solved-count change.

## Separate additive-bound conjecture

A62's [internally verified solution to 2019 Conjecture 4.1](../nowhere-zero-group-irregularity-additive/README.md) gives s*_g(G)≤n+58 on all admissible graphs, even with no zero vertex weight. It uses a simplified nonzero-weight-set transfer credited to Jones–Zhang/A25 and a new order-three subgroup tile with lifted Skolem partition. Exact proof `2158cb0688d154fbbce15c181aa8b4e2a78c409a`, independent A54/A7 reviews and scoped priority accepted. A2's new C=7 author-level candidate in the same dossier uses the full A25 transfer and permits one zero vertex weight. These do not claim an exact disconnected classification.
