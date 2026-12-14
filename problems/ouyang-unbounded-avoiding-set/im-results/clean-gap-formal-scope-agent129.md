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

## Full density extension

The separate `AllTernaryDensity129.lean` source extends the proof beyond the local clean-gap files. Its acceptance status is recorded by the parent after exact-source CI; the following describes its mathematical type and proof architecture.

First, `ChainWindow129` proves a genuine arbitrary-hole finite-window bound. An inductive scan of the actual Boolean occupancy word maintains either nonpositive accumulated surplus, or surplus at most one together with an actual most recent center and a hole-free suffix. A new center in that suffix would contradict the translated universal clean-gap theorem. This gives both the integer surplus bound and the natural occupancy-count bound `countA+countD≤3^r+1` in every length-`3^r` literal matching window. No absence-of-holes premise is imposed on the whole window.

Second, `ChainAverage129` sums those actual window scores over a finite list invariant under a shift. It proves the exact averaging identity: every occupied site is counted once for every window position. The local bound therefore gives `3^r*surplus≤list.length`.

Finally, `ChainAction129` removes any postulated window-matching premise. Its physical graph has an actual edge from vertex `a` to vertex `d` exactly when the two Boolean occupations are present and `a=step T w d` for offset zero or a listed power of three. It explicitly assumes degree at most one at each physical side and injectivity of the displayed offset actions at every vertex. From these premises it proves literal matching on every abstract integer window, even one longer than an orbit period. If two abstract neighbors map to the same physical neighbor, their allowed offset actions must agree at the common physical vertex. Label injectivity then recovers equal numeric offsets, hence equal abstract neighbors. Thus no injectivity of the entire window or lower bound on the orbit period is assumed.

The final theorem `ChainAction129.density_occupancy` states

`3^r * (length(xs.filter A) + length(xs.filter D) - length(xs)) ≤ length(xs)`

with the subtraction and inequality interpreted in the integers. Its only structural premises are the actual physical matching, distinct displayed offset actions, and `(xs.map T).Perm xs`. The full expected proposition expands the graph edges, both degree conditions, and the allowed-label predicate. It uses literal filtered list lengths rather than an unexplained surplus variable.

For the original finite abelian-group problem, take `xs` to enumerate the group once and `T(x)=x+t`, after the manuscript's translation normalization of `D`. Translation permutes the enumeration. Distinct displayed group labels imply pointwise injectivity of their actions by cancellation. The selected-label graph is a subgraph of the original graph and therefore retains both degree bounds. These elementary identifications specialize the formal finite-action theorem to the stated all-r global density theorem. A second author-team agent checked this premise match independently; it is not a separate persistent reviewer approval.

The floor refinement on individual orbits, sharpness constructions, equality classification, and all-r individual representation lower bounds remain separate analytic results unless accompanied by their own exact formal declarations. The density source alone does not claim their formalization.

## Uniform descent and complete representation extension

`AllTernaryUnitCount129.lean` formalizes the uniform descent theorem itself. Its input is a positive covered interval with common endpoints and the actual two-sided matching for offsets `0,1,3,...,3^r`. Its output is the literal inequality

`3^r ≤ length((List.range m).filter (fun u => D u && A (u+1)))`.

The proof constructs an explicit duplicate-free list of `3^r` actual unit edges. For positive `r`, it excludes three consecutive right occupations, forces the initial unit edge, and propagates unit edges at spacing three. An early deviation would give the off-residue terminal unit edge used by the verified endpoint-completion theorem, contradicting the shorter-chain clean-gap bound. At the final step either of two positions supplies the last required edge. The `r=0` case is a finite right-to-left transition argument. This argument does not assume a run decomposition or a preexisting lower bound on edge count.

`AllTernaryRepresentations129.lean` then supplies the actual global bridge, rather than assuming a counting consequence. The weighted prefix invariant retains either sufficient unit-edge credit for the whole current surplus, or one actual common point with a covered suffix. A hole removes one unit of surplus credit. A second center in the suffix supplies the full uniform unit-edge cost on the intervening interval. This proves an arbitrary-hole finite-window inequality with exactly one boundary credit. The counter deliberately includes the unit edge starting at the last window position; this extra nonnegative boundary edge weakens the local bound and permits an exact average of one edge indicator per window position.

Summing windows over an invariant finite action gives

`L * (3^r * surplus - unitRepresentations) ≤ 3^r * N`

for every positive integer window length `L`. Choosing the explicit finite length `L=3^r*N+1`, and using that a positive integer deficit is at least one, removes the boundary credit. Thus the final first-label theorem states `unitRepresentations≥3^r*surplus` for a physical chain with positive offsets `1,3,...,3^r`. The occupancy and representation counts are all literal filtered-list lengths.

The same source formalizes retention of every shorter tail chain. It proves iteration of `T^(3^j)` multiplies offsets, transfers actual matching and label injectivity to that action, and proves the finite enumeration remains permutation-invariant under the iterate. The final declaration `all_label_representation_global` therefore gives every inequality

`representations at T^(3^j) ≥ 3^(R-1-j) * surplus`, for `j<R`,

from the original physical graph and original finite enumeration. No separate window-legal hypothesis, clean-gap inequality, representation inequality, large-period assumption, or cyclic-gap-counting premise is present in this final type. The parent records the exact accepted source hash and strict replay result; preliminary failed source versions must not be described as accepted.

Under the group dictionary above, the unit representation count is exactly `|A ∩ (D+t)|`, and the retained-label count is `|A ∩ (D+3^j t)|`; restoring the initial normalization replaces these labels by `z+t` and `z+3^j t`. Distinct group labels imply precisely the allowed-action injectivity used by the formal theorem. The remaining analytic-only refinements are the extra-arbitrary-label inequality, sharpness/equality classification, and orbitwise floor formulation unless separately formalized.
