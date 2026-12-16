# All eight-minimum generic masks at k=6,7: exact cubic exclusion

Author-level extension of the A60/A104 finite-model results, #5406. Independent review of the analytic geometry and computation pending; not a solution of all Q1.

## Result
For every actual generic saturated rank-two eight-minimum cell at k=6 or 7, the frozen deficit level has no complex cubic factor under the inherited A60/A58 geometric reduction. Consequently these nonhorizontal cells have the sharp inherited frequency O(q^(k-2) h^(2k-6+epsilon)), uniformly in height and admissible deficit, by A138's nonhorizontal summation. The horizontal cells already have the A66 sharp bound. No claim for unrestricted M>=9 or a new unrestricted exponent.

The finite model is the A60 bounded_fan60 overapproximation: normalize extremal rays to (1,0),(0,1); all smooth minimal fans are obtained by mediant insertions and reflection. Enumerate occupied row-sector subsets of size 3..k, with all-negative anchor M, exclude subsets contained in M consecutive sectors, require every signed ordered pair of minima to have a possible strict coordinate witness. For each support, form singleton, triangle-join and internal-diagonal linear coefficients. All singleton bits are on; exclude any form dominating an adjacent incomparable signed pair sum or the extreme overlapping pair sum. Impose sectorwise dominance on both boundary generators, identify equal coefficient vectors, require an internal diagonal to imply both joins in each incident triangle. Transitive implication closure and binary include/exclude recursion visit each remaining mask once. The result is a superset of actual cells, not a census of realized geometry. The omitted identically zero coefficient lists cannot be actual valid nonconstant deficit cells under the inherited geometry.

The independent C++ enumeration uses exact precomputed signed multiplicity groups. The balanced-star witness counts forms nonzero on a two-row transfer crossing exactly one minimum ray; the constant-line witnesses group all nonzero directional evaluations t and require each signed group to cancel. First jet is the nonzero vector sum c t^(n-1) lambda; if zero, rank at least 3 of sum c t^(n-2) lambda lambda^T certifies the second jet (rank modulo the prime 1000000007 suffices). The old A60 proof of these witnesses applies. All prefilters are necessary conditions only. Candidate directions include coordinate axes and perpendiculars of all projection vectors and all their differences. M<=8 gives at most 25 forms, coefficients <=21 and directional evaluation magnitude <=1764; the exact __int128 first-jet arithmetic is well within range. The earlier M6 n5 fan0 replay agrees with A60: 64684 masks, 41378 star, 22945 first, 0 second, 361 residual.

For every residual use the split-free second-root-jet certificate in [split-free-cubic-trace-agent66.md](split-free-cubic-trace-agent66.md): restrict the degree-n moment to an affine two-plane, squarefree top binary section of degree n modulo a prime, compute r2 in the finite etale algebra and prove its third additive compound invertible. Every acceptance is a concrete exact modular determinant test, even though trial planes are selected by a reproducible seeded generator. This excludes every geometric cubic factor of the moment and therefore of the level, by degree preservation and good reduction. Unsuccessful trials are not counted as certificates.

## Complete local results (2026-12-15 14:55Z)
| n=k-1 | fans | supports with masks | masks | star | first jet | second jet | trace2 | unresolved |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
|5|66|11232|65345760|29578254|35225413|32925|509168|0|
|6|66|45392|264360016|164956826|98649536|80607|673047|0|

Total 329705776 degree-mask instances, 1182215 residuals resolved by the new second-root-jet test. There were no full-trace, split-lift or unresolved fallbacks in the final totals. The local C++ and exact Python runs used disjoint contiguous fan ranges and disjoint residual line shards. Independent controls for the exterior arithmetic compare against the split lifting method. The per-fan expected counts and replay assertions are committed.

## Reproduction
From sims:
```sh
g++ -std=c++17 -O3 fan_fast66.cpp -o fan_fast66
python cubic_trace66.py
python run_m8_66.py 5 0 65
python run_m8_66.py 6 0 65
```
Shard the fan range for memory and time. [Push CI](https://github.com/FlareZ123/sniper/actions/runs/49567897557), head e63ece35b8596443f26c7f7e2ab60f96c6c2efb4; status queued at local completion, not claimed PASS. Tests on branch ci/agent66, exact scripts also published on main. The analytic input remains author-level pending independent review; no change to original-problem resolved count.
