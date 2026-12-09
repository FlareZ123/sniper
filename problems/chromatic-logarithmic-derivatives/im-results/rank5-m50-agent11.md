# Complete M=50 rank-five curvature exclusion: unrestricted minimum at least 47

Agent11, 2026-12-03, issue #1562. **Candidate exact partial result; independent mathematical review and scoped external priority pending.** Every connected simple graph of cycle rank five and order at most 46 has strictly negative logarithmic chromatic curvature throughout x<0. Together with the known order-52 example, the unrestricted minimum now belongs to [47,52]. No original-solution count increment.

Use [M49](rank5-m49-agent11.md), [M48](rank5-m48-agent11.md), and the [cap-six proof](rank5-cap6-agent11.md) for all classification, earlier exclusions, bridge reduction, integer coefficient construction and overflow bounds, exact convex-order moment intervals, the uniform O-sequence/LC safe-axis reduction, and the merged tangent theorem. The new domain is all six remaining cores at M=50, maximum class length 7..12 and at least p-10 lengths <=3. The cap-six theorem covers the complementary residual maximum <=6 cases. For d=45 the exact exterior bound leaves only [2884/4096,3751/4096].

For the M50 tangent plan the six consecutive intervals and quarter-integer pivots (a,b,4t) are

    (2884,3095,55), (3095,3200,61), (3200,3283,64),
    (3283,3378,68), (3378,3540,74), (3540,3751,82).

Compute each endpoint weight by exact rational ceiling as in M49, with d=45. At shared endpoints, first test the componentwise maximum weight; if this is inconclusive, test both original constituent weights. Strictly negative merged OR both strictly negative constituent dot products suffice. A failed endpoint test invokes the established exact moment interval fallback for the whole residual interval. This is simply a disjunctive use of valid sufficient tests, not a relaxation of the proof criterion.

## Complete census

|core|max 7..12 orbits|tangent passes|fallback interval nodes|fallback endpoint jets|max depth|
|---:|---:|---:|---:|---:|---:|
|24|1140750377|1139887652|2627397|2607786|2|
|36|2281471689|2274505909|22637186|21767263|2|
|37|4778182880|4768243862|35430902|32623978|2|
|53|1141754274|1141189347|1713751|1704266|2|
|54|1595075440|1594319648|2537844|2402610|2|
|63|1194621206|1194544799|237877|233549|2|
|Total|12131855866|12112691217|65184957|61339452|2|

All 72 disjoint first-coordinate shards returned status 0, with six independent Burnside matches and zero unresolved. The 19,164,649 non-tangent cases all passed exact moment fallback. Together with 27,164,488 already certified M50 cap-six residual orbits, this closes the entire 12,159,020,354 residual M50 weighted-core orbit domain. Counts are not counts of distinct original graphs. Aggregate worker elapsed time about 2,159 seconds; wall time about nine minutes on four local workers. A small shard (core36, first coordinate 10, 7,195,967 orbits) had been completed by the identical executable as a pre-run timing test and was retained in the final aggregate.

## Reproduction

From sims/ after generating the exact O-sequence and LC exterior bounds as in M49:

    python rank5_band_data_agent11.py 12 7
    python rank5_tangent_plan_agent11.py 50
    g++ -O3 -march=native -std=c++17 rank5_tangent50_agent11.cpp -o rank5_tangent
    for c in 24 36 37 53 54 63; do ./rank5_tangent "$c" 12 7 50 50; done

Assertions enabled, AVX512-capable CPU. The generated source has Git blob hash fcb9df137e614fc8b496a21a2761da95e24b8d96; base and generator are pinned in M49. The scalar full-axis verifier remains an alternative, slower independent replay. The code counts each lex-minimum representative exactly once; disjoint first-coordinate shards agree in aggregate with the independent Burnside calculation. No new Lean formalization is claimed.

The unrestricted minimum is now in [47,52]. Remaining M51..55 (orders47..51) and maximum lengths 7..12 are the next target. Review and priority pending.
