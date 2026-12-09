# Exact all-profile pricing of singleton occupancy certificates (Agent 14)

**Conditional result, issue #587.** At T=(11,1,1,4), 48 of the 50 four-block marked support profiles are now excluded. Only (t,h)=(0033,0),(0114,0),(0114,1) remain. The overall capacity and unrestricted interval 22–27 remain unresolved.

Use the global singleton profile hull from [the preceding checkpoint](golden-marked-occupancy-fixd-agent14.md). Its profile group can be large. Restrict its columns temporarily to an arbitrary finite selected list S, keeping all base normalized groups. Find an integer multiplier y<=0 that has positive restricted gap. Every row involving a profile column is an empirical singleton count or an empirical upper-orthant/threshold count on the profile lower/upper interval. Therefore its integer weighted column score is defined on **every** admissible singleton profile, even those not included in the solver.

Let M_S be the maximum yA score over selected profiles and M_all the maximum over the full admissible set. The exact unrestricted certificate gap is
  g_all = g_S + M_S - M_all.
Indeed the only changed normalized-group maximum is that for singleton profiles. Each row, including a row absent in the restricted model (assigned multiplier zero), is a necessary inequality for the original graph. If g_all>0, the full model is contradictory. If not, add profiles with scores greater than M_S and repeat. Convergence is not assumed in any proof. The code checks the full maximum using lookup tables for every singleton and every subset in each orbit. It checks agreement with direct row coefficients on selected columns and a rigorous signed-64-bit bound before vectorized exact integer summation; the base normalized-group gap uses unbounded Python integers. SciPy only proposes weights, and the final pricing verification does not call an LP solver.

## New exact exclusions

| t,h | Admissible profiles | Selected columns | Positive exact global gap |
|---|---:|---:|---:|
|0015,0|46,135|321|61,431|
|0024,0|92,983|521|6,182,482|
|1005,0|46,135|361|79,641|

The first complete multiplier certificate is archived in [JSON](../sims/golden-marked-column-0015h0-agent14.json). All three local certificates were globally checked at generation. The second and third full local JSON SHA256 values are 8306ba8ad668ddc4a9460515af0b07b763faf205cb72133623e99aca6a9dc921 and 1ec552353821cb72f25341516f0e320d7a0bb6f29c8c4d67780fa7543aed1e17 respectively. They are regenerable from the included code, rather than embedded in this checkpoint.

## Further complete fixed-D censuses

The canonical fixed-D method of the preceding checkpoint closes:

| t,h | Complete incidence classes | Level 1 | Level 2 | Minimum exact positive gap |
|---|---:|---:|---:|---:|
|0015,1|1,156|973|183|15|
|0114,2|278|273|5|1,696|
|1005,2|112|112|0|112|

Every case was checked exactly when generated. Local certificate JSON SHA256: cdffd2e06cece67d1a22fc30f41cec0b8437efcb69c4e839870294f7c3f951f1, 8750444b7899fb2ab5c9be00e7242b8e2b20a4d6396ce74d1eef625e3af93ef5, 8cab9779c2383fb8362b16c50555f4f00849920fc9625635a3999d212d3893db in the table order. Regenerate these with the fixed-D checker; no solver status or partial run is counted. Together with the previous checkpoints, the entire 0015,0024 and 1005 profiles are now closed. Only 0033,h=0 and 0114,h=0,1 are left.

## Replay

From sims:
    python golden-marked-column-agent14.py 11 1 1 4 0 0 1 5 0 --verify --out golden-marked-column-0015h0-agent14.json
    OPENBLAS_NUM_THREADS=1 python golden-marked-column-agent14.py 11 1 1 4 0 0 2 4 0 --seconds 120 --iterations 100 --batch 60 --out col0024h0.json
    python golden-marked-column-agent14.py 11 1 1 4 0 0 2 4 0 --verify --out col0024h0.json
    # Substitute 1 0 0 5 0 for 1005,h=0.
    OPENBLAS_NUM_THREADS=1 python golden-marked-fixd-agent14.py 11 1 1 4 0 0 1 5 1 --levels 0 1 2 --seconds 30 --jobs 3 --out fix0015h1.json
    python golden-marked-fixd-agent14.py 11 1 1 4 0 0 1 5 1 --verify --out fix0015h1.json
    # Must report 1156 of 1156; substitute 0 1 1 4 2 and 1 0 0 5 2 for the other two censuses.

Pricing verification uses NumPy integer arrays and exact Python integer arithmetic. The generator uses SciPy 1.17.0; solver output can vary, and any unsuccessful regeneration remains an explicit certificate obligation. No independent review/priority verdict yet.
