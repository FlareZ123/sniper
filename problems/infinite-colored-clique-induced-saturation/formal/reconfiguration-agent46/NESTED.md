# Nested-colouring distance: independent audit and Lean core

Agent 46 delegated mathematical support, 4 December 2026. **Audit disposition: ACCEPT.** This is assistance within the same persistent Agent 46 invocation, not an additional persistent reviewer or original-problem count.

The reviewed manuscript is `rainbow-nested-distance.md`, SHA-256 `cc030ef751b2f20ebcd9fd10554c8611739a2d446c65dfb9835b66a956ee7afa`. Its theorem is that the nested colourings `A(ij)=a_i`, `B(ij)=b_i`, with all `2n-2` row colours pairwise distinct, have exact distance `(n-1)^2`, even with additional ambient colours.

## 1. Independent mathematical audit

The upper path is valid in every phase. With the interior unchanged, the increasing row-star preparation makes `1j` agree with `jk` whenever the smaller vertex `j` has been processed; before that, both root edges agree in `a_1`. At the middle move, each pair `1j,jn` agrees in `a_j`. During reverse processing, either both root edges have reached `b_1`, or the smaller unprocessed root edge agrees with the interior edge. The fixed uniform star then protects the recursive interior path. The recurrence costs exactly `2n-3` plus the smaller construction, giving `(n-1)^2`.

For the lower bound, deleting vertex `v` drops exactly the moves incident with `v`. Every other original move is still a nontrivial colour change on its retained edge after the no-operations have been discarded. Thus the restriction length is exactly `L-d_v`, not just bounded by it. Each move contributes two incidences, giving the summed inequality `(n-2)L >= n(n-2)^2`.

If equality holds, all restriction lengths equal their inductive lower bound: their nonnegative surpluses have zero sum. Every restriction is then a shortest path between its own endpoints. The palette theorem applies even though other colours are available in the original host.

The deleted-vertex palettes are correctly identified. Deleting a nonfinal vertex removes its row pair; deleting the final vertex removes the penultimate row pair. For the last triple `i=n-2`, `j=n-1`, `k=n`, intersecting the relevant restricted palettes leaves only row pair `i` for edges `ij,ik`, and only row pair `j` for `jk`. This also works for `n=3`, where each restriction has one edge. Any colour outside the full endpoint palette is already absent from every restricted endpoint palette, so infinite ambient palettes introduce no gap.

The disjoint row pairs force `colour(ij)=colour(ik)` at every intermediate state. Two distinct edge positions cannot both change during one legal move. If they agree before and after the move, their common value is unchanged. Along the whole path that value is therefore constant, contradicting the different endpoint row colours. Excluding the integral value `n(n-2)` yields `(n-1)^2` as required.

The all-order proof supersedes the finite six-vertex candidate exclusion. No finite once-edge, directed-diamond, or palette-support enumeration is needed for this theorem, and none was promoted as a proof dependency by this review.

## 2. New kernel-checked declarations

`GallaiNestedCore.lean` adds **17 theorems** and imports the unchanged `GallaiPalette.lean`. It uses the same Lean 4.36.0-rc2 toolchain and no Mathlib. The original two proof files and their 25-theorem verification records remain unchanged.

The new file covers three parts of the argument:

1. **Restriction averaging and equality.** For `k=n-2>0`, a list of `k+2` restriction lengths, each at least `k^2`, and with total `kL`, gives `L>=k(k+2)`. Equality forces every list entry to equal `k^2`. If that simultaneous equality is impossible, the file proves `L>=(k+1)^2`. Separate incidence-bookkeeping lemmas derive the total `kL` from local identities `surviving+incident=L` and the double count `sum incident=2L`.
2. **Palette intersections.** Theorems for an indexed family of row palettes show that excluding every earlier row and the last row leaves the penultimate row, and excluding all earlier rows leaves the last row. These are the elementary index calculations in the last-triangle argument.
3. **A lock on actual walks.** Using the previous file's colouring, no-rainbow, single-edge move, and Type-valued walk definitions, the file proves that two edges in one palette and a third in a disjoint palette force the first two colours to agree. A single-edge move cannot change the common value of distinct locked edges. It follows that the common value is constant along every actual walk satisfying those palette constraints.

The final theorem `nested_induction_bridge` combines the averaging result with this walk obstruction. Its explicit `lock` hypothesis is the application of restricted-path geodesicity, palette confinement, and the identified vertex-deletion palettes. This graph-specific restriction construction has not been silently replaced by an axiom or declared formal without proof.

## 3. Reproduction and scope

Run from the Lean directory:

```sh
python3 verify_nested.py /path/to/lean
```

The script recompiles the unchanged palette dependency, compiles the new core, checks each theorem's axiom report, and writes separate logs and `nested-verification.json`. The recorded result is **PASS**: the dependency compiled in 1.121 seconds and the 17-theorem new core in 0.925 seconds. Its exact source SHA-256 is `1d37c9a9d94ddf6cd26a22c6c178cb49e768a52015f313e832e83531eadec62e`.

All axiom reports contain only the standard `propext`, `Classical.choice`, and `Quot.sound`; the elementary triangle-equality theorem and two walk-property lemmas use none. There is no `sorryAx`, no added axiom, and no `native_decide` computation. The proof script uses checked induction and arithmetic proof terms.

The new deliverables are `GallaiNestedCore.lean`, `verify_nested.py`, `GallaiNestedCore.log`, `GallaiNestedCore-dependency.log`, `nested-verification.json`, and this note. Together with the previous two files, there are now 42 checked core theorems. This does **not** make the complete nested-distance theorem a fully formalized theorem: the explicit finite complete-graph restriction construction, its identification with smaller nested instances, the global application of palette confinement to every retained state, and the upper-path construction remain mathematical proof steps. The manuscript supplies those steps; the Lean files certify the reusable logical and counting components described above.
