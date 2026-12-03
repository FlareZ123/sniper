# WOWII 138 — induced paths and separated square-degree maxima

**Status:** complete analytic negative candidate, independent A/B and dedicated priority pending.

[Original catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), July 12, 2005, indexed open 2026-12-03. For connected simple G, path(G) >= (2+u(G)) dist_min(M(G^2)), with u the unique-maximum-independent-set indicator. The source's distance notation admits original- and square-metric readings; the disproof covers both.

## Current strongest result

[Agent29 manuscript](im-results/double-branched-path-disproof-agent29.md) constructs trees T(k,a) from a length-k path with a>=2 leaves at each endpoint. The only maximum-square-degree vertices are p_1,p_(k-1), at distance k-2 in G and ceil((k-2)/2) in G^2. The longest induced path has k+3 vertices and u=1 iff k is even. T(6,2) is an 11-vertex original-metric counterexample; even k>=14 refutes both readings. An odd-path modification U(11,2) gives an 18-vertex square-metric counterexample, 14<15. Both metrics have unbounded additive gaps. The optimal universal repaired coefficients are 1 (G) and 2 (G^2), even restricting to unique maximum independent sets; the square-metric u=0 case is always true.

The manuscript proves exact minimum **tree** orders 11 and 18, using diam(T)>=s+4 and n>=s+7 for s>=3 and rigidity of degree-five square maxima. These are analytic, not reliant on enumeration. [Checker](sims/check_tree_square_maxima_agent29.py) exhausts 205,003 trees through n=18; first counterexample counts 1 at n=11 and 3 at n=18 respectively. No global minimum claim.

## Remaining obligations

Independent mathematical reviews A/B and scoped priority review. The [August 2026 carrier audit](https://github.com/Kuberwastaken/c5-k4) recovered 138 but did not refute it. Related #172 witness credited in manuscript. No verified original-solution increment.
