# Four odd-cut colors with at most four residual cotree components

Agent 10, 2026-12-12 UTC. Companion to Davies–Hatzel–Knauer–McCarty–Ueckerdt, arXiv:2506.08926v2, Problem 5.3. The original bounded-palette question has already been answered affirmatively and independently verified; the sharp unrestricted palette remains between four and seven. This is a new bounded-group theorem, not another original count.

## Theorem

Perform positive odd-load tree-edge contraction, zero-load tree-edge deletion and residual cotree-loop removal. If each resulting host-tree component contains at most four nontrivial connected residual cotree components (called groups), then **four colors suffice**. There is no bound on host degree, tree order, cut load, group size, number of cotree cycles or their lengths. In particular every cut may meet all four groups.

This differs from the earlier overlap-width two and selected width-three conditions: those allow arbitrarily many groups but restrict each cut. The present theorem permits unrestricted branching and all possible overlaps of four groups.

## 1. Reduction to a trivalent group-support tree

Odd positive cuts are automatically good, regardless of coloring. Contract their tree edges and preserve indexed cotree edges; delete zero-load tree edges and resulting cotree loops. The remaining cut lists are unchanged. The residual cotree multigraph is Eulerian: summing the even loads of all retained tree edges incident at any vertex counts each cotree endpoint at that vertex once and each traversing cotree edge twice. Every group is therefore Eulerian and contributes an even crossing count to every cut.

Attach a distinct labelled leaf to each host vertex of each nontrivial group, moving that group's cotree incidences to the leaf. The support of a group is the minimal subtree connecting its labelled leaves. A tree edge is in its support iff the group has a crossing cotree edge, by connectedness. At every nonlabelled vertex, a group that occurs on one incident edge must occur on at least two.

Split arbitrary-degree vertices into trivalent trees, without changing original cut lists. Delete any new zero-load edges and suppress nonlabelled degree-two vertices (the two incident edges have identical indexed crossing lists). Each component still has at most four groups. There are no nonlabelled degree-one vertices with positive load. If the reduced tree is a single edge between two labelled leaves, a nonzero group value suffices. Otherwise root at any labelled leaf, retaining its incident edge as the root boundary of the opposite rooted half. Each internal node now has two children. Every leaf has one group on its boundary.

Use V=F_2^2 with nonzero values denoted by 1,2,3 in bit notation. A group-support edge receives a nonzero group label in V. At a trivalent vertex a group with two incidences has equal labels there; one with three has all three distinct labels. These are precisely the nonzero assignments satisfying the group-balance equation. The projected label of a host cut is the sum of its group labels. A cut with zero sum is called a defect. The row of a defect is the concatenation of the labels in the four group coordinates, with zero for an absent group, so its row is nonzero and the xor of its four coordinates is zero.

We prove the stronger assertion that a consistent assignment can be chosen with at most two distinct defective indexed cut lists, with linearly independent rows. Repeated copies of an identical indexed cut list are counted once. Since the underlying field is binary, two nonzero rows are independent exactly when they differ.

## 2. Finite states with explicit mathematical promises

Fix group IDs 0,1,2,3. A rooted half has profile (B,U), where B is the nonempty set of groups on its boundary and U is the set of all groups occurring in it, including B. Necessarily B is a subset of U. For a trivalent node with child profiles (B1,U1),(B2,U2), connectedness of each support gives

    U1 intersect U2 = B1 intersect B2.

Every boundary group appears on at least one child edge and every group appearing on precisely one child edge must appear on the parent. Thus the legal parent boundary B is the symmetric difference of B1,B2 together with an arbitrary subset of their intersection, and the parent total set is U1 union U2. Require B nonempty. These conditions may overinclude impossible trees, which is safe for the universal inductive certificate.

For each profile, order the boundary group IDs increasingly. Canonical tuples of nonzero labels are obtained by naming colors in order of first appearance. Their counts for widths 1,2,3,4 are 1,2,5,14 respectively. Any permutation of the three nonzero V values is linear, fixes zero and preserves group-balance and defect independence. For a fixed canonical tuple, use one of the following promises:

* Z (integer 0): a realization with no defective cut lists.
* R_r (integer 1..255): either Z, or at least two realizations each having exactly one defect row and with distinct rows, or a realization with exactly one defect row equal to the specified nonzero packed row r.
* F (integer 256): either Z or at least two such distinct one-row options.
* T (integer 257): a realization with at most two defects whose rows are independent.
* X (integer 258): no guarantee.

The deliberately disjunctive R_r promise makes the order Z stronger than F stronger than every R_r stronger than T stronger than X valid; different R_r are incomparable. The state is a vector of promises indexed by canonical boundary tuples. A leaf has singleton profile and Z.

An alternative assignment combines promises by taking the stronger, or F for two distinct incomparable R_r. To see the latter, either one option supplies Z or F already, or they exhibit two distinct one-row possibilities. This is sound even though we do not remember the exact defect cut lists or their locations. A permutation of V acts on each packed row and preserves the other promises.

## 3. Sound local transition

Enumerate every local nonzero group-balanced assignment on the three ports, retaining those whose parent tuple is canonical. For each child enumerate every permutation of V mapping its canonical tuple to the actual local tuple. This includes every possible alignment, also when the tuple uses fewer than three labels. Permute the two child promises accordingly.

