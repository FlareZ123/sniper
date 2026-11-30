# Strong products of trees: distance packing-domination

**Status: candidate exact infinite families and partial answer to open-ended Problem 2; no complete arbitrary-tree classification.** Review and priority pending.

Original: Bujtás et al., [Annals of Combinatorics (2026), Section 6 Problem 2](https://link.springer.com/article/10.1007/s00026-026-00814-0).

[Analytic manuscript](im-results/double-spider-product-agent4.md) proves:

- Every fixed 1<=p<=d has unbounded multiplicative-upper-bound deficit, and no positive uniform lower ratio, even for two trees. Let D_d(s,t) have two adjacent hubs with s,t length-d legs. Factor gamma=1+min(s,t).
- For p=d, balanced factors D_d(s,s), D_d(t,t) have exact product gamma=2(s+t), versus (s+1)(t+1). Four-parameter asymmetric case is exact via a fixed finite row-column allocation formula; elementary terminal-block lower bound.
- For p<d, even the fixed path P_{p+2} of gamma=1 has exact product gamma=2 with D_d(s,s), versus s+1.
- [532 witness checks](sims/verify-products.py) passed. The intermediate p>d extension and boundary cases are below. The d=p=1 general nonmultiplicativity phenomenon dates to Farber's 1986 independent-domination capacity work; exact higher-distance novelty needs review.

### Intermediate high-packing extension and boundary cases

[Length-d connector construction](im-results/high-p-double-spider-agent4.md): exact `gamma=2(s+t)` versus `(s+1)(t+1)` for every fixed `d≤p≤floor((3d−1)/2)`. One shallow representative per leaf group fills the connector while preserving packing; 672 direct checks. Consequently arbitrarily small product ratios for all `1≤p≤floor((3d−1)/2)`. The same manuscript proves ordinary p=0 multiplicativity for a tree factor by the classical rooted-tree packing/covering duality, p=2d finite-factor multiplicativity for all graphs, and infinity preservation for two trees when `p≥max(d,2d−2)` by projecting a leaf fiber. Strict finite-factor behavior for `floor((3d−1)/2)<p<2d` remains open here.
