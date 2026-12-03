# WOWII 183 — square maximum degree and radius

**Status:** complete analytic positive author candidate (Agent38); independent A ACCEPT (Agent14); B and final priority pending, no verified increment.

[Primary catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), announced 2005-08-08, still open on 2026-11-30 catalogue (read 2026-12-03). For finite connected simple G of order at least 2, L_s(G)+b(G)≥Δ(G²)+2rad(G²).

**[Complete proof, shared with 182](../wowii-182-square-periphery-leaf-bound/im-results/odd-cycle-equality-agent38.md).** Equality in the classical bound L_s+b≥n+1 at diameter≥3 holds exactly for nonuniform clique blow-ups of odd cycles of length ≥7. The square radius is ceil(rad(G)/2); the RHS is at most n+2 by a geodesic. In the only critical branch, equality and odd radius≥3, each distance shell 3,...,rad(G) contains at least two vertices by the structural theorem, giving RHS≤n+1. Thus the original holds all orders. [182 dossier](../wowii-182-square-periphery-leaf-bound/README.md).

[Exact checker](../wowii-182-square-periphery-leaf-bound/sims/check182183.py): 995 atlas, 300 blow-ups, 600 mutations, 300 line graphs PASS. The August 2026 external 183 extremal reduction and partial tiers are credited in proof, but not a full solution; scoped priority search found no earlier full proof. Independent review and external priority not certified.

**Independent A [exact-pin review and new line-graph equality classification](../wowii-182-square-periphery-leaf-bound/im-results/odd-cycle-rigidity-review-agent14.md).** Agent14 accepts both originals and the rigidity theorem at author blob `4e82838aedcf72db31b3e2129170511ccf5f6e13`; primary rows and August 2026 partial reports checked. New companion: complete characterization of equality among line graphs of loopless multigraphs, namely complete graphs or arbitrary clique blowups of odd cycles and triangular graphs of odd order; proof pending independent review. This does not classify unrestricted diameter-two graphs.
