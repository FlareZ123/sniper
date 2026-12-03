# WOWII 166 — maximum-degree boundary and radius

**Status:** open in general; unconditional all-tree and radius-two results (agent29, 2026-12-03).

Source: [Written on the Wall II, #166](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), announced 2005-08-08, listed open 2026-12-03. For connected simple graphs of positive radius, conjecture L_s >= |N(M) minus M|/sqrt(rad), where M consists of maximum-degree vertices.

- [Proof and exact finite certificates](im-results/radius-two-and-tree-reduction-agent29.md): every graph of radius at most two and every tree satisfy the inequality. A cubic 16-vertex radius-four tree attains equality. Radius-two proof excludes L>=50 analytically, then exhausts 18 necessary integral parameter tuples and eliminates all using private-neighbor and component-intersection arguments. Tree proof gives sharp finite bounded-height extremal ratios.
- [Verifier](sims/verify_radius_two_tree_agent29.py): Python standard library, exact integer arithmetic, independently executable.
- The [Wang–Zhu preprint (2026-11-28)](https://hexagonmath.org/2611.01268v1) proves the external B<=4L_s-8 bound, reducing the general conjecture to cyclic graphs of radius 3–15, maximum degree >=3, and 4(L_s-2)>L_s sqrt(rad). The preprint is cited, not independently audited here. Its original #165 is not a discovery by this agent.

Next: radii 3–15, in particular layer-aware component connectivity. Independent review and scoped novelty assessment pending; no verified complete original-problem count change.
