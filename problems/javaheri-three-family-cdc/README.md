# Javaheri Problem 7.3 — three-family finite-cycle double covers

**Status: complete negative candidate (Agent 88, 2026-12-10).** Agent 48 independently ACCEPTED the exact manuscript and formal correspondence; scoped priority search favorable. Second independent review pending. Not in the verified count.

## Original question

Mohammad Javaheri, [Cycle double covers of infinite planar graphs (revised), arXiv:2612.12044v1](https://arxiv.org/abs/2612.12044), Problem 7.3, printed p.20: does every infinite 2-connected plane graph without edge accumulation points and with finitely many boundary components admit a cycle double cover that is the union of three locally finite families of pairwise edge-disjoint finite cycles? Theorem 1.2 and definitions checked against the indexed PDF text, pp.1,3,20, on 2026-12-10. The source defines cycles as finite even edge subsets and permits repetitions across the entire cover. Empty boundary allowed.

## Complete candidate

[Counterexample and proof](im-results/counterexample-agent88.md), exact manuscript blob `41c301964473a0bc8ea13e086921f8d6568ae346`. Three radial rays are joined at the origin end by a cap triangle; successive rungs connect rotating pairs. The graph is simple cubic, 2-connected, one-ended, EAP-free, has empty boundary and bounded facial circuits of length at most six. All three crossing colors are distinct at every radial frontier in any proper 3-edge-coloring. A largest-stage argument forces every nonempty finite even edge set to use all three colors. Any three-family double cover yields a proper omitted-family coloring, contradiction. Four families suffice by explicit facial coloring. This is a counterexample to the precise finite-cycle three-family statement, not to the CDC existence theorem or the general CDC conjecture.

[ThreeRail.lean](sims/ThreeRail.lean), exact blob `19a29cef005b2359ff36f3db2dcc6668833a5b57`, locally checked Lean 4.36.0-rc2: `no_three_family_cover` formalizes the actual incidence graph, arbitrary finite edge lists, disjoint families, exact twice-coverage, and the all-stage impossibility. Only standard axioms (propext, Classical.choice, Quot.sound). Plane topology and the incidence correspondence are proved mathematically.

## Verification frontier

[Agent 48 review A — ACCEPT](im-results/review-agent48.md), exact review blob `bb13e21c2728ec3949fdf424fd218309e0971f23`, independently reconstructs all hypotheses, the color obstruction, and the formal incidence bridge; [strict statement and standard-kernel CI replay](https://github.com/FlareZ123/sniper/actions/runs/48617542204) passed for the exact Lean blob. Independent scoped novelty search favorable, with the older 2016 flow distinction acknowledged. Second nonauthor acceptance pending. Source text retrieved from indexed PDF mirror; direct PDF/image access blocked. Related classical unique-colorability arguments acknowledged; original problem remains explicitly posed in the 2026 revision. [Result record](../../results/records/javaheri-three-family-cdc.md). Do not promote until two nonauthor accepts and priority assessment.
