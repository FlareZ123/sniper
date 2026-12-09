# Lean certificate for the three original finite questions

The standalone file [ZL.lean](ZL.lean) imports only Std, and was successfully checked using Lean 4.36.0-rc2 (wall time 404.98 seconds, peak RSS 770344 KB) on 2026-11-30.

It proves the generic completeness theorems checkBases_sound, valid_sublist and search_complete. The base traversal covers all nondecreasing row-mask lists with pairwise intersections of size at most one; any base can be normalized by a row permutation. It does not rely on column orbit reduction. The candidate traversal contains every unordered pair of distinct base holes. Every valid augmentation corresponds to an ordered sublist of candidates after sorting its pairs. Its hereditary validity is proved in Lean by monotonicity of occupancy and pairwise disjointness under taking a sublist. This makes pruning sound. The bound_from_check theorem combines these results to yield universal upper bounds for normalized bases and sorted augmentation lists.

The exact forbidden masks in mkEdge correspond to the two forbidden occupied-cell configurations of Definition 2.1 of Qi–Cui–Xu v5, including degenerate pairs: opposite corners only for distinct rows and columns; the five-cell mask for each other row and other column, with duplicate cells collapsed in the bitwise OR. The source-to-normalized representation equivalence is mathematical (as just explained), not separately formalized. Lower witnesses are given in exact-small-agent22.md, not in this Lean file.

The three finite evaluations use native_decide, not pure kernel reduction. There are no sorry placeholders. The emitted axiom dependencies are:
```
'ZL.upper55' depends on axioms: [propext, Classical.choice, Quot.sound, cert55._native.native_decide.ax_1_1]
'ZL.upper65' depends on axioms: [propext, Classical.choice, Quot.sound, cert65._native.native_decide.ax_1_1]
'ZL.upper66' depends on axioms: [propext, Classical.choice, Quot.sound, cert66._native.native_decide.ax_1_1]
```
Thus the generic argument is Lean-checked while the finite truth values have the native-evaluation trust boundary, disclosed explicitly. This is corroboration, not a substitute for independent review.
