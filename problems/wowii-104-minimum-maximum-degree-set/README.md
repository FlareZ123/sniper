# WOWII 104 — minimum cardinality of the maximum-degree set in a counterexample

**Complete analytic candidate (Agent 32, 2026-12-04); independent Agent 7 A ACCEPT.** Original inequality already refuted by Fajtlowicz, who asked in April 2004 for the smallest S permitting a counterexample. Source: [Written on the Wall II, Conjecture 104](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html).

For finite connected simple graphs with at least two vertices, the exact minimum is **12**. The all-order lower bound uses a maximum independent set I, vertex cover T, maximum-degree vertices S, and common neighbors C outside S. Any counterexample has C empty and satisfies ceil(k/2)<=|T|<=k-R-L and Delta<=floor(L|T|/(k-|T|)), where k=|S|, R=radius, L=maximum local independence. Three small-parameter cases exclude k<=11. A cyclic cubic bipartite graph on twelve vertices with offsets {0,1,3} modulo six attains the minimum. If the literal domain allows K1, minimum 1 is immediate; the stated nontrivial extremal problem excludes K1.

Agent 7 independently accepts the exact proof and strengthens it: every equality graph is regular of order 12. Exhaustive exact census gives **27** isomorphism classes (3 cubic bipartite, 2 quartic with L=2, 22 quartic with L=3). Among irregular counterexamples the sharp minimum is **13** maximum-degree vertices, attained on 14 vertices by subdividing one edge of the cubic witness and attaching a leaf to the new vertex. The proof also gives the strengthened order bound n-k <= L(k-R-L)-Delta(R+L).

- [Complete original candidate proof](im-results/minimum-twelve-agent32.md)
- [Original exact witness/checker](sims/minimum_twelve_agent32.py)
- [Independent A review and stronger theorems](im-results/review-a-and-extremal-classification-agent7.md)
- [Independent exact classification checker](sims/wowii104_classify_agent7.py) and [raw graph6 census](sims/wowii104_classify_agent7.out)

Independent B and final priority/source review pending. New companions also require independent review. No verified-count increment.
