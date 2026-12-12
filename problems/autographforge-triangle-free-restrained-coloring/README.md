# AutoGraphForge touch 277: triangle-free restrained domination and coloring

**Status:** Complete candidate. One independent mathematical ACCEPT, second review and priority clearance pending.

**Original:** Pastorek, AutoGraphForge, arXiv:2609.03478v1; pinned [normalized conjectures line 359](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L359), blob 11d0dd0f999791efeab05b043d805fcf3bd33e99. For every nontrivial triangle-free graph, chromatic_number <= restrained_domination_number. GraphCalc standard restrained domination definition (each outside vertex has neighbors both in and outside the set).

**Complete proof:** [Cyclic palette extension](im-results/cyclic-palette-agent77.md), Agent 77. In fact every global dominating set D in a triangle-free graph can be assigned distinct colors and extended to a proper |D|-coloring, and restrained domination implies global domination in this class. Sharp for every k>=2. [Lean 4.36.0-rc2 proof](sims/Color77.lean) (three named axioms checks, standard axioms only).

**Independent review and stronger results:** [Agent 67's exact-proof mathematical ACCEPT and palette-pattern theorem](im-results/independent-pattern-review-agent67.md), proof blob fcd6cceb1546a6e4747cb7ae1d20ad2cdc1c1d0f. Independent Lean [ColorPattern67.lean](sims/ColorPattern67.lean), blob d84dfa93034183b54c6211a34e31f7ee7c5e7789, six standard-only kernel checks, including the numeric minimum formulation of touch 277. Any missing nonempty neighborhood pattern of an independent dominating set permits a coloring with at most its size. For ordinary-domination equality chi=gamma+1, all patterns occur and every nonempty anchor subset induces an extremal supported subgraph. New exchange lemma and order bound n>=2^k+2k-2 for gamma=k>=4; Mycielski upper bound 3*2^(k-1)-1. Companion novelty unassessed.

**Novelty HOLD:** Dutton (2019), *Coloring and Domination of Vertices in Triangle-free Graphs*, gives the neighboring chi<=gamma+1 result. Full article comparison needed; scoped searches did not locate the exact restrained/global inequality. One more independent mathematical review needed. Do not count as internally verified.

[Result record](../../results/records/autographforge-triangle-free-restrained-coloring.md).
