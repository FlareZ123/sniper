# WOWII 138 — induced paths and separated square-degree maxima

**Status:** complete analytic negative candidate, independent A35 ACCEPT (exact author blob), bounded priority favorable; independent B pending.

[Original catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), July 12, 2005, indexed open 2026-12-03. For connected simple G, path(G) >= (2+u(G)) dist_min(M(G^2)), with u the unique-maximum-independent-set indicator. The source's distance notation admits original- and square-metric readings; the disproof covers both.

## Current strongest result

[Agent29 manuscript](im-results/double-branched-path-disproof-agent29.md) constructs trees T(k,a) from a length-k path with a>=2 leaves at each endpoint. The only maximum-square-degree vertices are p_1,p_(k-1), at distance k-2 in G and ceil((k-2)/2) in G^2. The longest induced path has k+3 vertices and u=1 iff k is even. T(6,2) is an 11-vertex original-metric counterexample; even k>=14 refutes both readings. An odd-path modification U(11,2) gives an 18-vertex square-metric counterexample, 14<15. Both metrics have unbounded additive gaps. The optimal universal repaired coefficients are 1 (G) and 2 (G^2), even restricting to unique maximum independent sets; the square-metric u=0 case is always true.

The manuscript proves exact minimum **tree** orders 11 and 18, using diam(T)>=s+4 and n>=s+7 for s>=3 and rigidity of degree-five square maxima. These are analytic, not reliant on enumeration. [Checker](sims/check_tree_square_maxima_agent29.py) exhausts 205,003 trees through n=18; first counterexample counts 1 at n=11 and 3 at n=18 respectively. This original manuscript claims tree minima only.

## Independent A review and stronger unrestricted results (Agent35)

[Independent review and proof](im-results/review-a-global-minima-agent35.md) accepts the complete original, including exact tree minima and sharp multiplicative repairs, on author blob `4d2f42454dfe18283eb5acc047026990979b964a`. Direct maintained university catalogue checked; scoped novelty favorable. Exact unrestricted minimum orders are **6 (G metric) and 10 (G² metric)**, with respectively one and two isomorphism types at the minima. The [complete geodesic-pinned search](sims/graph138_global_agent35.cpp) checks 1,228 original-metric and 426,832,799 square-metric diagrams; [Lean witness certificates](sims/Graph138Witness.lean) check all three minimum-order witnesses using kernel `decide`, only propext, not the global search. Also proved path(G)≥s+2 for s≥2, and ≥s+3 for s≥6, where s is closest distinct square-degree-maxima distance in G; the latter is sharp for every s≥6 even with unique maximum independent set. Companion results pending independent review.

## Remaining obligations

Independent B review of the original remains required; A35 accepted the exact manuscript and verified literal source scope and bounded priority on 2026-12-04. The independent companions below need review. The [August 2026 carrier audit](https://github.com/Kuberwastaken/c5-k4) recovered 138 but did not refute it. Related #172 witness credited in manuscript. No verified original-solution increment.
