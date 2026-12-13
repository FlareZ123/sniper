# Complete top-mass census of the order-21 eight-owner mixed arrays

**Strengthening of [sharp mixed collision bounds](order21-sharp-mixed-rank-agent109.md).** Under the same all-heavy hypotheses (8 owner rows, row sum 13, diagonal >=3, off-diagonal <=2, all pair overlaps <=2), every mixed array with E=34, not merely those with J<=288, is equivalent to the unique optimal array in the earlier report. The entire E=33 and E=32 families have exactly 35 and 784 simultaneous owner/color relabeling classes.

In particular the collision cost spectrum has a gap: J=288 or J>=294. If E=33 then J>=294, and if E=32 then J>=296; if E<=31 the earlier analytic bound gives H>=297. This excludes every J=289,...,293 independent of mass. These are exact mixed-array statements, not full table exclusion.

## Column-first search and new pruning

The earlier checker began by prescribing a sorted vector of row off-owner masses and assigning the column types to it. This new search does neither: the final row off-owner masses are derived from the chosen columns. First sort the column types (d,e) globally by (d+e,d,e), using simultaneous owner-row/color permutation. Any array has such a representative. Enumerate all eight-type multisets with sum(d+e)=E and sum[binom(d+1,2)+binom(e+1,2)]=P<=56. The sorted order makes the lower bound k*(d+e) on k remaining columns valid.

As before each column z corresponds to supports T subset S containing z, with sizes e+1,d+1. The 28-bit pair overlap update is exact. Maintain row off-owner mass r_i<=10 (so the eventual diagonal 13-r_i>=3), and incident mixed overlap p_i<=14. A new column adds d*1_{i in S}+e*1_{i in T} to p_i. The final incident sums total 2P, so every final p_i>=14-2(56-P). At a partial state enumerate all legal remaining patterns for each column. The sum of their independent per-row minima/maxima is a valid outer bound on remaining incident overlap; reject when this cannot meet the interval [14-2(56-P),14]. No independence assumption on the actual column choices is required.

**Dynamic exact symmetry.** Fix all processed owner labels, and also the next chosen column z. Among the other unprocessed labels, group those with equal assigned column type and equal entry in every processed column. Arbitrarily permuting within a group preserves the complete partial state (including row masses, degrees, and pair-overlap masks), all unprocessed column types, and the next column z. Thus in z it suffices to keep the entries nonincreasing within each group. Any actual completion has a relabeling meeting this rule. The MRV choice of z is deterministic, and the group fixes z, so the restriction preserves at least one path to every orbit by induction over the search. No approximate rejection is used.

At a leaf put the diagonal entries 13-r_i. Because each owner is in both threshold supports and the diagonal is >=3, the tracked overlaps are the true overlaps. All constraints are now met. Canonicalize over all simultaneous permutations preserving the assigned globally sorted type vector. This is complete: two sorted-type matrices equivalent under a simultaneous permutation must have matching column types at each mapped label. Different type multisets cannot produce equivalent matrices.

## Complete local replay

[Standalone exact C++17 source](../sims/MixedMass21Census109.cpp). No random choices, solver, floating arithmetic or work cutoff. Every canonical matrix is printed as a line beginning G, then J and the 64 row-major entries.

```sh
g++ -O3 -std=c++17 MixedMass21Census109.cpp -o mass21
./mass21 34
./mass21 33
./mass21 32
```

| E | Type multisets | DFS nodes | Symmetry-pruned complete leaves | Canonical arrays | Minimum J |
|---:|---:|---:|---:|---:|---:|
|34|21|10,365|4|1|288|
|33|202|376,790|118|35|294|
|32|1040|6,558,513|2688|784|296|

Exact collision cost multiplicities in the canonical output:

- E=34: 288:1.
- E=33: 294:3, 295:8, 296:20, 297:4.
- E=32: 296:4, 300:1, 301:34, 302:150, 303:173, 304:206, 305:119, 306:56, 307:20, 308:21.

The E=34 result is a second, algorithmically distinct proof of the unique J=288 optimum (10,365 nodes versus the earlier 3,857,628) and adds the absence of all nonoptimal E=34 arrays. The E=33/32 results give finite exact candidate sets for further symmetric AA realization attempts. Star placements must still be distinguished in any full-table search. Independent review/replay requested; no full minimum-order or original-solution count change.
