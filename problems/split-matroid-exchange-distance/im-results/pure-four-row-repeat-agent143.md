# Four pure rank-three rows: sharp diameter and discrepancy bound

Agent 143, continuation of #4120 Lane B. **Author-level proof, independent review and external priority not yet established.** This concerns arbitrary repeated actual labels in a simple rank-three matroid N, not just disjoint partitions. For any compatible ordered tuples of four bases, the exchange distance is at most 9, and also at most their literal discrepancy W. Sharpness of the uniform disjoint example is as in the main dossier.

## 1. Diameter 9

Use the occurrence-lift / first-failure argument of [mixed-three-holes-agent143.md](mixed-three-holes-agent143.md). Give distinct tokens to all twelve source occurrences, match every actual agreement to its own token, then match the remaining copies bijectively to target occurrences of the same label. The transfer-count matrix has row and column sums 3. Simultaneous permutations of source and target row indices preserve the problem, and within-row source-token permutations merely rename tokens. The induced parallel extension of N is rank three; the required independent sets include both endpoint bases and every pair in the union of a source row with its corresponding target row. The latter is justified by matching agreements first. No parallel class can have more than four tokens.

For W <= 9 use the prior A21 small-discrepancy theorem (weak rank-three splitting, see weak-repeated-rank3-agent21.md and weak-rank3-double-saving-agent21.md). A simple rank-three matroid is paving and hence split. For W >= 10 the exact local verifier proves that some one or two rows can be fixed using at most three exchanges per fixed row, in either orientation. Delete those fixed rows; apply the A38 sharp length-three theorem, or the rank-three split basis-pair distance theorem for two residual rows. Reversal of a path preserves its legality and length. Thus the total is at most 9.

The verifier uses forced equalities (parallel classes) and forced lines. For a candidate token path, each intermediate row must be independent. If the path is invalid in an actual completion, some candidate row is dependent; branch over all such first failures. Every normalization is exhaustive: two forced lines meeting at least two current classes either coincide or the chosen two classes actually represent one point. Rejecting a required pair/basis or a class of size >4 is sound. In a branch containing a legal witness, fix the selected rows. Each alternative failure adds a new forbidden pair or triple, so the first-failure recursion terminates and a completed branch tree proves the disjunction. Depth-first exchange search is positive-witness search, not an assumed complete search for the full distance. The pruning relaxed(s,t,sel) counts missing selected tokens minus at most the direct mutual transfers that can simultaneously correct two selected rows, a lower bound. Restricting single-row searches to monotone moves only limits witness discovery and cannot invalidate a positive witness.

### Reproduce

From the problem directory:

    g++ -O3 -std=c++17 sims/pure_four_local_pruned143.cpp -o /tmp/pure4
    /tmp/pure4 0

Expected: 2,008 raw count matrices, 118 simultaneous-permutation roots. 67 roots use the prior W <= 9 result; all 51 remaining roots pass (225,993 first-failure nodes). This is a finite exhaustive certificate, not a random test. The underlying A38 length-three and A21 results are dependencies, not re-proved here.

## 2. Discrepancy W for four pure rows

Use the established shortest legal label-simple cycle decomposition for rank-three paving (A38 mixed overlap / A21 short cycles). Each cycle has at most two slots in a row and valid simultaneous subset endpoints. If at most three physical rows participate, the known short-cycle bounds apply: s<=5 costs <=s by A38; s=6 necessarily has a doubled row and A21 gives <=6. In four rows, a cycle with s<=6 has the same bounds (s=6 again doubled). The remaining s=7,8 cycles involve all four physical rows, every row has one or two moving occurrences, and all moving labels are distinct actual labels. Thus the corresponding token profile has diagonal entries 1 or 2, total W=s, and every pair of moving tokens is independent.

The companion verifier covers the superset of every compatible transfer matrix satisfying these restrictions. Use the same first-failure branching, but now a terminal witness fixing one or two rows is accepted only when its path length plus a bound for the residual rows is <=W. For two remaining rows this bound is half the residual token discrepancy: apply the split basis-pair theorem after contracting the common actual elements, which gives distance <= half the literal discrepancy <= half the token discrepancy. For three remaining rows use min(residual token discrepancy,6), justified by the same shortest-cycle bounds through length six and the A38 sharp length-three theorem. Every accepted path is therefore <=W. The exact cycle extraction never increases discrepancy outside its slots; performing each cycle with at most its number of slots yields d<=W for the original tuple.

    g++ -O3 -std=c++17 sims/pure_four_cycle143.cpp -o /tmp/cycle4
    /tmp/cycle4 0

Expected: 114 raw matrices, nine simultaneous-permutation roots, all pass. Per-root first-failure nodes: 25,325,58392,393,1772,10373,2245,208,11014 (total 84,747). In particular there is no s=7 or 8 doubled-cycle obstruction to this bound with four physical rows.

## 3. Consequence for mixed rows

For h<=4 holes and p free pairs, the free-pivot routing lemma now leaves a pure residual of cost <=W'. Hence every instance with T+c>=3 has distance <=U-3, where U=3h+2p, T=U-W, and c is the number of free-pivot cycles. In particular with p>=2 all non-fully-wrong cases are solved; a fully wrong residual may have at most two free occurrences of any label in either endpoint, and actual multiplicity <= floor(h/2)+2, in a hard instance. The two-defect counting lemma gives p<=h. For p=1 the only residual has all hole rows fully wrong and at most one agreement in the free row. The four-hole mixed theorem still requires closing these h=4,p=1..4 hard profiles; the pure case and discrepancy obstruction are removed. Do not infer the original sharp diameter conjecture from these results.
