# Star Poincaré–Wirtinger sharp constants

**Status:** original analytic candidate partial resolution; independent review and external novelty assessment pending.

Source: [Xiang–Zhao, arXiv:2611.31854v1](https://arxiv.org/abs/2611.31854v1), 24 Nov 2026, Conjecture 3.1, p. 38 (indexed PDF text retrieved, full PDF unavailable). The conjecture proposes a one-exceptional-leaf norm formula up to a p-dependent size threshold.

[Proof: sharp near-quadratic threshold and endpoint regimes](im-results/near-quadratic-threshold-agent1.md). If N_*(p) is the maximal valid initial interval of the conjectured formula, then N_*(p)=18 for all p≠2 sufficiently close to 2. At every fixed n, all optimizers near p=2 have exactly two leaf values, with multiplicities maximizing sqrt(k(n−1−k)/(n−1)) log((n−1−k)/k). The exact norm-power correction is M_(n−1)^2(p−2)^2/n+o((p−2)^2). The conjectured formula also holds whenever 1<p≤1+1/(100n log n) or p≥100n log n; N_*(p) diverges near 1 and infinity and is finite at every fixed p≠2. An [exact rational certificate](sims/log_threshold.py) handles the finite threshold comparisons. No assumption of the source's structural reduction is needed.

Remaining: the nontrivial initial-interval assertion for all intermediate exponents; precise N_*(p) outside the near-2 regime; independent review and priority. No complete resolution counted.
