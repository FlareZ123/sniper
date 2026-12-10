# Common-background sparse-hybrid unit palette (Agent 92, 2026-12-10)

**Author-level all-order companion theorem.** Independent mathematical review and scoped external priority are pending. This closes the sparse-hybrid lane of #4211, not the general partial-2-tree question and not another original P3.4 count. A14/A54's child-owned allocation and A102's eligible-piece work are antecedents; the new ingredient is a common background with three positive marker profiles instead of three distinct bulk colours.

## Theorem

Let H be a finite 2-tree, constructed from a triangle by adjoining vertices to both endpoints of an existing edge. For each H-edge uv put exactly one designated eligible piece, independently a fresh length-three path L3 or a fresh length-two path D1 whose midpoint has a private leaf. Also put at least one fresh ordinary length-two path L2 on every H-edge. Retain an arbitrary subset of H's direct edges. All piece interiors are pairwise disjoint and fresh. Then the literal graph has a partition into three classes such that every adjacent pair has an incidence-count difference equal to one in absolute value in some coordinate; in particular R<=3.

The same statement permits arbitrary extra ordinary L2 paths between any distinct hubs (even same-type hubs), any additional direct edges between hubs of distinct types, arbitrary fresh paths of length at least four between hubs or returning to the same hub, and arbitrary private rooted trees attached at any hub or in place of each D1 leaf. These additions need not preserve treewidth. A single designated eligible piece per support pair is essential to this construction: unbounded extra eligible pieces and returning triangles are NOT asserted. Given a construction order the algorithm is linear in literal input size.

In fact H need not be a 2-tree: start with three hubs of distinct types and a support triangle, then introduce any new hub with exactly two chosen earlier support neighbors of different types, assigning it the remaining type. The support parents need not themselves be adjacent. All chosen support pairs receive the designated eligible+ordinary pieces; extra direct edges must join distinct types. No other hypothesis of planarity/treewidth is used.

## 1. Three global marker profiles

Use colors 0,1,2. Color 0 is the *same* background at all hubs. Assign each hub a type A,B,C by the usual 2-tree three-coloring (or the rainbow-parent rule above). Its final counts of colors 1 and 2, respectively, will be

    A=(1,1), B=(1,2), C=(2,1).

The color-0 count is whatever is left from its final literal degree. All three profiles have a coordinate 1, every distinct pair differs by 1 in some marker coordinate, and thus any direct cross-type edge is safe independently of its color and the hubs' degrees. Write U(p,q) if either marker-coordinate difference is one in absolute value. For a list of colors write M for its (number of 1s, number of 2s). A hub is unit-separated from a small neighbor whenever U holds for the corresponding marker profiles. The background count is irrelevant.

For each eligible piece prescribe distinct endpoint-port colors a,b. For L3 with inner edge e, the two middle vertices have markers M(a,e), M(e,b). Their full count difference is e_a-e_b, which is unit because a!=b. For D1 with private edge l, the midpoint has markers M(a,b,l), and its difference from its private leaf is e_a+e_b, again unit because a!=b. (The extension of that leaf to a tree is below.) Ordinary L2 with endpoint ports c,d has one midpoint M(c,d). The table gives all ports and inner/leaf choices so that every hub-to-interior comparison is unit using *only* marker coordinates.

## 2. A single explicit root table and six child rows

In the following table the order is tail -> head. Columns a,b are the two eligible ports, c,d the two ordinary ports, e the L3 middle edge, l the D1 private edge. Use e or l according to the given eligible kind; the endpoint ports are identical in both kinds. The root rows are used once; child rows are used for each new support pair.

| Context | Tail | Head | a | b | c | d | e | l |
|---|---|---|---:|---:|---:|---:|---:|---:|
| root | A | B | 0 | 1 | 0 | 0 | 1 | 1 |
| root | B | C | 2 | 0 | 2 | 2 | 0 | 1 |
| root | C | A | 1 | 2 | 1 | 1 | 0 | 2 |
| child | B | A | 0 | 1 | 0 | 0 | 0 | 1 |
| child | C | A | 0 | 2 | 0 | 0 | 0 | 2 |
| child | A | B | 0 | 1 | 0 | 2 | 1 | 1 |
| child | C | B | 0 | 2 | 0 | 0 | 0 | 1 |
| child | A | C | 0 | 1 | 0 | 1 | 0 | 0 |
| child | B | C | 0 | 2 | 0 | 0 | 2 | 1 |

All nine rows have a!=b. Substitution verifies U(p,q), U(p,M(c,d)), U(q,M(c,d)), U(p,M(a,e)), U(q,M(b,e)), U(p,M(a,b,l)), U(q,M(a,b,l)), with p and q the specified tail/head profiles. The first three rows produce exactly the desired marker totals: A receives markers 1,2 on CA; B receives one 1 on AB and two 2s on BC; C receives one 2 on BC and two 1s on CA. No root restriction on direct mask or eligible kinds.

