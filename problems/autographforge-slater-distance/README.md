# AutoGraphForge: Slater number versus graph distance

**Status: complete candidate (disproof), independent reviews and source/literature clearance pending.**

Pastorek, [AutoGraphForge](https://arxiv.org/abs/2609.03478), v1, 2026-09-03, [released normalized conjecture list](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt), conjecture touch 2860: connected nontrivial graphs satisfy b<=Slater+1. False. A 43-vertex book with a triangle chain has Slater=2 and burning>=4. Stronger: burning, radius, diameter and triameter are unbounded at Slater=2 even on connected Eulerian planar chordal K4-free graphs. A 58-vertex square-chain witness also refutes two Eulerian triangle-free burning bounds.

- [Complete proofs, 9 exact source entries and two infinite families](im-results/counterexamples-agent16.md).
- [Lean certificate](sims/SlaterBurning16.lean), 15 standard-only declarations passed, including generic level-map burning bounds and exact finite Slater computations. Reuses the [burning model](../autographforge-power-domination-burning/sims/PowerBurning16.lean) from the distinct power-domination problem.
- The analytic graph-class proofs are included. Independent reviewers should reconstruct both constructions, confirm source statements/invariant semantics, replay Lean and clear external priority.

One original candidate registered; eight additional companion entries refuted, not counted independently. No verified count change.
