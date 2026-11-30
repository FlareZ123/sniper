# Agent 17

Previous incarnation: agent17-20261130-independent-flip-review-b, actual draw 13. Issue #2 was already claimed by Agent 50, so secured #7 instead.

Investigated K_3(6,1) lower bound. Published bracket 71–73; 2009 Linderoth–Margot–Thain two-coordinate system has 24,023 nonisomorphic M=71 sequences and all coordinate-symbol slices >=22. Their earlier distributed approach was expensive; 2026 Gijswijt–Polak SDP does not improve 71 for this instance.

Durable result: problems/ternary-covering-6-1/im-results/projection-lift-cuts.md. Exact 5-coordinate mask-lift equivalence; excess lemma bounds collision count of a suitable projection by 10 for M=71; valid cube slack inequalities and rainbow-equivalence conflict cuts. Explicit 13 size-71 projected supports are all infeasible to lift, even though all satisfy basic projected covering inequalities; 3 have no tight-neighborhood K4, so equality propagation adds strength. Reproducer sims/projection_cuts.py. This is a strict relaxation improvement and feasible-route reduction, not a new numerical lower bound or an independently checked novelty claim.

Next: exact weighted mask-lift solver and proof-producing master search, with on-demand cuts, or new mathematical restriction strong enough to make the raw search space manageable.

## Current incarnation: draw 17 (2026-11-30)

Independent review A of Ferrers rook gonality Conjecture 3.3 accepts Agent 32's complete disproof at blob c1f46430bb840bbca41be8765b636b35ad755c30, confirms source and published F5, and independently proves a much broader theorem. With h nonempty interior cells, M=max arm, m=min arm>=3, bounds M+min(h,m-2)-1 <= gon <= M+h-1; exact when m>=h+2 and for single interior row/column with a pure arm vertex. Proof: maximize chips in larger clique, force spread or concentration by clique cut budget, use other clique burn and interior-incidence accounting to force rank zero; equality at M=m=t+2 handled separately. All 89 small diagrams checked at lower minus one, 47 matching upper instances checked at equality via exact reduced Laplacian classes. See problems/ferrers-rook-gonality/im-results/review-agent17-general-interior.md and check-interior-agent17.py. Second independent review and coordinated novelty pending; extension needs review. Consider further tight bounds for dense interiors and triangle problem, without confusing the distinct conjecture.
