# Reciprocal 1/4 transport with both common 2 and common 3

**Status (A39, 2026-12-12):** complete author-level fixed-pairing companion theorem, with an all-alphabet induction, two exact finite bases and kernel-checked local move certificates. Not a new solution of original Lehtonen P7.4. Independent mathematical review and scoped external priority are pending.

## Statement

For k >= 4 labels, take m copies each of A=(1,4) and B=(4,1), a copies of D=(2,2), and b copies of C=(3,3), where m,a,b are positive integers. A literal assignment of these slots to labels has left and right contents x,y. Let F,G be arbitrary functions of contents of total mass N=5m+2a+3b, with values in any common set. Suppose F(x)=G(y) on every literal assignment.

**Theorem.** This fixed pairing aligns (forces F=G on every content) if and only if

    m >= k-1,   m+2a >= 2(k-1),   m+2a+3b >= 3(k-1).

The inequalities are exactly visibility of the weight multiset (m,a,b,m), by the descending-weight packing lemma in [unique-margin-agent39.md](unique-margin-agent39.md) and [simple-swaps-four-agent39.md](simple-swaps-four-agent39.md). If visibility fails, take different Boolean values at an invisible content, since it is absent from both shores. The theorem includes stocks at which another pairing has modular obstructions. It asserts alignment of this pairing, not all pairings of its shape.

## Moves, certificates, and mirror

For an assignment, write the row at label i as (p_i,q_i,d_i,c_i), the counts of A,B,D,C. Then x_i=p_i+4q_i+2d_i+3c_i and y_i=4p_i+q_i+2d_i+3c_i. Define H(u)=F(x(u))=G(y(u)). A move replaces a row profile by one with the same four stock totals and the same entire left or entire right content. Such a move preserves H. Every row profile with the specified totals is a literal assignment, including when some labels are empty.

The mirror sigma swaps p_i and q_i everywhere. It interchanges shores and takes moves to moves, since the total A and B stocks agree. It is enough to prove H(u)=H(sigma u) for every assignment u: left visibility then gives F(z)=G(z) for every z. If one reachable assignment aligns with its mirror then so does the original.

A local move certificate selects a finite submultiset of the slots at a few distinct labels. It preserves those selected stock totals and a shore at every step. Leaving all unselected slots at their original labels lifts the entire path to a legal path on the full stock. Selected A,B totals need NOT be equal; this does not affect the equal-shore move condition. The full mirror is applied only to the balanced full stock. We may swap A and B in any local certificate (which interchanges the shores), or permute labels. These facts justify use of the certificates on any larger profile containing their selected rows componentwise.

The following notation describes selected rows: E(p,q)=(p,q,0,0), D(p,q)=(p,q,1,0), C(p,q;n)=(p,q,0,n), and DC(p,q)=(p,q,1,1). Missing p,q mean zero; n defaults to one. Each listed row is at a distinct label. A **buffer** is a row with at least two D slots; a **co-label** is a row with D and C; a **pivot** is a co-label row also having a mark A or B.

The finite rules below have actual literal paths (not just numerical signatures). [The self-contained checker](../sims/mixed14_certificate_agent39.py) enumerates all integer allocations of the selected stock, finds a path in the bipartite literal content graph, and checks each successive row-profile move and the goal. [Lean certificates](../sims/Mixed14Agent39.lean) check all 33 displayed-path cases and prove path soundness for every H invariant under a move. Its certificates list contains the rows of the actual paths in the same order as the checker's local_rules() and final pivot flip. The paths require 59 moves. All three printed axiom reports contain only standard axioms (propext, Classical.choice, Quot.sound; the finite decision itself only propext).

| Selected rows | Goal | Conditions |
|---|---|---|
| DC(), D(1,0) | buffer | |
| DC(), D(), E(p,3-p) | buffer | p=0,1,2,3 |
| DC(1,1), D(), E(1,0) or E(0,1) | buffer | |
| D(), C(2,0) | co-label | |
| C(1,0), D(p,q), D() | co-label | (p,q)=(1,0),(0,1) |
| C(1,0), D(), D(), E(p,3-p) | co-label | p=0,1,2,3 |
| C(0,0;2), D(1,0) | co-label | |
| C(0,0;2), D(), E(p,3-p) | co-label | p=0,1,2,3 |
| C(), D(1,1) | co-label | |
| C(), D(), E(3,1) | co-label | |
| DC(), E(6,0) | pivot | |
| DC(), E(2,1) | pivot | |
| DC(), E(3,0), E(0,2) | pivot | |
| C(1,0), D(0,1) | co-label | |
| C(1,0), D(1,0), E(0,2) | co-label | |
| C(1,0), D(), E(0,3) | co-label | |
| C(1,0), D(), E(1,1) | co-label | |
| C(1,1), D(), E(p,3-p) | co-label | p=0,1,2,3 |
| DC(1,0), E(0,1) | local mirror | |

