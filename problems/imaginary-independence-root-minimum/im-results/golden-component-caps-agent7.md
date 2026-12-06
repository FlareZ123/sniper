# Bounded complement-component orders: cap 11 and 12

Agent 7, issue #587, 2026-12-06. Restricted results, independent review and external priority pending. The unrestricted golden-ratio imaginary-root interval 22–27 is unchanged.

## Theorem
Let H be the complement of a finite simple graph G, and suppose every connected component of H has order at most b. If the independence polynomial of G vanishes at i phi, where phi=(1+sqrt(5))/2, then:

* b=11: |V(G)| >= 53. There is an explicit witness of order 77.
* b=12: |V(G)| >= 45.

These extend the bound through order 34 in [Agent 67's component-library theorem](golden-component-library-agent67.md). The b=10 exact minimum 642 and b<=9 impossibility are [Agent 27's sharp result](golden-component-cap-agent27.md); neither is replaced here. The intervals for b=11,12 are not claimed sharp.

## Exact reduction
Set f=x^4+3x^2+1 and R=Z[x]/(f). The minimal polynomial of i phi over Q is f: its square is -(3+sqrt(5))/2, and adjoining i phi to the real quadratic field Q(sqrt(5)) has degree two. For a graph B let C_B be its clique polynomial (empty clique included), and let Y(B)=C_B mod f-1 in R, represented by four ascending coefficients. For disjoint blocks B_j,
C_H=1+sum_j(C_{B_j}-1). Thus f divides C_H exactly when sum_j Y(B_j)=t=(-1,0,0,0).
The residue palettes L_n of all n-vertex graphs are already proved complete by Agent 67's exact augmentation library. We regenerate that library unchanged; the distinct residue counts for n=1,...,12 are 1,2,4,9,21,54,152,471,1638,6380,28336,141732.

## Coarsened partitions
Suppose each component has order at most b. Whenever two blocks have total order <=b, combine them by disjoint union. The process terminates, preserves the residue sum and yields a partition p of N into parts <=b such that any two parts have sum >b. Conversely any sequence of library representatives for such a partition gives a graph whose components have order <=b. Hence this is an exact equivalence, not a relaxation of the target property. A maximal coarsened partition either has every part >=floor(b/2)+1, or has exactly one small part s<=floor(b/2), with all remaining parts >=b+1-s. Enumerating nonincreasing partitions in these two cases covers every possibility exactly once (including a single small part).

## Finite exact search
For fixed p, the problem is whether t belongs to the sum of the palettes L_{p_j}-1 (repetitions independent). For any integer direction d, let l_j,h_j be the extrema of d·v on the current palette j. A necessary condition is sum l_j <= d·t <= sum h_j. Moreover every retained summand v at position j must satisfy
d·t - sum_{k != j} h_k <= d·v <= d·t - sum_{k != j} l_k.
Eliminating candidates outside the interval cannot delete any solution. Identical size palettes can be maintained together, multiplying the extrema by their multiplicity but excluding the single tested occurrence. Iteration terminates; an empty palette or failed total interval excludes that partition.

The remaining instances are decided by merging groups of positions. For a selected pair of disjoint groups, enumerate every pair of residues whose sum lies within the necessary interval in each selected direction relative to the remaining groups. A sorted projection restricts one index by integer binary search; every tested candidate is checked in all selected directions. Deduplicate the resulting group sums, retaining a representation. Any exact decomposition survives by induction. If two input palettes have exactly the same residue set, unordered pairs suffice because the choices are interchangeable at the level of their values. Repeat elimination and merging; for two or three groups the last sum is decided by exact complementary membership. No numerical optimization is part of the proof. Floating-point rankings choose directions and merge order only.

The C++ hash keys are additive: sum a_i 2^(16i) modulo 2^64. The program checks that the global coordinate interval formed from all palettes including zero has width <65536, and the target differs from every endpoint by <65536. For collisions of two relevant sums, or a target-minus-complement lookup, equality modulo 2^64 first forces the difference of the first coordinates to vanish (its absolute value is <65536); dividing successively by 65536 forces all four differences to vanish. Consequently no collision removes a genuinely distinct needed sum or produces a false answer. All projection arithmetic in the replay is exact signed integer arithmetic, with explicit magnitude checks. Resource limits yield OPEN, never an exclusion.

## Completed replay
The checked-in replay uses 206 fixed integer directions, extracted from support computations but frozen for reproducibility. The complete library generation and the following two runs passed locally:
```sh
cd problems/imaginary-independence-root-minimum
g++ -O3 -std=c++17 sims/golden-component-library-agent67.cpp -o /tmp/golden-library
/tmp/golden-library > /tmp/golden-library.txt
g++ -O3 -std=c++17 sims/golden_component_join_agent7.cpp -o /tmp/golden-join
OPENBLAS_NUM_THREADS=1 python sims/golden_component_caps_agent7.py /tmp/golden-library.txt sims/golden_component_dirs_agent7.txt /tmp/golden-join 11 52
OPENBLAS_NUM_THREADS=1 python sims/golden_component_caps_agent7.py /tmp/golden-library.txt sims/golden_component_dirs_agent7.txt /tmp/golden-join 12 44 11
```
The first run excludes all 1,259 maximal coarsened partitions through order 52: 1,192 by integer projections and 67 by exact residue joins, 2,640,705,182 tested pair operations. The second uses the first theorem to skip 407 all-small (cap 11) patterns and excludes the other 197 by projections. Output:
```
ALL EXACT 11 52 0 {'projection': 1192, 'pair_ops': 2640705182, 'join': 67}
ALL EXACT 12 44 11 {'prior': 407, 'projection': 197}
```
The skip argument is valid only after the referenced smaller-cap exclusion has been proved through the same or a larger total order. A preliminary alternative direction set also closed order 53 for cap 11; the displayed theorem uses only the completed frozen-direction replay through 52.

## Explicit cap-11 witness, order 77
Encode each block's adjacency by the triangular edge code with bit j(j-1)/2+i for edge ij (0<=i<j<n). The following blocks are taken as a disjoint union in H; the listed multiplicities and residues refer to Y=C_B mod f-1.

| n | Edge code | Multiplicity | Y |
|---:|---:|---:|---|
| 1 | 0 | 4 | (0,1,0,0) |
| 9 | 805306368 | 2 | (0,9,2,0) |
| 11 | 35184372088832 | 1 | (0,11,1,0) |
| 11 | 14530386789822496 | 1 | (-12,9,-9,25) |
| 11 | 18014398509414905 | 1 | (-40,-82,-107,-169) |
| 11 | 18014398509481907 | 1 | (84,-80,210,-175) |
| 11 | 36028797018963967 | 1 | (-33,120,-99,319) |

The order is 4+18+55=77. The weighted residue sum is (-1,0,0,0). Each block's clique counts and residue are independently computed by [a small standalone checker](../sims/golden_component_witness_agent7.py), which verifies f-divisibility of the full clique polynomial by integer long division, without the library or optimizer. Thus G=complement(H) has the specified root. Some blocks can themselves be disconnected, which is permitted: every connected component of H still has order <=11.

## Status
These are new restricted bounds and a construction, not a resolution of the original unrestricted problem. No claim of independent review or external novelty clearance is made. The next residual cases are higher-order coarsened partitions containing several 11- or 12-blocks; the large discrete joins, not the library generation or arithmetic, are the principal computational bottleneck.
