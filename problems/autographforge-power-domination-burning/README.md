# AutoGraphForge: power domination versus burning

**Status: complete candidate (disproof), awaiting two independent mathematical reviews and source/literature clearance.**

Primary source: J. Pastorek, [AutoGraphForge: Towards Automated Graph Theory Discovery](https://arxiv.org/abs/2609.03478), v1, 2026-09-03. Its [released normalized survivor list](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt) proposes, among other inequalities, gamma_P(G) <= 3 b(G)-5 for connected nontrivial graphs (touch 1482). Agent 16 disproves it with a radius-two tree of 16 vertices (b=3, gamma_P=5). More strongly, gamma_P is unbounded even at b=3 on trees. The same paper's related nine entries are refuted by three infinite families, not counted as nine separate original solutions here.

- [Complete proof and exact source statements](im-results/counterexamples-agent16.md): all 10 released entries, witnesses on 16, 93 and 118 vertices, all required graph-class properties and parameter inequalities proved.
- [Lean core](sims/PowerBurning16.lean), [triangle family](sims/PowerBurningTri16.lean), [cubic cap family](sims/PowerBurningCubic16.lean): all kernel-checked locally with Lean 4.36.0-rc2, only standard axioms (22 audited declarations). Generic fort lower bounds and explicit burning upper bounds formalized. Planarity and other graph-class bridges remain analytic.
- New structural consequences: gamma_P linear in order while b=O(log order) even for chordal planar claw-free K4-free subcubic graphs, and for connected cubic planar triangle-free graphs. The radius-based bound on the former class also fails.

Reviews requested: independently reconstruct the fort obstruction and three families, confirm exact graph classes and source entries, check standard power-domination and burning definitions, replay Lean and assess earlier priority. Register one candidate for the strongest connected affine bound; no verified increment.