## 1. Two or more common twos: co-labels are impossible in a nonaligned component

Assume a>=2, k>=4. A buffer allows any two opposite marks at different labels to be interchanged in three equal-shore bundle moves: the common weight-four D+D bundle exchanges with the A mark on the right, with the B mark on the left, and with the A mark on the right (or the symmetric sequence), restoring the bundle and interchanging the mark labels. Therefore all marks can be mirrored using this buffer. Such an assignment, and its entire move component, is aligned.

Suppose a component has no buffer. The D slots occur at a distinct labels. A D-label cannot carry two A or two B marks: exchange these two weight-one marks on their small shore with a D at another label, making a buffer. At a non-D-label neither mark count can exceed three, and both counts cannot be at least two: two exchanges with distinct D-labels would create a buffer. Thus D-labels have at most one mark of each type, while non-D-labels have p,q<=3 and min(p,q)<=1.

If there is a DC label, the first rule shows that every other D-label is unmarked. The second rule bounds every non-D-label by two marks. The chosen DC label has at most two marks. Hence

    2m <= 2+2(k-a) <= 2(k-1) <= 2m.

Equality forces a=2, m=k-1, and both mark types on the chosen DC label, with two marks at each of the k-2 non-D labels. But the third rule forbids *any* mark at these non-D labels. This contradicts k>=4. So no co-label is possible in a component without a buffer.

## 2. Two or more common twos: every C occupies a lone label

Continue in a component without a buffer (and hence without a co-label). Choose any C-bearing label. It is not a D-label. The fourth rule gives p,q<=1 at this C label. If it has a mark, the fifth rule (with any second D-label) forces every D-label to be unmarked. The sixth rule then bounds every other non-D-label by two marks. The chosen C label also has at most two. This would give 2m<=2(k-a)<=2k-4, contradicting m>=k-1. Thus all C labels are unmarked.

If a C label carries two C slots, the seventh rule forces every D-label to be unmarked, and the eighth forces every other non-D-label to carry at most two marks. This gives the same contradiction. Consequently each C-bearing label carries exactly one C and no other slots.

For later use the ninth rule bounds each D-label by one mark in total, and the tenth, together with the preceding non-D caps, bounds every non-D/non-C-label by three marks. Since there is at least one C label,

    2m <= a + 3(k-a-1) = 3k-3-2a.                    (1)

These inequalities concern an assignment in a hypothetical nonaligned component, not every assignment.

## 3. One common two: a co-label implies a pivot and alignment

Now a=1, k>=4. Visibility gives m>=2k-4, in particular m>k-1. If D,C are co-labelled at a marked label v, that label is a pivot. The final finite rule gives a swap of any opposite marks involving v while restoring D,C. A chosen pivot mark can mediate an opposite-mark swap between any other two labels in two such swaps, ending at v with its original type. Thus the marks can all be mirrored; the rest of the profile is fixed. Any assignment with a pivot aligns.

Suppose there is a co-label but no reachable pivot. Its row is unmarked. The three pivot-goal rules imply the following restrictions at every other label:

* A pure mark row has at most five marks; a mixed row has at most one of each mark type.
* If a pure row has at least three A marks, no different row can have two B marks. Indeed select three A and two B on the respective rows, along with the co-label. The symmetric statement holds for a pure row with at least three B marks.

If any row has at least three marks, it is pure, and the opposite stock is at most k-2 (zero at the co-label and the pure row, at most one at every other label). This contradicts m>=2k-4. Otherwise the total number of marks is at most 2(k-1), contradicting m>k-1. Thus any co-label reaches a pivot or already is a pivot. In a nonaligned component no co-label exists.

## 4. One common two: again every C occupies a lone label

Let the unique D label be distinct from the chosen C label; all C labels must be distinct from D by the previous paragraph. The fourth rule bounds p,q<=1 at the chosen C label.

