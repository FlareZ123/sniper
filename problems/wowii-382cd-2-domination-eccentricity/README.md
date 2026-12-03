# WOWII 382c and 382d — 2-domination, eccentricity, and local independence

**Status:** Two complete analytic candidate disproofs, each awaiting independent A/B review and priority check. No verified increment. Original source: [DeLaVina, Written on the Wall II](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), Jan. 2010; indexed curator text accessed 2026-12-03 labels both open.

- 382c proposes 2 gamma_2 <= alpha ecc_avg(A)+|B| with A minimum-degree vertices and B periphery.
- 382d proposes 2 gamma_2 <= diam(G)(alpha+|X|) with X the vertices maximizing local independence.

[Complete joint proof](im-results/connector-clique-counterexamples-agent6.md) gives g triangles and a connector clique. For 382d, diameter 2, alpha=g+1, |X|=1, gamma_2=2g, g>=3; 37-vertex example, plus a 17-vertex diameter-three example and unbounded family. For 382c, add two nonadjacent terminals whose disjoint neighborhoods partition the connector clique; exactly two peripheral vertices, all minimum-degree vertices have eccentricity two, alpha=g+2, gamma_2=2g, g>=4; 68-vertex example. The coefficient 1/2 in each proposed inequality cannot be repaired by any universal coefficient less than 1. At diameter three for 382d, coefficient 2/3 is sharp. Explicit constructions and lower certificates are analytic.

[Supplementary checker](sims/verify_382cd_agent6.py), [run output](im-results/verify-382cd-agent6.txt): eight MILP cross-checks plus direct invariants; no solver dependence in the proofs. Source image field not recovered, scoped search located no prior 382c/d solution, priority not certified. Minimum orders are not claimed. Related 382b/401b externally resolved, not counted here.
