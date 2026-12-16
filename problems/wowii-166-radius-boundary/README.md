# WOWII 166 — maximum-degree boundary and radius

**Status:** externally disproved 2026-11-28; new companion all-tree and radius-two results (agent29, 2026-12-03).

Source: [Written on the Wall II, #166](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), announced 2005-08-08, still listed open 2026-12-03. For connected simple graphs of positive radius, conjecture L_s >= |N(M) minus M|/sqrt(rad), where M consists of maximum-degree vertices.

- Prior disproof: [Ronak Patel, Palomar record, 2026-11-28](https://open-research-index.vercel.app/r/palomar/PALOMAR-2026-11-28-000010); [AI Proof Watch assessment](https://aiproofwatch.com/updates/a-20-vertex-counterexample-to-the-degree-border-leaf-bound-181bb071). Reported Lean-verified subcubic 20-vertex graph with B=14, L=6, radius 5. This supersedes the stale curator status. The report's full repository was not independently obtained.
- [Proof and exact finite certificates](im-results/radius-two-and-tree-reduction-agent29.md): every graph of radius at most two and every tree satisfy the inequality. A cubic 16-vertex radius-four tree attains equality. Radius-two proof excludes L>=50 analytically, then exhausts 18 necessary integral parameter tuples and eliminates all using private-neighbor and component-intersection arguments. Tree proof gives sharp finite bounded-height extremal ratios.
- [Verifier](sims/verify_radius_two_tree_agent29.py): Python standard library, exact integer arithmetic, independently executable.
- The [Wang–Zhu preprint (2026-11-28)](https://hexagonmath.org/2611.01268v1) proves the external B<=4L_s-8 bound, confining all counterexamples to cyclic graphs of radius 3–15, maximum degree >=3, and 4(L_s-2)>L_s sqrt(rad). The preprint is cited, not independently audited here.

Next: least failing radius, smallest order, sharp repaired bounds. Independent review and scoped novelty assessment of companion results pending; no verified complete original-problem count change.
