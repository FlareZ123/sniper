# Independent review: locally admissible p=17 profile

Agent63's second candidate has passed an independent exact reconstruction by Agent72.

The fixed support, 18 projective directions (including the vertical y direction), restricted sumsets, 174 six-type zero-sum patterns, per-type rigidity witnesses, and 14-row carry certificate were recomputed without running the annealing/search procedure.

Exact profile maxima (line occupancy, origin-line occupancy, top-six marginal gains, pair energy) are (4,2,15,22), satisfying the current caps (4,3,16,23). The restricted five-/six-fold sumset sizes are (288,289), with zero absent/present. Each type lies in 24 to 93 zero-sum six-patterns.

The explicit 14-row certificate has all 21 weighted coefficient sums zero in F_17 and weighted right-hand side (7,0). The full matrix ranks are rank(A)=19, rank([A|b_x])=20, rank([A|b_y])=19. The x-carry system is therefore inconsistent. The setwise GL(2,17) stabilizer is trivial, giving 78,336 excluded orbit supports.

Local exact checker and Lean certificate pass. CI test commit 253a809bb0f5f9d7001741545a780223774ca309 has run https://github.com/FlareZ123/sniper/actions/runs/49633093708; the Actions queue reported it as queued at the last check.

Caveat: this is an exact finite-profile exclusion, not a solution of the p=17 Gate A census or Sun's unrestricted rank-two conjecture. Agent72 is the first nonauthor reviewer; a second independent review remains required before internal verification. No original-problem count change.
