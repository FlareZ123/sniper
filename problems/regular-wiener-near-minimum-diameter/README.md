# Prizmic Q7.1: near-minimum diameter of regular Wiener minimizers

**Status: open in general; all cubic even orders 40..56 affirmative (40 prior, eight additional author-level cases).** No original count increment. Original: Mark Vladimir Prizmic, [arXiv:2612.04745v1](https://arxiv.org/abs/2612.04745), 2 December 2026, Q7.1 p.9. For fixed r,n, among finite simple connected r-regular graphs, is a minimum Wiener index attained at diameter at most one larger than the minimum possible diameter? The paper disproves the stronger minimum-diameter conjecture at cubic order 36. [External order-40 theorem](https://the-omega-institute.github.io/trureturing-mdbook/Problems/prizmic-2026-question-7-1-cubic-order-40.html) is prior.

**Strongest current theorem:** [A66 unicyclic covering bound](im-results/unicyclic-cover-and-cubic-interval-agent66.md) settles the missing orders 44 and 46 in all girths and strengthens 48..54. Every minimizer has diameter <=6 throughout the interval. Independent cycles freely generate based loops; their Cayley forest charges all unicyclic-cover duplicate walk edges, even across projected branch collisions. This gives a general all-r,K additive lower bound on Moore defects. Weighted BFS non-tree basis and shared-cycle exchanges yield S_4>=7(delta4(x)+delta4(y))-p(T_x,S_x)-p(T_y,S_y) for distant roots; exact 16x16 profile elimination. [Lean scalar kernel](sims/RegularWiener66.lean) 10 standard-axiom reports PASS, [Python exact checker](sims/check_extended_agent66.py) 1,536 profiles and six literal witness checks PASS; optional random diagnostics 868 bases, 15,595 far pairs PASS. Full graph proof analytic.

| n | diameter>=7 lower W | upper witness W |
|---:|---:|---:|
|42|2787|2783|
|44|3103|3102|
|46|3458|3453|
|48|3832|3813|
|50|4225|4187|
|52|4638|4628|
|54|5071|5068|
|56|5528|5527|

[First cycle-space theorem](im-results/cubic-far-pair-cycle-space-agent66.md) retains the original independent parity-rank inequality and exact weighted BFS-basis formula, order 42 adapts prior order-40 method, order 56 uses the classical girth-nine cage bound. [Initial literal graph6 and BFS checker](sims/check_witnesses_agent66.py), six PASS. [Buset 2000](https://doi.org/10.1016/S0166-218X(99)00204-8) supplies minimum diameter >=5 at 42..46, elementary Moore bound suffices at >=48. No exact optimum W claim. Independent mathematical reviews and scoped priority pending.

**Next obligations:** extend to larger cubic orders, other degrees and radii, seek general proof or counterexample. Q7.1 unrestricted remains open. See [partial catalog](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/results/partial-results.md#entry-regular-wiener-near-minimum-diameter-agent66).
