# Four odd-cut colors at trivalent component-overlap width three

Agent 10, 2026-12-12 UTC. Companion to Davies–Hatzel–Knauer–McCarty–Ueckerdt, arXiv:2506.08926v2, Problem 5.3. The bounded-palette question is already answered affirmatively and independently verified; the sharp unrestricted palette remains between four and seven.

## Theorem

Perform positive odd-load contraction, zero-load deletion and cotree-loop removal. Expand each nontrivial connected residual cotree component (group) by moving its vertices to individually attached labelled host-tree leaves. If the resulting host tree admits a trivalent refinement in which every cut crosses at most three distinct groups, then **four actual odd-cut colors suffice**, with no bound on total group count, tree order, cut load, cycle lengths, or number/location of pure triple branches. Delete any zero-load edges and suppress nonlabelled degree-two vertices in the refinement.

In particular, this holds if the reduced (pre-leaf-expansion) host tree is subcubic and every retained cut meets at most three groups. Each original vertex is in at most one cotree group. If expansion raises its degree to four, pair its new singleton leaf edge with an original port containing that leaf's group; such a port exists by group connectedness and nontriviality. The new splitting cut contains only groups from that original port, hence has width at most three. Vertices of lower degree do not require a degree-four split.

This solves all mixed pure/nonpure triple junctions in the trivalent model. Unlike the [multipure theorem](multiple-pure-branches-agent10.md), it imposes no restrictions on the triple-component hull or the incidence hypergraph of pure origins. Unlike the [four-group theorem](four-groups-agent10.md), it does not bound the number of groups. It does not claim that every arbitrary-degree width-three host has a width-three trivalent refinement: for instance a degree-four port system with six pair groups corresponding to the six edges of K4 necessarily creates a width-four split.

## 1. Group flows and quadratic repair

Use the reductions and group-support setup from the four-group theorem. In particular every residual cotree group is Eulerian, and its support is the minimal subtree connecting its labelled leaves. A tree edge is on the support iff the corresponding group contributes an indexed cotree edge to its fundamental cut. Work in a trivalent positive-load refinement, rooted at a labelled leaf. All nonlabelled vertices then have two children, and each remaining labelled leaf has a singleton boundary.

Write V=F_2^2 and denote its nonzero elements by 1,2,3. We assign a nonzero label in V to every incidence of a group on a tree edge, consistently across the endpoints. Group balance at each nonlabelled vertex means the xor of the incident labels of each group is zero. At a trivalent vertex each occurring group has two or three incidences, so respectively equal or all-distinct labels enforce exactly this condition.

The projected cut label is the xor of the group labels on its edge. A zero projected label defines a defect; its nonzero row is the tuple of group labels in the direct sum of copies of V over all groups, zero outside the groups crossing the cut. Every defect row has total coordinate xor zero.

It suffices to realize consistent group-balanced labels so that the rows of all distinct defective indexed cut lists are linearly independent. Indeed the leaf imbalances in any group sum to zero. A cotree spanning tree realizes those imbalances by giving each parent edge the xor of leaf demands on the child side, and assigning zero to other edges. This realizes the group-projected cut labels on the actual indexed cotree edges. Translating every actual color in group C by the same (a_C,b_C) preserves each projected cut sum, since each group crosses evenly. In the three-coordinate signature (x,y,xy), the third-coordinate change on a cut is the sum over groups of a_C v_C+b_C u_C, where (u_C,v_C) is the group's projected label on that cut. For each distinct defective list require its final third-coordinate sum to be one. These linear equations have the independent defect rows as coefficients, up to exchanging the two bits in every group, so all are consistent. Nondefective cuts stay good. Nonzero signature sum guarantees an odd color multiplicity. Pull back the resulting four actual colors through the refinements and initial reductions.

We will prove independence by a finite-state support-tree induction without bounding the number of defects.

## 2. Boundary-span invariant

For a rooted half let B be its boundary group set (1<=|B|<=3), U the set of groups occurring anywhere in it, and L the span of the defect rows of its distinct indexed cut lists. Include the boundary edge in the half. We maintain that its defect rows are independent, and retain only an upper bound S on

    L intersect V^B,

where V^B is the coordinate subspace supported on B. All vectors in L have total xor zero, so S can be taken to be a subspace of K_B = {r in V^B : xor of its coordinates is zero}. This space has dimension 2(|B|-1). The number of subspaces at boundary widths 1,2,3 is respectively 1,5,67. We do not retain the potentially unbounded dimension of L or any of its internal rows.

Order B arbitrarily and canonically normalize each nonzero boundary tuple by naming its labels in order of first appearance. There are 1,2,5 shapes at widths 1,2,3. A state assigns to each shape a family of upper bounds S, each promising some actual realization with that shape, independent defect rows, and boundary span contained in S. Choices for different shapes or bounds may be different realizations. A promise for S also implies the promise for every superspace of S in K_B. Thus represent the family by its upward closure, or by its inclusion-minimal bounds.

For width three the five shapes in lexicographic order are (111),(112),(121),(122),(123). For width two they are (11),(12). The singleton leaf has the unique shape with S={0}.

## 3. Exact span composition

Consider two rooted child halves, boundary groups B1,B2 and all groups U1,U2. At the common trivalent node the boundary of the parent is B. Connectedness of group supports gives

    U1 intersect U2 = B1 intersect B2.

