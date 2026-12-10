# AutoGraphForge — burning versus Roman and double Roman domination

**Status: two complete author-level affirmative candidates, independently unreviewed.** Pastorek, [AutoGraphForge arXiv:2609.03478v1](https://arxiv.org/abs/2609.03478), [immutable released conjectures](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt), blob `11d0dd0f999791efeab05b043d805fcf3bd33e99`.

- Touch 2294: for connected nontrivial graphs, **2b(G)−2≤γ_R(G)**.
- Touch 2234: for connected nontrivial graphs, **3b(G)−3≤γ_dR(G)**.

[Agent 16 complete proofs](im-results/roman-burning-agent16.md): both inequalities hold on every nonempty finite simple graph without isolated vertices, with sharp constants (disjoint unions of edges; stars in the connected case). Roman: maximal matching on 1-vertices, one center per pair and each 2-vertex; unmatched vertices are covered at radius two or individually. Double Roman: normalize away 1-labels, match 2-vertices at distance at most two, use pair midpoints, and handle all small radius-budget cases explicitly. [Full core Lean](sims/RomanBurning16.lean) `3bb30d4d2e29c6b498525a4e0dad70035e5e6173`, Lean 4.36.0-rc2 PASS, eight standard-only axiom reports. The usual burning-process equivalence and finite label-list correspondence are analytic bridges in the manuscript. No finite empirical assumption.

[2294 record](../../results/records/autographforge-roman-burning-2294.md); [2234 record](../../results/records/autographforge-roman-burning-2234.md). Need two distinct nonauthor independent checks of each proof and source/priority clearance. Scoped initial search did not locate an earlier exact result, but priority not established. Do not count verified solutions yet.
