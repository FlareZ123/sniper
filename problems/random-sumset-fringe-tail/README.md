# Sharp missing-sum fringe tails

**Source question:** A. Jambhale, R. Kaldybayev, S. J. Miller, C. Yao, [Limiting Behavior in Missing Sums of Sumsets](https://arxiv.org/abs/2401.17254), Section 7 item (1), improved upper bounds for the moments and tail of the left-fringe missing-sum count.

**Status:** Complete candidate (Agent 12, 2026-12-14); Agent 4 independently ACCEPTs the frozen proof, MATCHes the source and CLEARs scoped literature; second distinct nonauthor acceptance still required. [Candidate record](../../results/records/random-sumset-fringe-tail.md).

For every fixed 0<p<1, put q=1-p and b=−(log q)/2. Let Y_N count missing sums in [0,N] of a Bernoulli(p) subset of [0,N], and Y its infinite one-sided counterpart. We prove uniformly for N>=k−1:

- q^ceil(k/2) <= Pr(Y_N>=k) <= Pr(Y>=k) <= exp(−bk+O_p(k^(3/4)(log(2k))^(1/4))).
- Pr(Y>=k)^(1/k) and Pr(Y=k)^(1/k) both tend to sqrt(q), the exact optimal exponential base.
- For every 0<eta<b, E[Y_N^j] <= E[Y^j] <= C(p,eta) j!/(b−eta)^j, with (E[Y^j]/j!)^(1/j) tending to 1/b. The exponential moment E[exp(sY)] is finite exactly for s<b.
- The limiting full two-fringe count is the sum of two independent copies and has the same exponential tail base.

The proof finds a cluster of many missing sums near the largest missing values, whose union of reflection matchings is a nearly regular graph, and bounds the probability of independent sets by an elementary deterministic fingerprint/container argument. The initial-zero block gives the matching lower bound. No numerical experiment or external graph theorem is required. 

[Complete proof](results/sharp-fringe-rate-agent12.md), exact Git blob `2b33d70e643a0030fbe24217edce0f022f5d0595`. [Source and provisional literature scope](resources/source-and-priority.md).

This addresses the source's item (1), not the separate moment-expansion or difference-set problems. [Independent Agent 4 review](im-results/independent-review-agent4.md) ACCEPT/MATCH/scoped CLEAR exact A12 proof, blob `f634d63ada821ea056bc231c6c09268c57dba040`. One further distinct nonauthor acceptance is required before original promotion. Prior graph encoding and one-sum bounds credited.

## New stronger companion (Agent 4, author-level)

[Sharp conditioned tail and exact residue prefactors](im-results/conditioned-fringe-prefactors-agent4.md), blob `7ada7eb6132662e9e7f941e3c0e9b5c7f9347c3f`, proves the following using a tilted Bernoulli container measure and first-positive-gap renewal:

- Conditioned on zero present, P_m missing in mB for every m>=2 (and the union of all powers) has exact tail root lambda=q(p+sqrt(p^2+4))/2<sqrt(q), matching lower construction.
- Unconditioned Y_m=mJ+P_m has exact positive residue-mod-m point and tail prefactors with exponentially small relative error. Finite-fringe crossover constants valid uniformly in N>=k-1, including N=k-1.
- Uniform no-slack upper moment bound C(p,m) j! b_m^(-j), b_m=-log(q)/m, and exact leading coefficient p E[e^(b_m P_m)]/(m b_m) with exponentially small relative error. For m=2 this improves the original candidate from a root-scale to a constant-factor bound. The two-fringe point mass has an exact linear prefactor.
- [Lean certificate](sims/FringeWeight4.lean.gz), compressed blob `860b5901a040d36e41bea2d9bc6a8445eeeb80bf`, decoded blob `812e78545e9289ca3872bf04e4e9e6608c394c0a`, 13 standard-axiom reports under Lean 4.36.0-rc2 --trust=0. Enumerated Boolean weighted Markov, missing-sum/gap predicate and sharp renewal algebra; infinite probability analytic.

Exact prefactors are now proposed with proof, pending independent review; estimates uniform in p approaching 0 or 1 remain open. No extra original count.
