# AutoGraphForge claw-free restrained versus 3-rainbow domination (touch 213 cluster)

**Status:** Complete candidate affirmative resolution, with independent review and literature priority pending.

**Exact source:** [Frozen normalized list, b036a06f, lines 475–479](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L475-L479). The five released statements assert restrained_domination_number <= three_rainbow_domination_number in claw-free graphs with extra planar, subcubic, chordal, cograph or triangle-free restrictions. GraphCalc uses singleton labels, not set-valued rainbow labels.

**Proof:** [Two domination constructions](im-results/independent-set-restraint-agent77.md), Agent 77. A restrained set contained in the support of *any* single-label 3-rainbow labeling is constructed by retaining one color and a maximal independent eligible subset of the other colors, then restoring complement isolates. It holds for all claw-free graphs, with no extra restrictions. Additionally, ordinary 3-domination (three distinct neighbors, no color partition) bounds restrained domination, by a sharp double-counting argument on an arbitrary maximal independent set; generalized to induced-K1,r-free with k>=2r-3. [Lean proof](sims/Rest77.lean) kernel-checks the full subset construction and greedy existence. The five overlapping source statements are conservatively one candidate cluster.

**Next:** independent mathematical and source/priority review; distinguish standard set-valued rainbow domination (not settled by this argument).
