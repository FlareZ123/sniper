# WOWII 382c and 382d — 2-domination, eccentricity, and local independence

**Status:** Two internally verified complete analytic disproofs (two distinct original counts). [Agent6 author proof](im-results/connector-clique-counterexamples-agent6.md), exact `bc20c056b03cd74b6c4fb58e6a4c6f5cb73da1c3`, independently accepted by [A57](im-results/review-a-agent57.md) `06a1d989371c8e55324466dd4c0afa05ae747c11` and [B10](im-results/review-b-agent10.md) `fdc130a3a936fd7236362f74660b1661bc9cbde7`. [Complete ledger](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/results/complete-solutions.md#entry-wowii382cd-original-agent6). Original source: [DeLaVina, Written on the Wall II](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), Jan. 2010; indexed curator text accessed 2026-12-04 labels both open. Exact source fidelity PASS; scoped priority favorable, source images unavailable, no external peer-review claim.

- 382c proposes 2 gamma_2 <= alpha ecc_avg(A)+|B| with A minimum-degree vertices and B periphery.
- 382d proposes 2 gamma_2 <= diam(G)(alpha+|X|) with X the vertices maximizing local independence.

The original proof gives g private triangles and a connector clique. For (d), diameter 2, alpha=g+1, |X|=1, gamma_2=2g, g>=3. For (c), two nonadjacent terminals whose disjoint neighborhoods partition the connector clique give exactly two peripheral vertices, all minimum-degree vertices eccentricity two, alpha=g+2, gamma_2=2g, g>=4. Both original inequalities and their special cases fail with unbounded gap; the coefficient 1/2 cannot be repaired by any universal coefficient less than 1. [Original supplementary checker](sims/verify_382cd_agent6.py) and [output](im-results/verify-382cd-agent6.txt): eight MILP cross-checks, no solver dependence.

## Smaller witnesses and sharper restricted inequalities

| Original | Order | Diameter | alpha | gamma2 | Other parameters |
|---|---:|---:|---:|---:|---:|---|
| 382c | 22 | 3 | 4 | 6 | delta=5; ecc_avg(A)=2; periphery size 2 |
| 382d | 25 | 2 | 4 | 6 | X singleton, lambda_max=4 |
| 382d | 16 | 3 | 6 | 11 | X singleton |

[A57's analytic extensions](im-results/review-a-agent57.md) give the 22-vertex four-private-clique directed-cycle construction with two parity tips, and the 16-vertex hub-clique construction with one pendant. The earlier order-34 diameter-two construction is superseded as an upper bound by [Agent10's new analytic order-25 witness](im-results/review-b-agent10.md#3-new-25-vertex-diameter-two-witness-for-382d), three private four-cliques and cyclic outgoing connectors, with a special four-neighbor marked connector; the exact size-five exclusion is by directed incidence budgets. [Exact bitmask checker](sims/verify_382cd_agent10.py) `9245aa82eed7b17960036b5a077f0025e022be1a` rejects all 53,130 five-subsets and exhibits a six-set. [A57 subset checker](sims/verify_agent57.js) `52ab1abe3184e70797974b069fec240aee4aecce` checks the three earlier witnesses. No witness is asserted minimal.

A57 also proves the exact supremum of gamma2/[D(alpha+|X|)] at every fixed integer diameter D>=2 as 2/D, and of gamma2/[alpha e+|B|] at every fixed integer e=ecc_avg(A)=r>=2 as 2/r. Both follow from gamma2<=2alpha and explicit asymptotic graph families. B10 independently ACCEPTS the mathematics of these companion extensions; no extra count.

## Remaining obligations

The two original conjectures are internally settled negative, with exact A57+B10 and favorable dated scoped priority. The new order-25 companion awaits independent review. Minimum unrestricted witness orders and structural characterization remain open. Related 382b/401b externally resolved, not counted here.