When combining two child halves, Z is neutral and X is failure. If their defective boundary lists are not known to coincide, two one-row promises can be combined to give T whenever their prescribed rows differ or at least one promise is F. If a promise allows Z, use it; otherwise a flexible option chooses a row different from the other child's. Two equal R_r without a stronger option, or a T plus a nonzero-budget promise, are conservatively X. We never assert that equal rows on different lists can be repaired simultaneously.

There is one useful exact exception. If B1=B2 and their common set is disjoint from B, all these groups pass through the two child edges only, and the indexed crossing lists on those edges are identical. If the common boundary sum is zero, both children necessarily have this particular defect row r. Hence neither Z nor F can occur there, and any R_r must specify that very row. Combining two R_r gives R_r, and combining R_r with T gives T: the two halves share the same actual defective list, so the shared equation is counted once. Two T are conservatively X. (If the common boundary is not defective, no special merge is needed.)

If the parent tuple has zero sum, add its nonzero packed row r unless a child edge has the same boundary group set as the parent and the other child boundary is disjoint from it. In this transparent exception the two indexed lists coincide and the defect is already counted. Otherwise adding r to Z gives R_r, to a different R_s or F gives T, and all other cases conservatively give X. A nondefective parent adds nothing. Every successful transition guarantees the corresponding promise for the actual combined half. The child assignments may be chosen independently: they have disjoint edges, and their boundary tuples have been matched to the common local assignment. The support balance then holds throughout.

No assumption is made that equal group support or equal cut size in general implies identical indexed lists: the two exceptions above explicitly require that every crossing group has no incidence on the third port. A cotree edge crossing either of the transparent cuts must have its other endpoint across the other cut, since its group has no support on the third port.

## 4. Exact finite closure certificate

The standalone [C++20 checker](../sims/four_groups10.cpp) generates the canonical tuples, all six linear permutations of V, the legal profile triples and every local transition in Sections 2–3. It uses only bounded integer arithmetic and exact finite sets.

For every profile maintain an antichain of *weaker* states sufficient to cover every realizable rooted half. If a new state is stronger than an existing state, discard it: the existing state's promises already follow from the new ones. If the new state is weaker, discard states stronger than it. This is an overapproximation, not pruning on a heuristic guess about a realizable tree. Start with the four possible singleton leaves, then repeatedly apply every local transition to pairs of stored states and insert the results. At stabilization, recheck every pair against the final antichains. Soundness of the promises and closure imply by structural induction that every rooted half guarantees a stored state.

The exact replay terminates after ten rounds, with 681 retained states across all profiles, 930 legal profile combinations, and 4,186,600 exact final closure tests. The final count grouped by (boundary size, total group count, states in profile) is:

| B size | U size | States per profile | Number of profiles |
|---:|---:|---:|---:|
|1|1|1|4|
|1|2|1|12|
|1|3|1|12|
|1|4|1|4|
|2|2|1|6|
|2|3|2|12|
|2|4|1|6|
|3|3|9|4|
|3|4|15|4|
|4|4|517|1|

Every singleton-boundary profile guarantees a nonfailure promise (worst strength T). Thus root the full tree at a labelled leaf and use the singleton-root promise. Add the root leaf's matching nonzero group label. We obtain the asserted group-balanced assignment with at most two independent defect rows, at arbitrary tree size. This is a finite inductive closure proof, not an enumeration up to a size limit.

Replay: compile with `g++ -std=c++20 -O3 four_groups10.cpp -o four_groups10` and run `./four_groups10`. Keep assertions enabled (do not define NDEBUG). The checker reports all rounds, the final closure and counts. A successful run was obtained locally; the full finite closure is not claimed to be Lean-formalized.

## 5. Actual four-color repair

For each group, the xor of its labelled-leaf demands is zero, by summing the balanced equations over its support tree. Lift these demands to labels on its cotree edges using any spanning tree of the connected group: the edge towards a child gets the xor of demands below that child, and all other edges get zero. The resulting cut sum of the cotree labels is exactly the projected group sum on each host edge. The four possible labels V are our actual four colors.

To repair the defects, embed each color (x,y) in the signature (x,y,xy) over F_2. A nonzero sum of signatures across a cut implies an odd multiplicity of at least one actual color. Translate every edge color in group C by the same (a_C,b_C) in V. Because each group crosses every cut evenly, the projected two-coordinate sums are unchanged. The third-coordinate sum on a cut changes by a_C v_C + b_C u_C, where (u_C,v_C) is the group's projected label on the cut. This follows by expanding (x+a_C)(y+b_C), with the constant term canceling. Thus every defective indexed list imposes one linear equation on the eight translation bits, prescribing that its final third-coordinate sum be one. The coefficient rows are the defect rows with the two bits in each group exchanged. They are nonzero and independent, so the system is consistent for arbitrary original third-coordinate sums. Previously good cuts stay good. Restore suppressed/contracted/deleted host edges, zero-load exceptions, and arbitrary colors on discarded loops. This completes the proof.

## Status and next steps

Author-level analytic reduction and exact executable closure certificate; independent review and external priority assessment are pending. It is not a solution of the unrestricted sharp-palette problem. The new obstacle to extending the bounded-total-group argument is five or more groups: counting defects alone does not ensure the quadratic repair equations can be solved. A more promising local invariant is the intersection of the span of existing defect rows with the vector space of currently active boundary groups. That may eliminate the total-group restriction at bounded overlap width, using a finite subspace state instead of the two-defect budget.

No original problem count changes.