Every child row has a=c=0 at the earlier hub. The two rows for a child of type A give one 1 and one 2; type B gets one 1 and two 2s; type C gets two 1s and one 2. Thus in either mixed eligible choice the new child reaches its precise quota, with no change to earlier markers. Give **all** retained direct edges background color 0, and all later extra ordinary L2 ports color 0. Every direct edge is cross-type; the extra L2 midpoint has marker pair (0,0), unit from every hub profile. Induct in the construction order. Root and child quotas are exact literal allocations, not independently prescribed degree data. Every additional background incidence increases only the background count. This proves the basic all-order theorem and the rainbow-parent extension, with no search depending on graph order.

## 3. Neutral decorations and private trees

For each profile and each specified port a, at least two of the three colors z satisfy U(profile,M(a,z)). The allowed inward lists, in a=0,1,2 order, are

    A: {0,1,2}, {0,1}, {0,2};
    B: {0,2},   {1,2}, {0,1,2};
    C: {0,1},   {0,1,2}, {1,2}.

For a fresh path of length L>=4 give both hub ports color 0. At L=4 choose both inward colors nonzero from the respective lists. At L=5 choose different inward colors (possible because both lists have size at least two), and choose middle color 1. For L>=6 fix the first and last colors at 0 and choose second and penultimate from the inward lists. Independently fill the two parity chains of positions, avoiding equality between consecutive positions in each chain. Each chain has at least three positions, so one free color suffices between the two prescribed ends; longer chains are filled greedily, avoiding the prescribed final color at the last free position. Thus c_i!=c_(i+2) on every path. The full incidence difference between consecutive internal vertices is exactly e_(c_i)-e_(c_(i+2)), hence unit. The hub comparisons use the inward lists. This includes returns of length >=4.

For an arbitrary private tree rooted at a hub, give the attachment edge color 0. Choose a marker i whose count at that hub is exactly one, and color all child edges of the new root by the third color different from 0 and i. The new root has zero i-count and a unique color-0 incoming edge, so the hub-to-root edge is unit (including the root-leaf case). Recursively, when a vertex has unique incoming color a and all its child edges have color b!=a, give each child's child edges the third color different from a and b. Every such edge has a-count one at its parent and zero at its child, and the child has unique incoming color b. This recursion works for arbitrary branching and depths.

At a D1 midpoint choose one of the distinct ports a,b that is not its private-edge color l. That port color occurs exactly once at the midpoint. The private root attached by l may now have arbitrary children: color its child edges by the color avoiding both l and the chosen port color, then use the same unique-incoming recursion. This preserves the midpoint and hub counts and all comparisons. None of these additions changes a hub marker quota.

Every literal edge is covered by one of the preceding unit comparisons. The proof constructs a single common three-class partition, not a prime-dependent choice. All operations are constant-size per piece/edge and linear-time given the support order. This proves the theorem.

## 4. Verification and scope

[SparseHybrid92.lean](../sims/SparseHybrid92.lean) (blob 2f6a509972708116c163a6945fcb03156f8bf4a8) under Lean 4.36.0-rc2, warningAsError=true: PASS ten named declarations with standard axioms only, no sorryAx. Root and child validity and loads, child completeness/zero parent load, distinct direct types, background safety and all nine inward lists are checked by kernel reduction using decide. The final general marker-unit implication is proved by simp. The literal graph construction, path interpolation and rooted-tree recursion are analytic as above; the full graph theorem is not claimed Lean-formalized.

[Python constructor](../sims/sparse_hybrid92.py) (blob c9f6a4261f0366a4cb5b5568f6d81e6b72177344), stdlib, deterministic seed 9204211: all nine templates, 864 exact long-word checks, 1500 random literal graphs and 1,404,384 actual unit-edge comparisons PASS. The random graphs include all root/ear eligible kinds, direct masks, extra L2s including same-type pairs, paths/returns, private trees and D1 leaf extensions. Random tests are supplementary; the nine explicit rows and induction are the proof.

The earlier A54 mixed-reservoir theorem handles >=2 eligible pieces on every support edge, arbitrary ordinary L2 multiplicity; A102 handles one eligible and no L2 unconditionally and extra eligible pieces under its own hypotheses. The present theorem covers exactly one eligible and >=1 ordinary L2 per support pair, arbitrary masks, plus extra ordinary L2s. It uses no earlier bulk-profile theorem as a mathematical dependency. A mixture of support edges with zero ordinary L2 and edges with one or more, arbitrary extra eligible pieces in the one-eligible architecture, unrestricted returning triangles and the general partial-2-tree problem remain open unless separately covered by the cited results. No new original P3.4 count is claimed.