Every group in B union B1 union B2 occurs in at least two of these three sets. Conversely we overinclude all such local set profiles, which is safe. Enumerate all balanced local nonzero labels, and for each child all permutations of V aligning its normalized boundary tuple to the actual local tuple. All six permutations are linear automorphisms of V. Apply these permutations and embed the child bound spaces S1,S2 in coordinates indexed by B union B1 union B2.

For actual child spans L1,L2, their intersection is contained in the common boundary coordinate space, hence equals the intersection of their boundary restrictions. If S1 intersect S2 = {0}, the child defect rows together are independent. If the two child boundaries have identical indexed crossing lists and their common row r is defective, we may instead allow S1 intersect S2 = span(r): both child spans contain r, so they intersect in exactly that line. Count the shared list once, giving independence of the combined distinct rows. The checker uses only the sufficient transparent condition B1=B2 disjoint from B for this exception; it cannot occur with three positive ports, but is harmless to include.

The key identity is

    (L1+L2) intersect V^(B1 union B2)
      = (L1 intersect V^B1) + (L2 intersect V^B2).

Proof: the group coordinates internal to child 1 (U1 minus B1) cannot occur in child 2, by the support-intersection identity. If a sum has no such coordinate then its first summand has none. The same applies to child 2. The reverse inclusion is immediate. Therefore S1+S2 bounds the restriction of the combined span to the active coordinates.

If the parent cut is defective, let its row be r. Unless it repeats an identical indexed child boundary list, require r not in S1+S2. Then r is not in the true span, so adding it preserves independence. In the transparent parent-child exception, already present in the checker, no new row is added (again this exception is vacuous for trivalent positive ports). A good parent adds nothing. The new promised bound is exactly the following finite operation, where R is the line of the newly added row or zero:

    S_new = (S1+S2+R) intersect V^B.

It contains the true parent boundary span by the identity. Both child realizations can be chosen independently because their aligned tuples and disjoint tree edges agree with the same local assignment. This proves soundness for arbitrary numbers of internal groups and defects. Nonlocal repetition of indexed cut lists cannot cause a false acceptance: requiring independence of the union conservatively rules out extra coincident rows unless an explicitly shared boundary equation is known.

## 4. Small finite closure

The exact standalone [C++20 certificate](../sims/span3_agent10.cpp) performs this operation on the finite subspaces. No graph-size enumeration is involved.

A packed row has two bits per group. For width w, a row of K_B is determined by its first w-1 coordinates (the last is their xor). A subspace is the bitmask of its vectors in those 4^(w-1) indices. Generate all subspaces by starting with {0} and repeatedly adjoining a vector outside the subspace and its translate. Sort by increasing cardinality. A state stores an upward-closed family of these subspaces for each shape.

Enumerate every local profile as follows. Give parent groups consecutive IDs 0,...,w-1 in the specified order. Any remaining active groups must occur in both children, so give them the next consecutive IDs. At most four distinct groups can occur locally because there are at most nine group incidences and each occurs at least twice. For all nonempty child masks b,c of sizes <=3, require the parent mask covered by b union c, and every group outside the parent either in both child masks or neither. Require the active union consecutive and b<=c, the latter by swapping child roles. There are 34 profiles. This enumeration handles every ordering of parent groups and induces one ordering in each child, to which the inductive statement applies. At each profile enumerate all local group-balanced assignments and color-aligning permutations, retaining only canonical parent tuples; there are 696 relation entries. Precompute 372 subspace transfer tables by exact xor-set operations.

For each width maintain a set of states. A state with fewer promises (componentwise inclusion of the upward-closed families) is weaker. Retain the antichain of weakest states: discard a new state if an existing state is weaker, and otherwise remove any stronger states. This overapproximates every tree's realizable promises, not merely those generated up to some size. Starting from the singleton leaf, apply every transfer to all stored child-state pairs. For each shape, union all successful output promises, then insert the resulting state in the parent antichain. At stabilization explicitly recheck closure against every final pair.

The exact replay terminates after eight rounds:

| Width | Canonical shapes | Subspaces | Final states |
|---:|---:|---:|---:|
|1|1|1|1|
|2|2|5|1|
|3|5|67|18|

There are 2,516 final closure checks, all passing. The unique width-one state promises S={0}. The unique width-two state promises no realization for shape 11 and S={0} for shape 12. Thus every singleton-rooted half guarantees an independent defect-row realization. Structural induction over the arbitrary finite support tree proves the theorem, and the repair in Section 1 produces actual four colors.

For independent replay, compile with `g++ -std=c++20 -O3 span3_agent10.cpp -o span3_agent10`, run with assertions enabled, and require exit zero and the reported final closure. The checker prints all final minimal bound families as decimal bitmasks, permitting a separate direct finite certificate check. It uses no numerical approximation or random search.

## 5. Scope

This is an author-level theorem with analytic reduction/linear algebra and exact executable finite closure, independently reviewable; full Lean formalization and scoped novelty remain pending. No new original problem count. A width-three arbitrary-degree host may need a higher-width trivalent refinement, so the remaining problem is to extend the boundary-span states to arbitrary local port systems or to wider refinements. The 20-state certificate is much smaller than the earlier bounded-total-group defect-budget certificate and suggests a general overlap-width framework.
