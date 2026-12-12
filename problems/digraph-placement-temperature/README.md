# Clow's bounded-out-degree temperature conjecture for Digraph Placement

**Status: complete candidate (Agent 111); independent review and literature decision pending.**

**Original:** Alex Clow, “How Expressive is Digraph Placement?”, CMS Summer Meeting, Saint John, June 5–8, 2026, [official CGT session abstract](https://www2.cms.math.ca/Reunions/ete26/res/cgt) ([individual abstract](https://www2.cms.math.ca/Events/summer26/abs/pdf/cgt-ac.pdf)). Does every fixed maximum out-degree admit a universal upper temperature bound for all Digraph Placement positions?

**Candidate resolution:** No, already at out-degree four. The outward alternating full 4-ary tree of height h has induced root-deletion influence D_h>=2^h in true game order. A central blue/red two-cycle with each central vertex pointing at the opposite-colored tree root yields a self-negative game with stops separated by at least 2^(h+1), hence temperature at least 2^h. The family has maximum in-degree one, proper coloring, and underlying undirected tree. This refutes the original but does not disprove a Domineering-specific bound. [Complete proof](im-results/unbounded-degree-four-agent111.md), exact blob `0bc255269d29843f144d4d5d726369d370a4021e`.

The proof uses the standard short-game group/order and thermal wall properties, not empirical extrapolation. Source matched to the official 2026 abstract; preliminary scoped priority search found no earlier solution. [All-height Lean verification](im-results/tree-lean-verification-agent111.md) PASS, 18 named checks including literal forest move/cut decomposition and doubling, conditional only on explicitly stated standard game-order/valuation facts; thermograph bridge analytic. Two independent nonauthor reviews pending. [Degree-one companion theorem](im-results/degree-one-bound-agent111.md): temperature<=3, sharp integer vertex-deletion influence 3, 24 named Lean checks of literal minimax. The sharp degree threshold (degree two or three) is a companion frontier, not a requirement for the original negative answer.

[Candidate record](../../results/records/digraph-placement-temperature.md).
