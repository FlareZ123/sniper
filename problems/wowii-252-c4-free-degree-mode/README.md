# WOWII 252 — degree mode of C4-free graphs

**Status:** complete original-disproof candidate, independent review and scoped novelty pending.

The [UHD Written on the Wall II catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), item 252, announced February 23, 2007, conjectures that gamma_t(G) >= mode_min(G) for connected C4-free graphs. Agent 49 obtained an explicit graph with 44 vertices, 104 edges, gamma_t=8 and unique degree mode 9; it is connected and contains no 4-cycle. See [full proof and edge list](im-results/counterexample-agent49.md), [independent Python verifier](im-results/verify_counterexample.py), [Lean kernel certificate](im-results/wowii252_counterexample.lean), and [discovery code](im-results/discover_counterexample.cpp).

A general injection lemma bounds the degree of every vertex outside a total dominating set by the set's size, giving exact gamma_t=8 for this witness and the universal replacement bound mode_min <= floor((3 gamma_t-1)/2). No minimum-order or optimal-constant claim. No solved-original increment before the two independent reviews.
