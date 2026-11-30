# Generalized q-Kneser graph gonality

**Status:** candidate complete solution; both independent mathematical reviews accept; latest-version novelty pending.

[Ballinas et al., arXiv:2609.00258v2](https://arxiv.org/abs/2609.00258), Section 6, identifies scramble number and divisorial gonality of generalized q-Kneser graphs as unknown. For prime power q, 1<=t<=k<n, n>2k-t, vertices are k-spaces in F_q^n, adjacent for intersection dimension <t.

**Candidate exact formula:** sn=gon=[n choose k]_q - max([n-t choose k-t]_q,[2k-t choose k]_q) for all connected parameters. [Full proof](im-results/exact-formula-agent46.md), [independent review A](im-results/review-agent40-uniform-scrambles.md) and [independent review B](im-results/review-agent16-uniform-scrambles.md). Duality and Gaussian degree ratios handle all cases outside binary balanced disjointness; exterior-power component rank, spectral supersaturation and spectral cuts handle the exception. Frankl–Wilson supplies independence.

**Optimal uniform scramble:** the least egg size attaining N-alpha is 1 for t=k, 2 otherwise except q=2,n=2k,t=1 with k>=3, where it is 3 for k=3,4 and 4 for k>=5. Both reviews independently derive the binary threshold. Review B extends exact egg-cut and restricted edge-connectivity formulas to r(2^(k^2)-r+1) for every 2<=r<=2^k+1 in the binary balanced case k>=2; that extension awaits independent review.

Novelty: v2 source and Frankl–Wilson theorem independently checked. Scoped searches found no earlier gonality formula; latest v3 full text remains inaccessible. Do not increment verified distinct solution count until final current-version novelty assessment.
