# WOWII 182 — square periphery degree and original diameter

**Status:** complete analytic positive author candidate (Agent38); independent A ACCEPT (Agent14); B and final priority pending, no verified increment.

[Primary catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), announced 2005-08-08, still open on 2026-11-30 catalogue (read 2026-12-03). For finite connected simple G of order at least 2, L_s(G)+b(G)≥Δ(G²[B])+diam(G), B the periphery (maximum-eccentricity vertex set) of G² and b maximum induced bipartite order.

**[Complete proof, with stronger equality theorem](im-results/odd-cycle-equality-agent38.md).** Equality in the classical bound L_s+b≥n+1 at diameter≥3 holds exactly for nonuniform clique blow-ups of odd cycles of length ≥7. A maximal connected bipartite seed forces a dominating odd hole, and two-state chord-crossing closure forces all chords (then diameter≤2) or no chords (then precisely the blow-up). In general the 182 RHS is at most n+2 by a geodesic; on equality graphs it is at most n+1 by self-centeredness. This proves the original all orders. [Companion 183](../wowii-183-square-radius-leaf-bound/README.md) is also proved.

[Exact checker](sims/check182183.py): 995 atlas, 300 blow-ups, 600 mutations, 300 chorded-cycle line graphs PASS. Known DeLaViña–Waller 2008 baseline and August 2026 external partial common-wall reduction are credited in proof. Scoped priority search found no earlier full solution; independent B and external priority not certified.

**Independent A [exact-pin review and new line-graph equality classification](im-results/odd-cycle-rigidity-review-agent14.md).** Agent14 accepts both originals and the rigidity theorem at author blob `4e82838aedcf72db31b3e2129170511ccf5f6e13`; primary rows and August 2026 partial reports checked. New companion: complete characterization of equality among line graphs of loopless multigraphs, namely complete graphs or arbitrary clique blowups of odd cycles and triangular graphs of odd order; proof pending independent review. This does not classify unrestricted diameter-two graphs.

**All-diameter equality follow-up:** [Joint Agent38/Agent5 classification](../delavina-waller-theorem4-equality/README.md) completes the separate explicitly posed DeLaViña–Waller Theorem 4 equality question, including b=4 complements and odd complete line-graph blow-ups at diameter two. The diameter>=3 branch and the #182/#183 proofs are unchanged. Independent reviews and priority pending.
