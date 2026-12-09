# Binary 23-space supersaturation and propagated lower bounds

**Status:** candidate partial result depending on the [22-space lower bound](mu5-lower-agent50.md) and its earlier finite proof dependencies. Independent review and scoped novelty assessment pending.

Let mu_s(2,4) denote the minimum intersecting-pair count of 17+s distinct four-spaces in F_2^8. We prove

    24 <= mu_6(2,4) <= 29.

Consequently 1506870<=c_23=lambda_23<=1506880 by the established cut reduction. The upper bound is the previous field construction 8+binom(7,2). The lower bound materially improves the complete double-spread-range profile by averaging.

## Degree-two reduction

If 23 spaces have m intersecting pairs, each vertex deletion leaves 22 spaces with at least 21 edges by the preceding theorem. Summing gives (23-2)m>=23*21, hence m>=23. If m=23 then every vertex has degree <=23-21=2, and the degree sum is 46. Thus all vertices have degree two: the graph is a union of cycles of order >=3.

Use the same exact graph/dimension refinement as in the 22-space proof. A graph of degree at most two has no quadruple intersections; triple intersections occur only in triangle components. A high edge has common-nonneighbor clique cover at most eight, and its exclusive-neighbor edges are low. For each triangle impose both primal and dual outside-point bounds and the inequality t+t'>=sum(d_i)-4. For a fixed high mask the maximum dimension-label contribution to joint excess is obtained by enumerating the triangle dimensions, and in every nontriangle component setting forced-low edges to dimension one and all remaining non-high edges to dimension two. No smaller dimension could increase that component's pair sum, since it has no triple intersections.

Each copy contains 345 nonzero incidences across 255 points; joint excess must be >=180. Among the 88 partitions of 23 into cycle lengths >=3, exactly three graphs survive the joint-excess test:

    6 C3 + C5,
    5 C3 + 2 C4,
    5 C3 + C8.

Apply the same joint primal/dual partition filter, using the seven-bin and eight-bin impossibilities proved previously. It eliminates the first graph entirely and leaves 21 high-label orbits of the second, two of the third. The high-label symmetry is exact via rotations and reversals of cycles and permutations of identical cycles. For each surviving mask retain the allowed pair-dimension sets and joint hole budget as in the 22-space proof, now with threshold 180. All 23 masks contain a two-high-edge triangle and another disjoint high pair.

## Exhaustive embedding

In sims/mu6-lower-agent50, the generalized degree-two graph generator mu5deg2.py accepts N,M through environment variables, computes threshold 2*(15*N-255), enumerates every possible path/cycle skeleton, and uses the exact high-mask maximum for nontriangle components explained above. mu5filter.py applies the established joint bin filter and writes the labeled cases with hole budgets and dimension masks. embed23.cpp is the exact prior embedding engine with 23 vertices and 23 edges. It uses the high-triangle normal form, all 200787 RREF spaces, coverage and transversal constraints, exact pair intersections and fixing-group orbit search. All 23 searches terminate UNSAT with no cutoff: 76098 search nodes, 78367 branches. Therefore equality m=23 is impossible and mu_6>=24.

Reproduce with Python 3 plus NetworkX and g++ C++20:

    python3 ../sims/mu6-lower-agent50/run.py

The replay requires the earlier bin obstructions and exact 21/22-space lower results. No claim is made that mu_6=24, only the stated interval.

## Consequences for all larger cuts

If L_n is a lower bound for n spaces, summing all vertex-deleted bounds gives L_(n+1)=ceil((n+1)L_n/(n-1)). Starting L_23=24 and iterating, together with the existing double-spread upper bound 5s and the s<=7 quadratic construction, gives:

| s | n=17+s | Lower | Upper |
|---:|---:|---:|---:|
| 6 | 23 | 24 | 29 |
| 7 | 24 | 27 | 35 |
| 8 | 25 | 30 | 40 |
| 9 | 26 | 33 | 45 |
| 10 | 27 | 36 | 50 |
| 11 | 28 | 39 | 55 |
| 12 | 29 | 42 | 60 |
| 13 | 30 | 45 | 65 |
| 14 | 31 | 49 | 70 |
| 15 | 32 | 53 | 75 |
| 16 | 33 | 57 | 80 |
| 17 | 34 | 61 | 85 |

For every row the prior cut reduction translates both bounds via n*(65536-n+1)+2 mu_s. These are candidate partial results, not separate verified original-problem resolutions.
