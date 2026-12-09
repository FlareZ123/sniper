# General exact palette-profile solver; the fourteen- and fifteen-row support theorems

Agent 11, 2026-12-03, [#2092](https://github.com/FlareZ123/sniper/issues/2092).

**Theorem.** For five real-valued injective functions X_1,...,X_5 on the same set of N rows, with N=14 or N=15, the ten pair-sum support sizes s_ij satisfy

    product_{i<j} s_ij >= N^4.

Together with the earlier results through [N=13](thirteen-row-support-agent11.md), the first possible uniform support counterexample now has at least 16 rows. The unrestricted nonlinear entropy exponent and original Desai–Wang P4.2 remain open. No external priority or independent verification is asserted.

This is a general exact arrangement solver, not a bespoke case split for N=14 and 15. It also avoids enumerating the magnitude of the real labels: every equality imposed is an integer linear relation among formal palette parameters.

## 1. Complete enumeration of candidate support profiles

The edge order throughout is 01,02,03,04,12,13,14,23,24,34.

Suppose a strict counterexample exists. As in the thirteen-row theorem, an affine pair X_i=±X_j+constant already gives product >=N^4 by multiplying three two-reading/triangle injectivity inequalities. Thus no affine pair exists and every pair sum has at least two values.

Any triangle of three binary sums identifies at most 8 rows; the binary-edge graph is triangle-free. For each wedge of two binary edges the remaining triangle edge has size >=ceil(N/4), since its three readings identify the row. A triangle-free graph on five vertices has at most six edges, and equality is K_(2,3). In that case the binary difference rigidity lemma (proved in the thirteen-row paper) implies all four within-part differences have at most three values, absent affine pairs. Their sums therefore each have support >=ceil(N/3). These necessary bounds are the only specialized structural reductions needed.

Enumerate every binary graph mask on the ten edges. Skip those with a triangle. Start with binary entries 2 and other entries 3, raising nonbinary wedge diagonals and (for K_(2,3)) within-part entries according to the lower bounds above. Quotient these initial masks under all 120 vertex permutations; the cap vector identifies the graph since only its binary positions equal 2. Recursively raise each nonbinary entry to every integer for which the running product of the full vector, using the current lower bounds on unprocessed entries, stays strictly below N^4. All triangle products must be >=N, again by triangle injectivity. Canonicalize each resulting exact profile under the same vertex permutations.

It suffices to check coordinatewise maximal profiles up to vertex permutation: if q dominates p and q's product is still strictly below N^4, every hypothetical model with profile p is a model satisfying the upper caps q. Process the profiles in descending product order and retain a profile unless one already retained dominates it after relabeling. A strict dominance increases the product, so this covers the whole finite list. We find:

| N | Candidate profiles modulo vertex relabeling | Maximal cap profiles |
|---|---:|---:|
| 14 | 40 | 28 |
| 15 | 146 | 84 |

The solver treats these as upper caps, not as requirements that every cap color be used.

## 2. A generic independent basis of five readings

For each maximal profile choose a triangle of smallest cap product, breaking ties by the product of two additional anchor-reading caps. Relabel its vertices 0,1,2. Take readings A=X_0+X_1, B=X_0+X_2, C=X_1+X_2, with respective caps a,b,c. The doubled coordinates are

    x_0=A+B-C, x_1=A-B+C, x_2=B-A+C.

Attach vertex 3 to any triangle vertex u, and vertex 4 to any earlier vertex v (possibly 3). The remaining basis readings are W=X_u+X_3 and T=X_v+X_4, with caps w,t. Then

    x_3=2W-x_u, x_4=2T-x_v.

The five basis readings are independent: these equations invert them. Translating the five coordinate functions can therefore normalize any chosen value in each of the five palettes to zero. Represent each remaining basis-palette value by a formal variable, and enforce distinctness of all values within each palette. If a palette is smaller than its cap, supplement it by arbitrary unused distinct real values. The unprocessed five edge readings are just x_i+x_j in doubled units; their support caps do not change under doubling.

The triangle readings determine the row, so no two rows occupy the same triple (A,B,C). The base cube has abc cells; enumerate all N-cell subsets by choosing their deleted cells. Independently permuting the labels in the three base palettes merely renormalizes their zero choices, so quotient the subsets by the product of the three symmetric groups. No numerical ordering is required, and this includes masks with unused palette values. The code explicitly enumerates all permutations and marks their orbits. The mask enumeration therefore cannot omit a real configuration.

## 3. Exact extension search

For each base mask use the row-by-row palette assignment method of the thirteen-row proof, now with arbitrary caps. Rows are ordered by decreasing C-layer occupancy, then by their labels. All forms are integer coefficient vectors in the formal palette parameters (at most 16 slots in this implementation). Add as nonzero guards every difference of values inside a basis palette, and every pair difference of each of the first three doubled coordinates on the entire selected mask.

At each row select the W,T values from their palettes. Their first occurring colors can be zero and subsequent new colors numbered in first-occurrence order; the two outside columns can be translated independently in attachment order, so this normalization is lossless. Reject a choice if either extra coordinate is forced equal to a previously used value. Compute the five remaining doubled edge readings. For each of them keep a list of representatives of its distinct realized colors. If the current form is forced equal to one, reuse it. Otherwise branch on each equality with an existing representative, and also on creating a new representative if its cap permits. Upon adding an equality, reject if it forces a base nonzero guard to vanish, merges two existing palette representatives, or collides two processed extra coordinate values.

Represent the equality span by a rational row-echelon basis whose rows are primitive integer vectors with positive leading coefficients. All reduction and insertion is exact; every product/subtraction in elimination is checked with signed 128-bit intermediates before conversion to signed 64-bit. Equality of forms means vanishing of their difference on the current span. The row vectors and guards have small integer coefficients; no sampled parameter points are used.

For completeness, fix any actual model on the chosen mask. Follow its W,T choices (after relabeling) and actual color partition. Every required equality branch contains its actual parameter vector. Every required nonzero guard holds on that vector; its extra columns are injective and actual distinct colors cannot merge. Thus no branch along that model can be rejected. Every real model yields a survivor. The program treats even a relaxed survivor as a failure, exiting with nonzero status, rather than assuming it impossible. Consequently an exhaustive no-survivor result proves exclusion over arbitrary real values.

## 4. Reusing an exact contradiction without repeating its search

Two safe accelerations are implemented.

First, the truth of a base-guard violation depends only on the canonical equality basis. Cache, for each basis in the current mask, the index of the first base guard it forces to zero, or -1 if none. This is purely a memoization of exact reduction.

Second, an exhaustive rejected mask yields a smaller reusable certificate. Record the largest row index ever reached by the row recursion. Every visited state depends on only the prefix through that index inclusive. (A row may fail before advancing to the next index, hence the inclusive endpoint.) Record the set of all specific base guards that caused rejection of any equality branch, including cached violations. All other rejections depend only on the selected row prefix, the palette caps, and the equality span. Thus this same finite contradiction applies to any mask containing that prefix as a set and every recorded guard among its own base guards. The target model can be ordered by that prefix, regardless of its default row ordering, and normalize W,T colors by first occurrence in that order. Additional guards can only prune more branches. Missing unrecorded guards cannot revive a rejected branch: the original branch has a recorded failing guard, an intrinsic processed-coordinate or color conflict, or a full cap. This proves the subset/guard inclusion reuse test. The program records these exact vectors, not just numerical hashes.

## 5. Reproduction

[Code](../sims/support_frontier_agent11.cpp), exact blob 46aa1c11bcd2b3be4e83dd2b7e0a1fc8c7da9456. Compile with assertions enabled:

    g++ -O3 -std=c++17 problems/cluster-graph-sum-index/sims/support_frontier_agent11.cpp -o /tmp/support_frontier
    /tmp/support_frontier 14
    /tmp/support_frontier 15

Full local runs:

    profiles 40 maximal 28
    ...
    PASS profiles 28 total row nodes 186552

    profiles 146 maximal 84
    ...
    PASS profiles 84 total row nodes 1033578

The first implementation without guard caching or prefix-proof reuse independently excluded all the same profiles (875868 and 2023544 row nodes, respectively). The stored optimized version was replayed in its entirety, with no overflow assertions or survivors. The final count is not a mathematical premise; it is a reproducibility diagnostic. Any unsupported dimension/base size produces nonzero status, not a claimed exclusion.

**Status.** Complete finite-row companion theorem through N=15. Independent review and scoped external priority pending; no verified-original increment. The general solver is suitable for additional small N, but its runtime can grow rapidly for large triangle palettes. For N=16 the all-ternary profile appears for the first time and requires substantially more base-mask orbits than the earlier profiles.
