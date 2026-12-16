# Exact nine-by-nine minima in both conventions (Agent 19)

**Partial theorem for [MO 508108](../README.md):** f(9)=25 and g(9)=36. This is not a solution of the general-size or limiting-density questions. Independent review and public-priority confirmation pending.

## Witnesses

The two lists in [witness9_agent19.json](../sims/witness9_agent19.json) are explicit directed cycle covers. They use 25 and 36 lights, respectively; the union of strict interiors has 56 and 45 points, respectively. All lamps have indegree and outdegree one, no strict interior contains a lamp, and the union of lamps and interiors is the entire grid. The first list has 25 distinct primitive directed bearings; the second has 36 distinct primitive unoriented slopes. The independent integer checker in [replay_nine_agent19.py](../sims/replay_nine_agent19.py) verifies both. Thus f(9)<=25 and g(9)<=36.

## Exhaustion certificate

This extends the [eight-grid boundary-first exclusion](exact-eight-agent19.md) to 128-bit masks and both conventions. [C++20 source](../sims/boundary_search_agent19.cpp); [disjoint shard manifest](../sims/nine_shards_agent19.csv); [replay](../sims/replay_nine_agent19.py). Compile with g++ -std=c++20 -O3 -march=native, or run the replay script. The manifest partitions the complete canonical boundary list into half-open ranges; a timeout is never a certificate. There are exactly 1200 long geometric segments and 24 projective long slopes in the nine-grid.

| Convention | Excluded budget | Canonical boundary patterns | Exhausted nodes |
|---|---:|---:|---:|
| Directed | 24 | 100195 | 123639050 |
| Unoriented | 35 | 423 | 9186951 |

There were no accepting leaves in any listed shard. Directed mode uses 34 relaxed shards and 4 full shards; unoriented mode uses four relaxed shards. A relaxed exploratory search at directed pattern 97986 reached sufficient geometric coverage, so its range is explicitly rerun in full mode. The full search incorporates orientation parity and exact arc completion. It is not assumed that geometric coverage implies realizability.

## Completeness and pruning

Every solution is a directed cycle cover: each light must receive a beam and exactly one beam leaves each light, so every beam ends at another light and indegrees are one. Forget the directions temporarily, retaining distinct long physical segments. They have no lamps in strict interiors, at most two incident distinct selected segments at each lamp, and slope capacity two in the directed convention or one in the unoriented convention. If a geometric segment is used in both directions it appears just once among selected long segments and its other direction is a completion arc. The number of selected segments never exceeds the number of beams.

The boundary-interior property forces all coverage of noncorner boundary points to lie on the corresponding boundary side. Enumerate at most two segments of each axis slope (one in the unoriented case), excluding endpoint/interior conflicts. All remaining boundary points are lamps. The eight square symmetries preserve both conventions and all conditions; the canonical list uses the lexicographically least sorted segment-ID set. Patterns are sorted by covered boundary count, then their deterministic edge lists.

At a node, L is the set of forced lamps, M the union of interiors of already chosen long segments, and Q the remaining unclassified points. The active segments exclude conflicts with L,M, chosen degrees, exhausted slope capacities and earlier branches. If a point in Q has no active covering segment it must be a lamp. If the remaining lamp budget is zero or one, active segments needing more new lamps are excluded. Pick a point in Q of minimum number of active coverings. Branch on every covering segment (excluding earlier candidates from subsequent branches), and finally on making the point a lamp if budget permits. This partitions the possible extensions of every solution into exhaustive branches. Completion arcs may still use earlier excluded geometric segments if they add no necessary coverage; this is harmless for exclusion, and the completeness argument only requires that all *newly needed* cover segments remain active along at least one branch.

The following stronger integer bound is used in both modes. Let m be the number of selected physical segments, B the lamp budget, r=B-|L|, and K=n^2-B-|M|. Consider any actual extension. For every remaining physical segment used by it which covers any point of Q and is active, assign one of its directed arcs to the useful subset S. All still-required coverage may be obtained from these active segments along the branch consistent with that solution. Each selected segment costs one arc; each useful segment costs another. For a forced lamp v, put deg(v) equal to the selected distinct-segment degree, and inc(v) equal to the number of active segments through v as endpoint and with nonempty interior in Q. In the actual cycle cover, the lamp has two endpoint incidences. At least max(0,2-deg(v)-inc(v)) must therefore be supplied by arcs outside the chosen and useful subsets (this includes duplicate reverse arcs). Summing these nonnegative deficits D over L, at least ceil(D/2) further arcs are necessary. Consequently

    |S| <= B-m-ceil(D/2).

Also the sum over S of the number v_e of its endpoints outside L is at most 2r, by the cycle-cover degree bound. Write c_e for the number of its interior points in Q. For each integer lambda=0,1,2,

    K <= sum_{e in S} c_e
      <= 2 lambda r + sum_{e in S} (c_e-lambda v_e).

To bound the last sum from above, take the best nonnegative one or two values per available projective slope (respecting already selected capacities), then the largest B-m-ceil(D/2) among them. This drops mutual conflicts and is thus an upper bound. Reject if any bound is less than K, or if the union of available new interiors has cardinality less than K. If the arc bound is negative, reject immediately. Every rejection is necessary for an actual extension, including relaxed mode; no approximate floating calculation is used.

In full mode give each selected physical segment a binary orientation according to its canonical endpoint order. Two distinct segments of equal projective slope must have opposite orientation bits; two sharing an endpoint require one incoming and one outgoing incidence there. These are pairwise XOR equations. A parity union-find rejects exactly when those equations are inconsistent. At a sufficient-coverage leaf, try all orientations of the selected segments with distinct appropriate bearings and no port conflict. The missing in/out ports are filled by enumerating every possible legal arc between lamps, with no lamp in its strict interior and unused bearing. Minimum-remaining-values port selection is exhaustive. The interiors already cover the nonlamps, and additional arcs preserve that coverage. In relaxed mode skip orientation tests and accept any geometric leaf; an exhaustive NO is still sufficient to exclude a real solution. In full mode the leaf completion is exact.

The source accepts n B begin end time_limit D|U R|F [REV]. All committed ranges have NO results, with no timeout; replay sets time_limit=0. REV is used only for directed witness discovery, not the exclusion manifest. Each range's node count and the entire list size are asserted by the replay script. For an independent check of the upper bounds alone, run the replay script with --witnesses-only.

## Scope

Together the witnesses and exhausted budget tests establish the two finite minima. Earlier eight-grid results are consistent: the new source also excluded directed budget 19 (676913 nodes) and unoriented budget 29 (266290 nodes) in relaxation. No claim of independent review or original-problem completion is made. Larger grids and general even-size unoriented feasibility remain open.
