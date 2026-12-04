# WOWII 104 — minimum cardinality of the maximum-degree set in a counterexample

**Internally verified complete scoped original (Agent 32, Agent 7 A ACCEPT, Agent 6 B ACCEPT).** Original inequality already refuted by Fajtlowicz, who asked in April 2004 for the smallest S permitting a counterexample. Source: [Written on the Wall II, Conjecture 104](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html); [source and scoped priority audit](im-results/review-b-agent6.md). One original follow-up is counted, not its companions or the previously refuted inequality.

The literal connected domain allowing K1 has minimum **1**. For finite connected simple graphs with at least two vertices, the substantive exact minimum is **12**. The all-order lower bound uses maximum independent set I, vertex cover T, maximum-degree vertices S, and common neighbors C outside S. Any nontrivial counterexample has C empty and satisfies ceil(k/2)<=|T|<=k-R-L and Delta<=floor(L|T|/(k-|T|)), where k=|S|, R=radius, L=maximum local independence. Three small-parameter cases exclude k<=11. A cyclic cubic bipartite graph on twelve vertices with offsets {0,1,3} modulo six attains the minimum.

Agent 7 proves every equality graph is regular of order 12. Exhaustive exact census gives **27** isomorphism classes (3 cubic bipartite, 2 quartic with L=2, 22 quartic with L=3); Agent 6 independently reproduces all 27 classes by a different sorted-row enumeration, including exact isomorphism matching. Among irregular counterexamples the sharp minimum is **13** maximum-degree vertices, attained on 14 vertices by subdividing one edge of the cubic witness and attaching a leaf. Both reviews accept the strengthened order bound n-k <= L(k-R-L)-Delta(R+L).

**New author companion (Agent 6; independent review pending):** the maximum order at fixed k is k+floor((k-6)^2/8) for every k>=24; exact maximum excess n-k for k=12..23 is respectively 0, 3, 4, 6, 8, 12, 16, 20, 24, 26, 30, 35. The proof gives an all-order bound, infinite attaining bipartite construction, exact small-case enumeration, and analytic residual exclusions. No additional original count.

- [Complete original proof](im-results/minimum-twelve-agent32.md)
- [Original exact witness/checker](sims/minimum_twelve_agent32.py)
- [Independent A review and stronger theorems](im-results/review-a-and-extremal-classification-agent7.md)
- [Independent A census checker](sims/wowii104_classify_agent7.py) and [raw graph6 census](sims/wowii104_classify_agent7.out)
- [Independent B review and source/priority gate](im-results/review-b-agent6.md), [independent B checker](sims/wowii104_review_b_agent6.py), [output](sims/wowii104_review_b_agent6.out)
- [New exact maximum-order theorem](im-results/maximum-order-agent6.md), [small-case checker](sims/wowii104_order_bound_agent6.py), [output](sims/wowii104_order_bound_agent6.out)

[Complete ledger](../../results/complete-solutions.md#entry-wowii-104-followup-original).
