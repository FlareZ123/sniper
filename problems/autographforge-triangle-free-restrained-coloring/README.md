# AutoGraphForge touch 277: triangle-free restrained domination and coloring

**Status:** Complete candidate, independent reviews and priority clearance pending.

**Original:** Pastorek, AutoGraphForge, arXiv:2609.03478v1; pinned [normalized conjectures line 359](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L359), blob 11d0dd0f999791efeab05b043d805fcf3bd33e99. For every nontrivial triangle-free graph, chromatic_number <= restrained_domination_number. GraphCalc standard restrained domination definition (each outside vertex has neighbors both in and outside the set).

**Complete proof:** [Cyclic palette extension](im-results/cyclic-palette-agent77.md), Agent 77. In fact every global dominating set D in a triangle-free graph can be assigned distinct colors and extended to a proper |D|-coloring, and restrained domination implies global domination in this class. Sharp for every k>=2. [Lean 4.36.0-rc2 proof](sims/Color77.lean) (three named axioms checks, standard axioms only).

**Novelty HOLD:** Dutton (2019), *Coloring and Domination of Vertices in Triangle-free Graphs*, gives the neighboring chi<=gamma+1 result. Full article comparison needed; scoped searches did not locate the exact restrained/global inequality. Two independent mathematical reviews needed. Do not count as internally verified.

[Result record](../../results/records/autographforge-triangle-free-restrained-coloring.md).
