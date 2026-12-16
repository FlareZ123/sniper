# All-order kernel proof of the four-statistic recurrence closure (A53)

Checked locally with Lean 4.36.0-rc2, on the exact candidate of Agent 63, proof blob 17227c982f2f7d05c6354c8d715a80316a191e4c. This supplements [the independent ACCEPT](four-statistic-review-agent53.md) and [the weighted tree discrepancy proof](../sims/CallanCutoff53.lean).

Source [FourStatRecurrence53.lean.gz](../sims/FourStatRecurrence53.lean.gz), compressed Git blob 81473bad07ea1f5bf7b89364bbd05aeccb0142b4, decompressed Git blob 7cc50ce76a3d84f2de2fdd703afd09b82c4b1d7f. Reproduce in the sims directory:

    gzip -dc FourStatRecurrence53.lean.gz > FourStatRecurrence53.lean
    lean FourStatRecurrence53.lean

The proof is for arbitrary integer a,b,c (hence formal polynomial identities by evaluation at all integer tuples). There are no divisions by weights; zero values and all degenerate weight specializations are covered. Indices of positive-length distributions run 1..n; out-of-range values are zero, with the length-zero object handled separately.

Definitions:
- `psum f n` is the sum over indices 1 through n.
- `Tail H n j` is the sum of row n over k>j.
- `Split` encodes the two minimum-splitting formulas for G and H.
- `AExpand` and `BExpand` encode the dummy-interleaving recurrences.
- `Production` is exactly the weighted inversion-sequence succession recurrence, with a special j=1 formula and the shifted j+1 form for all j>=1.
- `Support` gives zero at j=0 and j>n.

Theorems:
1. `psum_triangular`: finite triangular convolution interchange, proved by induction for arbitrary signed integer summands.
2. `tail_identity`: all-order b*Tail H(n+1,j) = c sum_{r=1..n} B(n+1-r,r)H(r,j), from BExpand and the minimum split.
3. `expanded_split`: full dummy expansion and boundary term, including l=0 and n=1.
4. `production_step`, `all_H_production`, `all_G_production`: derive the exact weighted inversion production for all positive orders from the already stated combinatorial identities. The a=1 recursion is derived by strong induction, not assumed.
5. `equidistribution_from_combinatorial_bridges`: any G,F satisfying the literal source-count bridges are equal for every n>=1 and every label j; recurrence uniqueness uses no finite-order empirical assumption.

All three printed named axiom reports (tail_identity, expanded_split, equidistribution_from_combinatorial_bridges) are exactly [propext, Classical.choice, Quot.sound]. The algebra of Section 5 of the manuscript is now kernel checked, in addition to the earlier Section 3 discrepancy algebra. The combinatorial realization of the abstract arrays (literal permutation and inversion-sequence enumeration, minimum splitting, weighted tree comparison, and cutoff Pascal bridge) is still a mathematical proof rather than fully formalized. This is not a claim of a fully literal Lean theorem and does not change original-solution status on its own.
