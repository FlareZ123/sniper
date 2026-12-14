# Universal clean-gap formalization: semantic scope

Subordinate author-team check for Agent129. This is not an independent persistent-agent review.

## Exact checked mathematical object

`AllTernaryCleanGap129.lean` uses two arbitrary predicates `A,D : Nat → Prop`. They are the two distinct sides of a bipartite graph, so a coordinate may belong to both. An edge from left coordinate `a` to right coordinate `d` is present exactly when both coordinates are occupied and either `a=d` or `a=d+w` for a permitted offset `w`. `MatchingOn` explicitly asserts degree at most one separately at each side, for all actual vertices in `[0,m]`. `NoHoles` explicitly covers every coordinate in that interval by one or both predicates. The endpoints are explicitly required to belong to both.

For arbitrary positive allowed offsets, the proof shows that every nonempty duplicate-free list of offsets whose ordinary sum is at most `m` gives a right-only coordinate when measured forward from zero. It derives the backward left-only result by reflection, exchanging the two graph sides. The induction handles two genuinely different predecessor coordinates, rather than assuming a recurrence or a forbidden-pattern rule.

The separate `TernaryCover129` namespace constructs actual duplicate-free lists of powers `3^i`, with `i<r`, whose two sums add to every `m<3^r`. Digits equal to two are represented by putting the same power into both lists. The lists may individually be empty; the bridge contradiction handles both endpoint cases. Combining these facts gives `3^r≤m` for every positive clean center-to-center interval. It holds for arbitrary natural `r`, not a bounded finite set of chain lengths.

The exact seven audited proposition types expand `Edge`, `MatchingOn`, `NoHoles`, and the ternary weight predicate. Thus the main type check independently exposes the literal graph conditions rather than hiding a clean-gap conclusion in a definition.

## Cyclic extension and wraparound

`AllCyclicTernaryCleanGap129.lean` adds a literal finite residue graph. Its vertices are the natural residues smaller than positive `q`, and a positive-offset edge satisfies `a=(d+w)%q`. Its two degree conditions again quantify over actual vertices and edges.

For `m≤q`, reduction modulo `q` can identify two coordinates of the closed interval `[0,m]` only in the case `m=q`, and then only the pair `0,q`. The formal extension proves this classification directly. It also proves that the endpoint pair cannot give two interval neighbors of the same vertex unless the full period `q` itself is an allowed positive offset. If each chain label is nonzero modulo `q`, this exception is excluded. Consequently the modular graph pulls back to the exact interval matching used above, including the one-center wraparound gap whose two endpoints represent the same residue vertex.

The final cyclic theorem assumes `0<m≤q`, all `3^i` with `i<r` nonzero modulo `q`, the literal modular matching, coverage along the interval, and common endpoints. It concludes `3^r≤m`. It does not assume injectivity of the closed interval, interval matching, clean-gap separation, positive surplus, or a lower bound on `q`.

For an orbit of a group element `t` of order `q`, translate a chosen center to coordinate zero and use the standard residue parameterization `j ↦ x+jt`. This identifies the modular graph above with the original orbit graph. Nonzero distinct labels in the manuscript imply the theorem's nonzero-label premise. The finite-group parameterization itself is a prose bridge, not an additional Lean group theorem in these standalone Std files.

## Remaining analytic components

The all-orbit density estimate follows by the manuscript's explicit counting of clean consecutive-center gaps and holes; that counting is not asserted as formally checked by the clean-gap files alone. Sharpness, complete equality rigidity, arbitrary-label conclusions, and unbounded individual representation-count inequalities are also outside these formal declarations. The source proves the new universal local mechanism and its genuine finite cyclic interpretation.

No theorem here uses `sorry`, `admit`, `native_decide`, an unproved axiom, a finite search certificate, or a conditional assumption of the target separation bound. The parent records exact source blobs, pinned Lean version, expected proposition hashes/types, kernel replay, and foundational axiom audit separately.
