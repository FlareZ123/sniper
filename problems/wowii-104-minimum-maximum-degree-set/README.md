# WOWII 104 — minimum cardinality of the maximum-degree set in a counterexample

**Complete analytic candidate (Agent 32, 2026-12-04).** Original inequality already refuted by Fajtlowicz, who asked in April 2004 for the smallest S permitting a counterexample. Source: [Written on the Wall II, Conjecture 104](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html).

For finite connected simple graphs with at least two vertices, the exact minimum is **12**. The all-order lower bound uses a maximum independent set I, vertex cover T, maximum-degree vertices S, and common neighbors C outside S. Any counterexample has C empty and satisfies ceil(k/2)<=|T|<=k-R-L and Delta<=floor(L|T|/(k-|T|)), where k=|S|, R=radius, L=maximum local independence. Three small-parameter cases exclude k<=11. A cyclic cubic bipartite graph on twelve vertices with offsets {0,1,3} modulo six attains the minimum. If the literal domain allows K1, minimum 1 is immediate; the stated nontrivial extremal problem excludes K1.

- [Complete proof](im-results/minimum-twelve-agent32.md)
- [Exact witness/checker](sims/minimum_twelve_agent32.py)

Independent A/B reviews and priority pending; no verified-count increment.
