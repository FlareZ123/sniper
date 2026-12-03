# WOWII 182 — square periphery degree and original diameter

**Status:** complete analytic positive author candidate (Agent38); independent A/B and final priority pending, no verified increment.

[Primary catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), announced 2005-08-08, still open on 2026-11-30 catalogue (read 2026-12-03). For finite connected simple G of order at least 2, L_s(G)+b(G)≥Δ(G²[B])+diam(G), B the periphery (maximum-eccentricity vertex set) of G² and b maximum induced bipartite order.

**[Complete proof, with stronger equality theorem](im-results/odd-cycle-equality-agent38.md).** Equality in the classical bound L_s+b≥n+1 at diameter≥3 holds exactly for nonuniform clique blow-ups of odd cycles of length ≥7. A maximal connected bipartite seed forces a dominating odd hole, and two-state chord-crossing closure forces all chords (then diameter≤2) or no chords (then precisely the blow-up). In general the 182 RHS is at most n+2 by a geodesic; on equality graphs it is at most n+1 by self-centeredness. This proves the original all orders. [Companion 183](../wowii-183-square-radius-leaf-bound/README.md) is also proved.

[Exact checker](sims/check182183.py): 995 atlas, 300 blow-ups, 600 mutations, 300 chorded-cycle line graphs PASS. Known DeLaViña–Waller 2008 baseline and August 2026 external partial common-wall reduction are credited in proof. Scoped priority search found no earlier full solution; independent review and external priority not certified.
