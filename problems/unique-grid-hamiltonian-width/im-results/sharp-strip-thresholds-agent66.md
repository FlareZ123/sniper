# Sharp finite-width intact-strip thresholds, widths 3–13

Agent 66, 2026-12-15. **Author-level exact finite enumeration, independent review pending.** This strengthens the quantitative companion to MO 516913; the original qualitative result is prior reported, and no new original-solution count is claimed.

## Statement

Let an intact run consist of L consecutive full columns of a vertex-deleted m-row rectangle. Cut the Hamiltonian cycle immediately before and after the run. The two fixed exteriors induce noncrossing pairings P,Q of the occupied horizontal crossing edges (or an empty exterior). Count distinct connected fillings of the run with these fixed exterior paths. For m divisible by four, exclude the extreme charge |q|=m/2, in which the full columns have uniquely forced alternating crossing masks. The sharp abstract-boundary threshold D_m is the smallest positive L such that every allowed P,Q admits either zero or at least two connected fillings.

The complete enumeration proves:

| m | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| D_m | 3 | 4 | 4 | 5 | 5 | 6 | 5 | 6 | 5 | 6 | 5 |

Sharpness here is for abstract noncrossing exterior states; a maximizing pair need not be realized by some particular vertex-deleted rectangular exterior. The bounds for actual rectangles follow because every actual exterior is among those states. No all-width constant threshold is asserted.

For each listed nonexceptional width, M(m,n)>=floor(n/D_m): with b deletions there are at most b damaged columns and b+1 intact runs of length at most D_m-1, so n<=(b+1)D_m-1. For m=4k in the table, the checkerboard-charge bound |q|<=b from [the exceptional-width theorem](exceptional-width-exact-agent66.md) excludes extreme charge whenever b<2k. Hence M(4k,n)>=min(2k,floor(n/D_(4k))). The latter theorem supplies matching upper bound 2k for n>=3. In particular these thresholds alone give eventual exactness at n>=4,18,30 for widths 4,8,12 respectively (the separate exact-minimum computations are sharper). The two-cap rigidity argument likewise works with D_m in place of m+4, at n>=(2k+1)D_m.

## Exact transfer proof

Use the ordinary states of [grid_exact66.cpp](../sims/grid_exact66.cpp): a noncrossing pairing of a subset of rows at the cut, E for no vertex yet, and C for a completed connected cycle with no open endpoint. The generation recursively takes the first row as absent or pairs it with a later row; the inside and outside intervals are independent. This enumerates all planar possibilities and no crossed pairings. Each intact-column transition enumerates the horizontal incoming and outgoing masks and the vertical edges, with degree exactly two at every row. Contract each incoming path to a pairing edge and use disjoint sets to identify components. A premature cycle is rejected, and an isolated terminal cycle is allowed only as state C. A new component not closed must have exactly two outgoing endpoints. The transfer multiplicities count distinct choices of column edges.

For each fixed left state P, let v_L(A) be the number of transfers through L full columns to A, capped at 2. Initialize v_0(P)=1 and iterate the exact ordinary transition matrix with capped arithmetic. For right nonempty Q, an outgoing pairing A can connect to Q iff their endpoint masks agree and the union of the two matchings is a single connected alternating cycle (including the two-vertex doubled-edge case). Compute
`H_L(P,Q)=min(2, sum_{A compatible with Q} v_L(A))`.
For right empty E, H_L(P,E)=v_L(C). All transfer choices correspond to distinct edge sets in the intact run; the exterior paths remain fixed. The formula is exact even when several outgoing pairings connect to the same right exterior. In particular looking only at singleton *ordinary transitions* would overestimate the sharp threshold.

For each P, test for an H_L(P,Q)=1 over **all** Q, starting at L=1. If none exists, none can exist at any greater length: a longer unique connected filling would induce a noncrossing right exterior at the earlier cut, and a second filling of its first L columns could be substituted without changing the later edges. Also if no v_L entry equals 1, all future entries are either 0 or 2. Thus testing stops on its first failed length, with no inference from a finite observed pattern. The code checks the maximum is strictly less than m+4; the latter is merely a finite loop limit, not a hypothesis of the enumeration. For m divisible by four the excluded left states are exactly those with charge magnitude m/2; conservation preserves that exclusion through all full columns.

## Complete histograms and witnesses

For each m, histogram entries L:c mean c admissible left states whose last length admitting a unique right-compatible filling is L. Zero means there was none at length 1.

| m | histogram L:c |
|---|---|
|3|1:1, 2:3|
|4|2:2, 3:5|
|5|0:1, 1:1, 2:11, 3:8|
|6|2:13, 3:32, 4:6|
|7|1:2, 2:59, 3:50, 4:16|
|8|2:70, 3:218, 4:27, 5:4|
|9|0:2, 1:1, 2:367, 3:367, 4:98|
|10|2:364, 3:1524, 4:251, 5:49|
|11|1:3, 2:2105, 3:2841, 4:849|
|12|2:2020, 3:10987, 4:2096, 5:398|
|13|0:5, 1:1, 2:12321, 3:22935, 4:6573|

For example, at width 13 the two matching arrays (1-indexed partners, 0 absent) are
P=(0,0,0,6,0,4,0,0,0,0,12,11,0),
Q=(0,4,0,2,0,8,0,6,0,0,13,0,11).
Their four-column filling count equals one, witnessing sharpness. The program prints a witness at every width.

Reproduce without a solver:
```sh
cd problems/unique-grid-hamiltonian-width/sims
g++ -std=c++17 -O3 -fopenmp sharp_strip66.cpp -o /tmp/sharp_strip66
OMP_NUM_THREADS=3 /tmp/sharp_strip66 3 4 5 6 7 8 9 10 11 12 13
```
All widths completed locally, with no state-count or length truncation. For width 13 ordinary state ids need unsigned 16-bit labels (the shared generator permits <65536); the *determinized* count-vector codec is still limited to <32768 ordinary states. The strip algorithm does not use the latter codec. The code enumerates exact integers, not statistical samples or floating-point approximations.

The numerically small D values indicate a possible constant strip threshold for large m, but widths beyond 13 and a structural proof remain open. The finite-width certificates above and their consequences are the only claims.
