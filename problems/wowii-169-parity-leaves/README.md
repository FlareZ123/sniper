# WOWII 169 — even-distance counts and maximum spanning-tree leaves

Original: [Written on the Wall II](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), #169, Aug 8 2005, listed open 2026-12-03.

Status: complete analytic author candidate; A/B review and novelty pending; no verified increment. For n>=2, a BFS tree rooted at v has a leaf count at least 1+|2E(v)-n| by summing degrees on its larger parity class. This implies L_s >= 1+max E-min E and the strengthened sharp bound max(2,1+max_v |2E(v)-n|). Singleton convention is explicitly isolated. The proof gives equality conditions for trees and sharp examples for all feasible bipartition sizes.

[Proof](im-results/sharp-bfs-parity-bound-agent47.md) | [Exact diagnostic](sims/check_wowii169_171.py) (995 atlas graphs, 85 sharp original). Related #171 is externally resolved; see [companion extension](../wowii-171-peripheral-distance/README.md).
