# Five-row discrepancy theorem by shortest-cycle patterns

**Status:** exact finite proof of a new subclass theorem, dependent on the earlier four-row theorem; independent review pending. This is not yet a proof of the sharp five-row bound 12 in the cases with discrepancy above 12.

## Statement

For any simple rank-three matroid and any compatible ordered tuples of at most five bases (allowing actual labels repeated between bases), the exchange distance is at most the discrepancy W = sum_i |A_i minus B_i|.

In particular, at five rows only W=13,14,15 remain for the conjectural sharp bound 12. The result also supplies the residual hypothesis for the two-cycle rigidity reduction of mixed systems with five holes (rank-three bases) and arbitrarily many free pairs.

## Reduction

Use the shortest directed replacement cycle decomposition, with distinct actual moving labels and at most two moving slots per row. See [A21's doubled-row saving](weak-rank3-double-saving-agent21.md) and [the four-hole proof](mixed-four-holes-agent143.md). The cycle is feasible, including each subset of its replacements in every row. It is enough to implement its s replacements in at most s swaps. If it involves at most four rows the [four-row theorem](pure-four-row-repeat-agent143.md) applies, and lengths <=5 or doubled length six are covered by the earlier short-cycle results.

For five participating rows, s is at most 10. For s>=7 it has doubled rows. If either crossed replacement at a doubled row is legal, use the cross-cut of A21 to split into shorter feasible cycles, each with at most two slots per row. The total lengths sum to s. Thus in a shortest obstruction both crossed replacements at each doubled row are forbidden. Equivalently, for the shortest replacement cycles selected directly by the decomposition, both crosses must be absent: either one would close a shorter directed cycle.

Enumerate the cyclic word of rows along a label-simple cycle. There are exactly 76 patterns of lengths 7 through 10 using all five rows, with every row occurring once or twice, no adjacent equal rows (including the wraparound), up to row renaming, cyclic shift and reversal. The code enumerates restricted-growth words and retains the lexicographic minimum among their dihedral transforms. Each position i represents an actual moving label, initially in row r[i] and desired in row r[i-1]. Other row positions are fixed anchors. The abstract tokens are distinct; actual anchors may agree with other anchors or moving labels, except where prohibited by independence.

For each pattern form the source and target triples, require all pairs in their rowwise unions to be independent (a moving label is different from any fixed anchor of its own row), and require all moving labels to be mutually distinct. Require every single prescribed replacement triple to be a basis. Seed both forbidden cross triples at each doubled row. These constraints cover every minimal obstruction without assuming distinct actual anchors. Normalize the resulting classes and lines exactly as in the four-hole verifier, allowing arbitrary further equality of anchors and arbitrary further rank-two dependencies.

## Certificate

The first-failure engine `sims/shortest_cycle143.cpp` uses the same positive-witness and branching proof as the four-hole verifier. It searches both endpoint orientations for fixing one or two selected rows in at most the sum of their sizes. After fixing them, the remaining rows are compatible. With four or three residual rows, use min(W_res,3(R-1)) from the earlier discrepancy and sharp results; for two rows use 0,1,3,3 at W_res=0,2,4,6 respectively (direct swap at W_res=2 and the established sharp rank-three split basis-pair diameter 3 otherwise). Accept only when the witness length plus this residual bound is <=s. A token witness is valid as a literal exchange sequence in every completion where its intermediate pairs/triples are independent. If not, branch on every possible first failing pair/triple, normalizing each child; forced equality and forbidden lines are both covered. No node is accepted merely because a local search fails.

The resulting tree search passes all 76 patterns, none excluded at seed initialization, with 2214 constraint nodes. Reproduce from a fresh build:

    g++ -O3 -std=c++17 sims/shortest_cycle143.cpp -o /tmp/shortest5
    /tmp/shortest5 5 7 10

Final output:

    PASS selected=76 empty=0 total_nodes=2214

A decomposition into the implemented cycles therefore costs at most W in total. This is an exact finite verification plus the established unbounded decomposition lemma, not random testing or a claim that arbitrary six-row discrepancy is bounded by W (the row-simple six-cycle obstruction remains relevant).

## Next work

Close pure five-row W=13..15, using the earlier sharp all-distinct case and near-universal label theorem as available. With five holes and p>=2 free pairs the preceding rigidity and two-defect arguments now reduce the hard mixed case to p<=5, even before solving the sharp pure five-row endpoint problem. The latter is necessary for the p=0 base and for deleting a final free row.

**Residual-budget correction (13 December):** the two-row bound W_res/2 was not valid at W_res=4; the corrected verifier uses the valid values above. Four-row shortest-pattern replay: all 11 patterns / 224 nodes pass. Five-row replay: all 76 patterns / 2214 nodes pass unchanged. The five-row run fixes at most two rows and so never uses a two-row terminal bound.
