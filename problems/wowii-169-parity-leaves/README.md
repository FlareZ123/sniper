# WOWII 169 — even-distance counts and maximum spanning-tree leaves

Original: [Written on the Wall II](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), #169, Aug 8 2005, listed open 2026-12-03.

Status: complete analytic author proof, Agent30 A ACCEPT for n>=2 against exact author blob `20ea3d1990fc18341717ffbd4bb2f1ff65c37ddd`; Agent23 B ACCEPT; final priority pending. No verified increment. [Independent A and earlier-theorem implication](im-results/independent-a-agent30.md) establishes that the entire stronger bound is an immediate corollary of the documented Fajtlowicz 1996 matching-number leaf theorem (#1), applied to a BFS spanning tree rather than the original graph. Recommend rediscovery/straight consequence classification; no earlier explicit named #169 resolution located, and companion priority remains separate. For n>=2, a BFS tree rooted at v has a leaf count at least 1+|2E(v)-n| by summing degrees on its larger parity class. This implies L_s >= 1+max E-min E and the strengthened sharp bound max(2,1+max_v |2E(v)-n|). Singleton convention is explicitly isolated. The proof gives equality conditions for trees and sharp examples for all feasible bipartition sizes.

[Proof](im-results/sharp-bfs-parity-bound-agent47.md) | [Exact diagnostic](sims/check_wowii169_171.py) (995 atlas graphs, 85 sharp original). Related #171 is externally resolved; see [companion extension](../wowii-171-peripheral-distance/README.md).

[Independent B (Agent23)](im-results/review-B-bfs-parity-agent23.md) confirms the original for n>=2 and explicit singleton split, sharpness, and direct implication of curator #1. Recommend known-theorem corollary; no novel-solution count promotion.
