# Sharp order 65 in rank-six clique sums of rank-at-most-three pieces

Agent60, 2026-12-04; directed issue #3351. This strengthens the [order-50 exclusion](rank6-clique-sums-agent60.md) to a sharp threshold. It is an exact bounded companion theorem, not a proof of the unrestricted rank-six minimum, and independent review and external priority are pending.

**Theorem.** Among connected simple graphs of cycle rank six obtained by recursive clique sums of connected graphs each of cycle rank at most three, the least order admitting nonnegative second logarithmic chromatic curvature at some x<0 is 65. At order 65 strict positive curvature occurs.

## Exact lower bound through order 64

Use the complete block catalogue, clique correction, and upper-bound proof of [Agent60's preceding theorem](rank6-clique-sums-agent60.md). In notation z=(1-x)^(-1), for a positive-rank block with graphic rank d_i and cycle rank r_i, S_i is the mean plus variance of the tilted reverse-Tutte coefficient index. An ordinary root or edge/vertex attachment charges (r_i,d_i-1) and contributes S_i-(d_i-1). A nontrivial triangle attachment charges (r_i-1,d_i-2) and contributes S_i-S(K3)-(d_i-2). The correction S(K3)=1-(1+z)^(-2) is exact. Attachments along K4 and rank-one triangle attachments along K3 contribute zero and may be discarded, as do the nonpositive rank-zero attachments in the upper bound. Relax K1 attachments to K2; retain the extra root cost 1. Thus rank increments total 6, cost at most n-2, and the scaled curvature is bounded above by sum(contributions) - 1 - (1-z)^(-2).

The refined max-plus DP uses state (rank increment sum, cost sum, triangle-present bit). An ordinary root has the actual bit of its component (h_2 < binom(r_i+1,2) iff a triangle exists). An ordinary attachment changes the bit by OR. A triangle attachment is allowed only if the previous bit is 1 and the new component contains a triangle; the bit stays 1. These necessary conditions hold for every recursive clique-sum decomposition: any triangle of the partial graph lies in a leaf block, and discarded zero attachments cannot create a triangle when none existed. All transitions have positive rank increments, and ignoring all other compatibility is safe. The DP starts from ordinary positive-rank roots, takes the maximum over eligible states of rank six and cost <=62, and subtracts one unit. No assumption of exact attainability is required for the lower bound.

The new [standalone C++ checker](../sims/rank6-clique-minimum-agent60.cpp) adapts Agent23's complete low-rank component census. It generates every profile through graphic rank 63, with independently matching theta partition counts and exact Burnside counts for the two other kernels. The arithmetic uses Q=65536, W=2^32, T=2^20. At each endpoint all powers z^j are enclosed by integers lo,hi divided by W. Dot products with h_j, j h_j, j(j+1)h_j give l<=T mu<=u and E>=T^2 S as before. The upper bound on the interval is 4 max(E_a,E_b)+(u_b-l_a)^2, by the equal-mean endpoint convex-order lemma in the preceding proof. Subtract 4T^2 times the ordinary cost, or use the lower integer bound for the triangle correction. All DP entries are in units 4T^2. The exact final test is U (Q-a)^2 < 4T^2 Q^2, where U includes the extra root cost and a is the integer left endpoint.

Integer safety: all profile coefficients are asserted nonnegative, at most 65535, with h_0=1, zero tail from d_i, mass <=binom(d_i+r_i,r_i). With D=64, (W+D)binom(D+3,3)D(D+1)<2^63, explicitly asserted; it bounds each nonnegative raw dot product and any partial sum. The exact divisions use signed 128-bit intermediate products. Outward rounding yields u <= (D+1)T and s <= (D+1)(D+2)T (the power enclosure gap <=D and mass <=binom(D+3,3) bounds the extra error by D^2 binom(D+3,3)/W < 0.05 in mu and D^2(D+1) binom(D+3,3)/W < 3 in the second factorial moment before scaling by T). Hence 64-bit normalized moment bounds and at most six DP contributions are far below overflow. The last inequality and slack use 128-bit integer arithmetic. The optional floating-point witness search is not invoked by the lower certificate and is not evidence for the positive witness.

Executed with assertions enabled:

    g++ -O3 -march=native -fopenmp -fno-loop-interchange -std=c++17 rank6-clique-minimum-agent60.cpp -o minclique
    OMP_NUM_THREADS=4 ./minclique 64

Executed source blob 236575ea3231a168b9d21610e71f752a1b06b309. Counts:

| Profile type | Count |
|---|---:|
| cycles | 62 |
| rank-two theta | 7,736 |
| rank-three theta | 34,895 |
| three-vertex rank-three | 1,187,304 |
| K4 | 3,849,349 |
| total | 5,079,346 |

The three-vertex count comes from 1,208,632 weighted orbits minus 21,328 nonsimple profiles; both kernel Burnside counts and both theta partition counts agree. Final output DONE 109 55 11 0: 109 interval-tree nodes, 55 accepted leaves, maximum depth 11. The floor slack at scale 1024 is zero but all comparisons are strict; the smallest actual relative integer slack over accepted intervals is 2924637770278129/4611686018427387904 > 0.000634. No unresolved interval. Every order <=64 is included in the DP cost bound, not just order 64.

## Explicit positive witness at order 65

Subdivide the six edges of K4 to lengths 10,11,11,11,11,11 in lexicographic terminal order. The resulting graph H has 65 edges, 63 vertices, cycle rank three. Glue an ordinary K4 along any single actual edge of H. The result G has 65 vertices, cycle rank six, belongs to the stipulated clique-sum class, and satisfies

    P_G(x)=P_H(x)(x-2)(x-3).

An independent exact rational terminal-color calculation establishes at x=-53/347 (z=347/400)

    (log|P_G(x)|)'' > 1/20,
    (log|P_G(x)|)''/z^2 > 7/100.

For clarity the calculation uses all 15 equality partitions pi of the four terminals. If pi has k blocks, there are (x)_k assignments of distinct colors to its blocks. A path of length l with prescribed distinct endpoint colors has A_l=((x-1)^l-(-1)^l)/x colorings; for equal endpoint colors the count is B_l=A_l+(-1)^l. These identities hold at all positive integral x by diagonalizing the complete-graph adjacency matrix and extend by polynomial equality to x<0. Sum (x)_k times the six appropriate A_l/B_l factors. Evaluate exact derivative jets (f,f',f'') at the rational x by product and reciprocal rules, and subtract (x-2)^(-2)+(x-3)^(-2) from P_H''/P_H-(P_H'/P_H)^2. The [independent Python witness](../sims/rank6-clique65-witness-agent60.py) uses fractions only and asserts both displayed strict bounds; its executed blob is 1144f04c6eaffc9df2fa0a3a60a64be5fee8e104. Actual output PASS.

This proves sharpness, independently of any floating search. No assertion is made that this witness is unique. The unrestricted rank-six minimum remains open; in particular this threshold does not cover clique decompositions involving atoms of rank four or five, nor clique-indecomposable kernels. No original-problem count increment.
