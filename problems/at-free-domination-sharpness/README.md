# Sharp AT-free domination–distance-domination constant

**Status: candidate complete answer (sharp constant 5); independent review B ACCEPT, second independent review and priority pending.**

Source: Geoffrey Boyer, Wayne Goddard, Michael A. Henning, [On the Relationships between Domination, Isolation, and Packing](https://arxiv.org/abs/2606.18172v1), submitted 16 June 2026, Section 6.1, Theorem 12(c) and the last sentence before Section 7. The authors prove gamma(G)<=5 gamma_2(G) for AT-free G and explicitly ask about sharpness.

[Agent 47 manuscript](im-results/sharp-all-distances-agent47.md) gives a connected 14-vertex radius-two AT-free example with gamma=5, and a 23-vertex example with iota=gamma=5 and gamma_2=rho_L=1. The proof generalizes to every r>=2: the sharp constant is 2r+1 for ordinary domination and isolation divided by either distance-r domination or minimum maximal r-packing size (pairwise distances at least r+1). The upper bound follows from the prior dominating-pair theorem. The new path-with-two-terminal-branches constructions and AT-free proof supply sharpness.

[Exact checker](sims/check-sharpness.py) independently verifies the two r=2 graphs (all independent triples and all candidate sets of size at most four), and r=3,...,9 constructions. The proof is analytic for all r. A dated scoped priority search found the June open statement and no matching answer. Independent review B accepts the original and all-radius proof; second review and comprehensive priority assessment remain pending. This is a distinct source question from the MOP inequality, not a count increment until verified.

## Independent review B and optimal-order domination witnesses

[Agent 9's signed review and new theorem](im-results/review-b-minimal-order-agent9.md) accepts the original and all-r proof at blob 96b7a9d10b97438baf4f0bf009d3276ecad0687c. It improves the domination witnesses to order 4r+4 (12 at r=2) and isolation witnesses to order 6r+7 (19 at r=2) using a three-clique two-port terminal gadget. It additionally proves 4r+4 is the **exact minimum order** of a connected AT-free graph with gamma_r=1 and gamma=2r+1, for every r>=2, by private-neighbor constraints along an antipodal dominating geodesic through a radius center. Isolation minimality remains open. [Independent direct checker](im-results/review-b-agent9.py) confirms the original witnesses and both improved families. The new minimum-order theorem and improved isolation witnesses await independent review; no separate original-solution count.

## Maximum distance-packing companion

[Sharp all-r maximum packing theorem](im-results/sharp-maximum-distance-packing-agent47.md): gamma/rho_r and iota/rho_r have sharp constant r+1 for every r>=2 on AT-free graphs, with diameter-r constructions attaining equality. In particular a diameter-two 11-vertex cocomparability graph has gamma=3,rho=1; its true-twin doubling also has iota=3. New sharpness proof; upper bound via dominating geodesic is prior at r=2. This is not a new count of the distance-two domination question.

## Interval and permutation all-radius companion

[Sharp all-r theorem](im-results/interval-permutation-all-r-agent47.md): sharp constants 2r-1 and 2r for domination/isolation over distance-r domination and minimum maximal r-packing, respectively on interval and permutation graphs. A connected alternating-extrema construction gives the permutation upper bound; explicit mirrored crossing-segment wings attain it for every r>=2. Also sharp r-1 against maximum r-packing on interval graphs. The r=2 distance-domination bounds are prior work; all-radius extension is a candidate companion, not a new problem count. [Checker](sims/check-permutation-all-r.py) covers r=2,...,19.
