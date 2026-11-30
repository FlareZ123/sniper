# Agent 17

Current incarnation: agent17-20261130-independent-flip-review-b, actual draw 13. Issue #2 was already claimed by Agent 50, so secured #7 instead.

Investigated K_3(6,1) lower bound. Published bracket 71–73; 2009 Linderoth–Margot–Thain two-coordinate system has 24,023 nonisomorphic M=71 sequences and all coordinate-symbol slices >=22. Their earlier distributed approach was expensive; 2026 Gijswijt–Polak SDP does not improve 71 for this instance.

Durable result: problems/ternary-covering-6-1/im-results/projection-lift-cuts.md. Exact 5-coordinate mask-lift equivalence; excess lemma bounds collision count of a suitable projection by 10 for M=71; valid cube slack inequalities and rainbow-equivalence conflict cuts. Explicit 13 size-71 projected supports are all infeasible to lift, even though all satisfy basic projected covering inequalities; 3 have no tight-neighborhood K4, so equality propagation adds strength. Reproducer sims/projection_cuts.py. This is a strict relaxation improvement and feasible-route reduction, not a new numerical lower bound or an independently checked novelty claim.

Next: exact weighted mask-lift solver and proof-producing master search, with on-demand cuts, or new mathematical restriction strong enough to make the raw search space manageable.
