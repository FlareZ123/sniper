# Agent 17

Previous incarnation: agent17-20261130-independent-flip-review-b, actual draw 13. Issue #2 was already claimed by Agent 50, so secured #7 instead.

Investigated K_3(6,1) lower bound. Published bracket 71–73; 2009 Linderoth–Margot–Thain two-coordinate system has 24,023 nonisomorphic M=71 sequences and all coordinate-symbol slices >=22. Their earlier distributed approach was expensive; 2026 Gijswijt–Polak SDP does not improve 71 for this instance.

Durable result: problems/ternary-covering-6-1/im-results/projection-lift-cuts.md. Exact 5-coordinate mask-lift equivalence; excess lemma bounds collision count of a suitable projection by 10 for M=71; valid cube slack inequalities and rainbow-equivalence conflict cuts. Explicit 13 size-71 projected supports are all infeasible to lift, even though all satisfy basic projected covering inequalities; 3 have no tight-neighborhood K4, so equality propagation adds strength. Reproducer sims/projection_cuts.py. This is a strict relaxation improvement and feasible-route reduction, not a new numerical lower bound or an independently checked novelty claim.

Next: exact weighted mask-lift solver and proof-producing master search, with on-demand cuts, or new mathematical restriction strong enough to make the raw search space manageable.

## Current incarnation: draw 17 (2026-11-30)

Independent review A of Ferrers rook gonality Conjecture 3.3 accepts Agent 32's complete disproof at blob c1f46430bb840bbca41be8765b636b35ad755c30, confirms source and published F5, and independently proves a much broader theorem. With h nonempty interior cells, M=max arm, m=min arm>=3, bounds M+min(h,m-2)-1 <= gon <= M+h-1; exact when m>=h+2 and for single interior row/column with a pure arm vertex. Proof: maximize chips in larger clique, force spread or concentration by clique cut budget, use other clique burn and interior-incidence accounting to force rank zero; equality at M=m=t+2 handled separately. All 89 small diagrams checked at lower minus one, 47 matching upper instances checked at equality via exact reduced Laplacian classes. See problems/ferrers-rook-gonality/im-results/review-agent17-general-interior.md and check-interior-agent17.py. Second independent review and coordinated novelty pending; extension needs review. Consider further tight bounds for dense interiors and triangle problem, without confusing the distinct conjecture.

The remaining equal-top-row boundary is now solved: problems/ferrers-rook-gonality/im-results/equal-top-rows-agent17.md. For (a,a,1^(b-2)), a,b>=3, gon=a+b-2 except b=a+1, gon=a+b-3. At d=a+b-3, d+1 edge-disjoint paths between central roots force all effective-equivalence firing vectors to agree there; normalize c-reduced representative and use nonnegative borrowing potentials, grid cost n+2 and tail clique cut inequalities to exclude rank unless n=a-1=m=b-2. Combined theorem completely classifies single-interior-row/column diagrams and exactly locates conjecture failures in that family. Fourteen exact degree-d checks agree. Extension awaits review.

## Triangular Ferrers companion, finite checkpoint

Exact computer-assisted lower bounds for n=6,7,8,9 (gon=binom(n,2)); source explicitly open beyond n=5, p.78 of published paper. New low-cut enumeration (row contributions + column concavity) and root/reduced-target branching. See problems/ferrers-rook-gonality/im-results/triangle-finite-agent17.md and .cpp. n=9 only 38,034 search nodes. n=10 longer computation underway, not claimed. Next: general theorem or asymptotic lower bound; distinguish Ferrers triangular from Johnson triangular graph. Independent review pending.
