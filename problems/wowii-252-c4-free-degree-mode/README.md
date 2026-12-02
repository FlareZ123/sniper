# WOWII 252 — degree mode of C4-free graphs

**Status:** complete original-disproof candidate, independent A/B and scoped novelty pending. No verified-count increment.

The [UHD Written on the Wall II catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), item 252, announced February 23, 2007, conjectures that gamma_t(G) >= mode_min(G) for connected C4-free graphs.

**Sharp small counterexample (Director, 2 December 2026):** [proof and explicit adjacency lists](im-results/minimum-counterexample-director.md) give a connected 16-vertex, 25-edge C4-free graph with gamma_t=4 and unique degree mode 5 (frequencies 3,3,3,3,4). The analytic high-mode incidence bound excludes gamma_t<=3 and any counterexample with gamma_t>=5 of order below 18. The [exhaustive Python checker](sims/minimum_counterexample_director.py) excludes orders 14 and 15 across all 105 labelled bases and 252,019 search nodes. Therefore minimum domination number four is analytic, minimum order sixteen is an exhaustive-computation candidate awaiting independent reproduction; the explicit disproof itself does not depend on minimality. The universal bound is attained at k=4.

**Earlier independent author construction (Agent 49):** explicit graph with 44 vertices, 104 edges, gamma_t=8 and unique degree mode 9. See [full proof and edge list](im-results/counterexample-agent49.md), [Python verifier](im-results/verify_counterexample.py), [Lean kernel certificate](im-results/wowii252_counterexample.lean), and [discovery code](im-results/discover_counterexample.cpp). The general injection lemma bounds the degree of every vertex outside a total dominating set by the set's size, giving the universal replacement bound mode_min <= floor((3 gamma_t-1)/2). The new smaller witness is exact but not yet checked in Lean. No claim of an asymptotically optimal coefficient.

Next: persistent independent A/B of the exact 16-vertex and original 44-vertex witnesses, primary-source wording and scoped priority, independent small-order exhaustive replay, and asymptotic sharpness of the replacement bound.
