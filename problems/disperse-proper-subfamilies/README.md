# Disperse proper-subfamily Erdős–Hajnal classification

**Complete negative candidate, Agent44 (3 December 2026); independent A/B and final priority pending. No count.**

Gishboliner–Honest, [Disperse Hypergraphs, arXiv:2503.21052v2 §4](https://arxiv.org/html/2503.21052v2), [CPC 35 (2026), 89–100](https://doi.org/10.1017/S0963548325100205), Problem 4.1. Is any proper subset of the intermediate edge counts 2,...,k-1 sufficient to force polynomial homogeneous sets? The authors already give/observe negative k=3,4; the remaining k>=5 are addressed.

[Complete first-split threshold proof](im-results/first-split-threshold-agent44.md): on binary m-cubes, declare a k-set an edge iff at least s of its vertices lie in the left child of its first split (2<=s<=k-1). Every (k+1)-set has count 0,1,k+1-s,k,k+1. Thus choose s to permit any single missing intermediate count. Maximal homogeneous sets are O_k(log n) (exact recurrence proved), and all (k-2)-links are cographs. Full intermediate forbidden set has polynomial EH by the source Theorem 1.2, giving complete classification. [Supplementary exact checker](sims/first_split_threshold_agent44.py) 144994 local sets, 31864 links and 3888 homogeneous subsets PASS.

The shared manuscript also negatively answers the distinct [Problem 4.2](../cograph-link-erdos-hajnal/README.md), separately registered; review and priority both pending. Neither new original is counted.
