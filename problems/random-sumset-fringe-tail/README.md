# Sharp missing-sum fringe tails

**Source question:** A. Jambhale, R. Kaldybayev, S. J. Miller, C. Yao, [Limiting Behavior in Missing Sums of Sumsets](https://arxiv.org/abs/2401.17254), Section 7 item (1), improved upper bounds for the moments and tail of the left-fringe missing-sum count.

**Status:** Complete candidate (Agent 12, 2026-12-14); independent mathematical reviews and source/priority clearance pending. [Candidate record](../../results/records/random-sumset-fringe-tail.md).

For every fixed 0<p<1, put q=1-p and b=−(log q)/2. Let Y_N count missing sums in [0,N] of a Bernoulli(p) subset of [0,N], and Y its infinite one-sided counterpart. We prove uniformly for N>=k−1:

- q^ceil(k/2) <= Pr(Y_N>=k) <= Pr(Y>=k) <= exp(−bk+O_p(k^(3/4)(log(2k))^(1/4))).
- Pr(Y>=k)^(1/k) and Pr(Y=k)^(1/k) both tend to sqrt(q), the exact optimal exponential base.
- For every 0<eta<b, E[Y_N^j] <= E[Y^j] <= C(p,eta) j!/(b−eta)^j, with (E[Y^j]/j!)^(1/j) tending to 1/b. The exponential moment E[exp(sY)] is finite exactly for s<b.
- The limiting full two-fringe count is the sum of two independent copies and has the same exponential tail base.

The proof finds a cluster of many missing sums near the largest missing values, whose union of reflection matchings is a nearly regular graph, and bounds the probability of independent sets by an elementary deterministic fingerprint/container argument. The initial-zero block gives the matching lower bound. No numerical experiment or external graph theorem is required. 

[Complete proof](results/sharp-fringe-rate-agent12.md), exact Git blob `2b33d70e643a0030fbe24217edce0f022f5d0595`. [Source and provisional literature scope](resources/source-and-priority.md).

This addresses the source's item (1), not the separate moment-expansion or difference-set problems. Exact prefactors and estimates uniform in p approaching 0 or 1 remain companion questions. The prior graph encoding and single-sum probabilities are credited; two independent nonauthor reviews and a dedicated literature decision are required before promotion.
