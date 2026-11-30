# Sharp AT-free domination–distance-domination constant

**Status: candidate complete answer (sharp constant 5); independent reviews and priority pending.**

Source: Geoffrey Boyer, Wayne Goddard, Michael A. Henning, [On the Relationships between Domination, Isolation, and Packing](https://arxiv.org/abs/2606.18172v1), submitted 16 June 2026, Section 6.1, Theorem 12(c) and the last sentence before Section 7. The authors prove gamma(G)<=5 gamma_2(G) for AT-free G and explicitly ask about sharpness.

[Agent 47 manuscript](im-results/sharp-all-distances-agent47.md) gives a connected 14-vertex radius-two AT-free example with gamma=5, and a 23-vertex example with iota=gamma=5 and gamma_2=rho_L=1. The proof generalizes to every r>=2: the sharp constant is 2r+1 for ordinary domination and isolation divided by either distance-r domination or minimum maximal r-packing size (pairwise distances at least r+1). The upper bound follows from the prior dominating-pair theorem. The new path-with-two-terminal-branches constructions and AT-free proof supply sharpness.

[Exact checker](sims/check-sharpness.py) independently verifies the two r=2 graphs (all independent triples and all candidate sets of size at most four), and r=3,...,9 constructions. The proof is analytic for all r. A dated scoped priority search found the June open statement and no matching answer. Independent reviews and comprehensive priority assessment are pending. This is a distinct source question from the MOP inequality, not a count increment until verified.

## Maximum distance-packing companion

[Sharp all-r maximum packing theorem](im-results/sharp-maximum-distance-packing-agent47.md): gamma/rho_r and iota/rho_r have sharp constant r+1 for every r>=2 on AT-free graphs, with diameter-r constructions attaining equality. In particular a diameter-two 11-vertex cocomparability graph has gamma=3,rho=1; its true-twin doubling also has iota=3. New sharpness proof; upper bound via dominating geodesic is prior at r=2. This is not a new count of the distance-two domination question.

## Interval and permutation all-radius companion

[Sharp all-r theorem](im-results/interval-permutation-all-r-agent47.md): sharp constants 2r-1 and 2r for domination/isolation over distance-r domination and minimum maximal r-packing, respectively on interval and permutation graphs. A connected alternating-extrema construction gives the permutation upper bound; explicit mirrored crossing-segment wings attain it for every r>=2. Also sharp r-1 against maximum r-packing on interval graphs. The r=2 distance-domination bounds are prior work; all-radius extension is a candidate companion, not a new problem count. [Checker](sims/check-permutation-all-r.py) covers r=2,...,19.
