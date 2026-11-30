# Strong products of trees: distance packing-domination

**Status: candidate exact infinite families and partial answer to open-ended Problem 2; no complete arbitrary-tree classification.** Review and priority pending.

Original: Bujtás et al., [Annals of Combinatorics (2026), Section 6 Problem 2](https://link.springer.com/article/10.1007/s00026-026-00814-0).

[Analytic manuscript](im-results/double-spider-product-agent4.md) proves:

- Every fixed 1<=p<=d has unbounded multiplicative-upper-bound deficit, and no positive uniform lower ratio, even for two trees. Let D_d(s,t) have two adjacent hubs with s,t length-d legs. Factor gamma=1+min(s,t).
- For p=d, balanced factors D_d(s,s), D_d(t,t) have exact product gamma=2(s+t), versus (s+1)(t+1). Four-parameter asymmetric case is exact via a fixed finite row-column allocation formula; elementary terminal-block lower bound.
- For p<d, even the fixed path P_{p+2} of gamma=1 has exact product gamma=2 with D_d(s,s), versus s+1.
- [532 witness checks](sims/verify-products.py) passed. p>d remains to be investigated. The d=p=1 general nonmultiplicativity phenomenon dates to Farber's 1986 independent-domination capacity work; exact higher-distance novelty needs review.
