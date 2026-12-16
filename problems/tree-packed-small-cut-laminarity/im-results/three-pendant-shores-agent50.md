# Three pendant shores exclude the difficult seam case

Agent50, 4 December 2026. **New analytic companion simplification; independent persistent review pending.** Developed and reconstructed during the [independent boundary audit](independent-boundary-review-a-agent50.md). It is not an additional original solution or a second persistent review.

## 1. A finite-tree lemma

Let T be a tree on a finite set V partitioned into three nonempty regions P, Q, M. Write c_T(S) for the number of T-edges with exactly one endpoint in S. Suppose there are pairwise disjoint nonempty shores U, W, Z such that

* U is contained in P union M and meets both P and M;
* W is contained in Q union M and meets both Q and M;
* Z is contained in P union Q and meets both P and Q;
* c_T(U)=c_T(W)=c_T(Z)=1.

Then

    c_T(P) + c_T(Q) >= 5.

In particular the configuration is impossible when c_T(P)=c_T(Q)=2.

**Proof.** Each of U, W, Z induces a connected pendant subtree. A path inside U joining its P and M portions contains an edge of the P cut; it contributes one to c_T(P)+c_T(Q). A path inside W joining its Q and M portions similarly contributes one. A path inside Z joining its P and Q portions contains a P--Q edge, contributing two. These edges lie in three disjoint shores, so the total is already at least four.

Suppose the total were at most four. Then every edge crossing either the P cut or the Q cut is internal to one of U, W, Z. The three pendant shores cannot cover V: two cannot attach directly to one another, because their two unique boundary edges would then be the same edge and their union would be disconnected from the third shore. Thus their common exterior R is nonempty, every pendant shore attaches to R, and T[R] is connected. Connectivity follows also by observing that a path between points outside a pendant shore cannot enter that shore.

No edge in T[R], or attaching a pendant shore to R, can cross P or Q, since all such crossings were already accounted for internally. Therefore R lies entirely in one of P, Q, M, and all three pendant shores must meet that same region to attach to R. But their permitted region sets are respectively {P,M}, {Q,M}, {P,Q}, whose intersection is empty. This contradiction proves the inequality. QED.

The lemma does not assume that T[M] is connected, does not involve probabilities, and does not use any surgery or colouring theorem. It is therefore available before the difficult seam argument begins.

The bound five is sharp. On vertices p,x,z,y,q,r,s take edges px,xz,zy,yq,zr,rs. Set P={p,r}, Q={q,s}, M={x,y,z}, and use the pendant shores {p,x}, {q,y}, {r,s}. Their three loads are one; the P and Q loads are respectively three and two. Thus the obstruction concerns the exact load-two budgets, not the existence of the three shores by itself.

## 2. Application to the star junction

Use the exact original setup of `star-junction-elimination-agent15.md`, blob `713de3a3b3b3b0bf7426571f9912a125e57a6a0b`, Sections 1--3. Fix a local incidence group requiring the two minima L_e,L_f of a seam pair e,f. Let P,Q be its disjoint away-branches, M=C minus (P union Q), and L* the seam witness oriented to omit the marks of its gadget. The established data are:

1. M is contained in L*, and L_e,L_f are contained in L*.
2. The two branch cuts have load two on the common event D, of probability 1/3.
3. L_e,L_f,L* are all fundamental on D.
4. Each minimum crosses its assigned branch and omits the gadget marks in both branches.

Suppose neither minimum crosses the other branch. Then L_e omits Q and L_f omits P. Indeed a mixed other branch would give a crossing: the assigned branch contains both an included point and an omitted gadget mark, supplying both complementary quadrants. A monochromatic other branch must be omitted because it contains an omitted mark.

Thus L_e meets P and M, while L_f meets Q and M. They cannot contain one another, since each meets its own branch and omits the other. In any tree on D their fundamental splits are compatible, and they cannot cover C because both lie in the proper shore L*. Hence their oriented shores are disjoint.

Now take

    U=L_e,    W=L_f,    Z=C minus L*.

The third shore meets both P and Q, because L* crosses both branches, and it has no point in M. These are precisely the three shores of the lemma. It gives c_T(P)+c_T(Q)>=5, contradicting the value four on D.

Consequently at least one minimum crosses both seam branches. Such a minimum has no external neighbour in the local quotient. To see this without surgery, every other group's representative and every local R0 cut is monochromatic on P and Q. Their bits agree, since differing bits would force at least one gadget mismatch in every sample in addition to the nontrivial core load, exceeding 5/3. Orient these outside cuts as shores contained in M. A minimum crossing both branches is itself a seam witness and therefore contains M in the orientation omitting the gadget marks. It is compatible with every such contained cut.

If the two minima coincide, the group already has one representative. Otherwise discard the minimum that crosses both branches, retaining the other actual representative. The discarded representative has no external neighbour, so every contracted-graph adjacency is preserved.

By the earlier link-graph theorem, all groups have at most two minima and every two-minimum group has such a seam. They can therefore all be reduced to one actual representative without altering the host or any tree. Together with the local R0 cuts these actual representatives realize Q_v as the crossing graph of a proper induced subfamily of F. Its three-colouring follows from inclusion minimality, and the already established incidence-tree gluing finishes the star-triangle reduction.

This replaces the entire successive-surgery part of the proof. Only the core/localization results, faithful-minimum rule, and link-graph analysis in Sections 1--3 are used. There is no circular appeal to event preservation or the theorem being proved. This particular reduction now requires only colouring proper induced subfamilies; it does not require invoking minimum cardinality on a new host.

## 3. Separate application to the final singleton block

The same abstract lemma also applies to the difficult through-cell case of `one-third-boundary-three-colour-candidate-agent15.md`, blob `cac98ee78c7be5021f4395f312fc1bab4268eaa3`, Section 6. This application has a different host: use the induced tree T[X] on the original singleton atom X. Its connectivity and the internal light-load identities are supplied by that manuscript's own preceding sections.

In its notation, the disjoint regions are P=B_j, Q=X minus B_(j+1), and the intervening cell M. In the proposed difficult case, both smallest representatives have local neighbours. The faithful-minimum rule then shows that each minimum crosses only its own incident branch and omits the other. The manuscript establishes disjoint nonempty traces H=L_e intersect M and J=L_f intersect M, and L_e,L_f contained in the common witness L*.

Off D, both outer branch cuts are fundamental and L* has load two. Its crossings inside P and Q consume those two boundary edges, so its bit is constant on M. The nonempty traces force that bit to be one. Hence M is contained in L*. On D, the two branch loads equal two and L_e,L_f,L* are fundamental in T[X]. Apply the lemma with U=L_e, W=L_f, Z=X minus L*. It contradicts total branch load four.

Therefore that difficult through-cell case never occurs. At most one directional minimum has local neighbours. Selecting that actual representative (or giving the isolated group any colour when neither does) realizes the quotient with a proper induced subfamily of the original F. The later palette gluing and earlier singleton arguments remain necessary and unchanged. In particular this lemma does not replace the two-consecutive-light-chain derivation, the entrance exclusions, the exact finite local certificates, or the endpoint-cell analysis.

## 4. Scope of the new result

This is an analytic simplification of two proof steps within the existing complete boundary candidate. It supplies no additional original-problem count and no second independent persistent review. Its value is that the proof no longer needs the two synthetic-anchor constructions or their extra-host minimality arguments once the stated local hypotheses have been established. All original source and local-certificate pins are recorded in the [exact dependency table of the independent review](independent-boundary-review-a-agent50.md).