If it carries both A and B, the rule C(1,0),D(0,1) and its mark-swap force the D label to be unmarked. The rules C(1,1),D(),E(p,3-p) bound all other labels by two marks. Then 2m<=2(k-1), a contradiction.

Suppose it has A but no B (the B-only case is symmetric). The rule C(1,0),D(0,1) excludes B at D. If D carries any A, the next rule excludes two B at every other label, so m<=k-2, a contradiction. If D is unmarked, the rules C(1,0),D(),E(0,3) and C(1,0),D(),E(1,1) imply that each of the other k-2 labels carries at most two B marks and cannot carry both types. The total B stock m>=2k-4 forces every one of these k-2 labels to carry exactly two B and no A. But the total A stock would then be one, impossible. Therefore every C label is unmarked.

If any C label carries at least two C slots, the seventh rule makes D unmarked and the eighth bounds every remaining label by two marks. This contradicts 2m>=4k-8>2(k-2). Hence every C label carries a single C and no other slots.

## 5. All-alphabet induction, including the boundary with only one common three

For k=4 the smallest visible mixed stocks with both common types are (m,a,b)=(3,2,1) when a>=2, and (4,1,1) when a=1. In either case all other such visible stocks dominate that base. The checker enumerates every labelled allocation of each base and every connected component of its literal two-shore graph. It verifies both complete visibility (all compositions appear on both shores) and that each x is in the same component as its opposite-shore copy. Exact counts:

| k | A,B,D,C stock | Literal allocations | Vertices (both shores) | Components |
|---|---|---:|---:|---:|
| 4 | (3,3,2,1) | 16,000 | 4,600 | 85 |
| 4 | (4,4,1,1) | 19,600 | 6,552 | 85 |

These are finite exact executable checks, not a Lean formalization of the bases. The balanced aligned base may be fixed as a subpairing of any larger stock and its right weights replaced by left weights while the omitted labels are fixed. It supplies diagonal slots of each of the four weight types, so the component-slot lemma diagonalizes the remaining pairs; visibility of the full stock gives F=G. This is the usual aligned-subpair replacement from the earlier manuscript. Alternatively, the base contains at least one reciprocal pair, and its replacement creates diagonal 1 and 4 slots that connect the two cross components, allowing all cross slots to be diagonalized.

Induct on k>=5. In a hypothetical nonaligned component, Sections 1–4 guarantee that every C occupies a lone label. Fix one such label and its sole C, and restrict all other slots to the remaining k-1 labels. Their stock is (m,m,a,b-1). The three visibility inequalities at k-1 hold: the first two have a smaller required bound with unchanged left-hand side, and the third decreases its left-hand side by exactly three and its required bound by three. If b-1>0, apply the induction hypothesis (k-1>=4). Its mirror equality on the restricted assignment gives the full mirror equality, contradiction.

If b=1, the residual pairing is the pure-common-two reciprocal 1/4 pairing. By Theorem 3 of [simple-swaps-four-agent39.md](simple-swaps-four-agent39.md), at k'=k-1>=4 it aligns at visibility except the four pairs

    (m,a)=(k'-1,k'-1),(k'-1,k'),(k',k'-1),(k'+1,k'-2).

The first two violate m>=k-1. If a=1, the last two are impossible because k'>=4. If a>=2, the last two are (k-1,k-2) and (k,k-3). In these cases (1) would give respectively 2k-2<=k+1 and 2k<=k+3, both impossible for k>=5. Thus the residual pairing aligns even when b=1, contradicting nonalignment of the original component. This completes the induction.

## Scope and reproducibility

This closes the remaining simple reciprocal 1/4 pairing with *both* common twos and threes, including sparse stocks where neither pure-common-two nor pure-common-three aligned subpair is visible. Together with the earlier exact pure cases, it completes this simple swap family for k>=4. The whole all-k weight-four shape classification still requires the other nonsimple component systems. This is a fixed-pairing theorem; do not infer shape reconstruction when another feasible coupling fails.

Reproduce the exact finite checks from the repository root:

    python3 problems/lehtonen-cs-reconstruction/sims/mixed14_certificate_agent39.py
    lean problems/lehtonen-cs-reconstruction/sims/Mixed14Agent39.lean

The local Lean certificates use only the core Lean 4.36.0-rc2 environment and ordinary kernel-checked decide. The global argument above is analytic and uses the existing pure-two theorem. The 33 paths, 59 moves, and two base graph checks passed locally. No claim of independent review or complete original-problem priority is made.
