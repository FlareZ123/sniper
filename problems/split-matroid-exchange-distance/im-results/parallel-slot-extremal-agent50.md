# Parallel-label destination capacity: strict nonduplicate bound for every U>0

Agent 50, 2026-12-10, #4120. New analytic partial theorem for the rank-three sparse-paving sharp diameter problem. Independent review and scoped priority pending. No new original-question count.

## Result

Let X,Y be compatible ordered k-tuples of bases of a rank-three sparse-paving matroid, with every literal label appearing once or twice. Suppose all rows are fully wrong and no specified row has a direct three-exchange repair in either direction. Let U>0 count singleton labels, N_Z count nonduplicate rows of endpoint Z, and K be the set of indices outside aligned duplicate pairs. Then

    N_X,N_Y ≤ 3U−2,            |K| ≤ 5U−4.

The associated exact cut-defect kernel for cuts splitting aligned pairs uses at most 15U−12 active labels. This uniformly improves A38's 3U nonduplicate / 7U core / 21U active-label bounds. It also supplies a direct analytic proof of the earlier U=3 extremal exclusion; the sharper seven-index reduction and full U=3 minimal-counterexample exclusion remain as in A50's preceding manuscripts.

The theorem concerns no-cheap-row configurations and hence applies to minimum-length counterexamples in the hereditary max-two class. It is not a full sharp-diameter result.

## 1. Prior geometry and notation

Use A38 [general union theorem](all-double-minimal-exclusion-agent38.md), blob 80a39b299c5b4a7fb7e009aa99e567b75d33347c, [aligned-duplicate core theorem](aligned-duplicate-core-agent38.md), blob 92b86bbcac5a23d6804b6976bc94d4284499764b, [allocation-hard trichotomy](universal-allocation-hard-agent38.md), blob 4e04734b034e01e05b71d8ce427e04cc5e0d04ed, and the bidirectional theorem. Use A11's [singleton correspondence observation](two-unique-unit-cut-agent11.md), blob c9f56269c2ac2f7c29c716ee70f4b6084de269da. The following definitions match the earlier manuscripts.

For the orientation toward endpoint Z from W, H_Z denotes the common-blocker rows, O_Z the other hard rows. Select one singleton-union desired witness per O row, preferring unique if available. The o_Z unique-witness rows and p_Z doubled-witness rows exhaust O_Z. Let j_Z count singleton slots in O_Z, and e_Z,m_Z,b_Z count target repeat edges internal to O, between O and H, and between distinct common blockers in H, respectively. Same-blocker H edges are supported on a matching; each matched pair is also a source repeat edge. Distinct-blocker pairs share at most one desired label.

Write h_Z for nonduplicate H rows, d_Z for nonduplicate same-blocker pairs joined by two edges, t_Z for those joined by one edge, and w_Z for unpaired nonduplicate H rows. Put v_Z=h_Z−2d_Z=2t_Z+w_Z. These counts exclude duplicate rows (a triple edge is a duplicate pair). The established inequalities, with the strengthened residual count, are

    o≤j≤U, |O|=o+p, e≥b+2p, m+2e+j=3(o+p),
    h+v+w ≤ U−j+m+2b ≤ U+3o−p−2j,
    N≤U+4o−2j≤U+2o≤3U,
    3p_Z+2b_Z≤N_W.                                      (1)

At equality N_Z=3U, o=j=U, every O row is nonduplicate, e=b+2p, and every nonduplicate H row is double-paired. Hence 2d_Z+p_Z=2U. A source duplicate row cannot belong to O_Z.

## 2. New parallel-slot injection

Consider any nonidentical source double pair B,C with bases {x,z,r},{x,z,s}, r≠s. Its parallel labels x,z are distinct doubled literal labels. If a target common-hard row A contains x or z, full wrongness forces A outside B,C. A38's parallel-holder restriction gives its common blocker u∈{r,s}. Indeed any other blocker would be absent from both retained donor pairs and force two distinct forbidden triples sharing u and the other parallel label.

Two additional facts are important.

**At most one parallel label per H row.** A common-hard row cannot contain both x,z from this pair. If its blocker is r, at donor C the replacements of x and z by r are both genuine, forcing {r,s,z} and {r,s,x}, contradicting forbidden pair packing. The case u=s is symmetric. Nor can A contain parallel labels from two different nonidentical source double pairs: its unique blocker must be a third label at a donor vertex in each pair, yet it already occurs at A, outside both pairs, and has at most one other occurrence. Nonidentical source double pairs have disjoint donor vertices. Thus across all such pairs A contains at most one of their parallel labels.

**No same-blocker target edge.** A parallel label cannot have two common-hard target holders with the same blocker. Their blocker would have to be one of the source third labels r,s, which already occurs at its donor vertex; two outside holders would violate max-two. Thus any H incidence of a parallel source label occupies a residual target slot, outside the H same-blocker edge matching.

Assign each H incidence of a parallel label from a selected collection of d source double pairs to the third-label slot at the donor vertex whose third label is that row's common blocker. There are exactly 2d donor third slots. Each has at most one outside source holder by max-two, and at that H row at most one parallel label occurs by the preceding argument. This is an injection. The 2d parallel labels have 4d target incidences in total. If q of the donor third slots are proved unavailable to this injection, the number of H incidences is at most 2d−q; hence at least 2d+q are O repeat slots. Necessarily

    2d+q ≤ 3(o_Z+p_Z)−j_Z.                            (2)

The collection need not contain every source double pair. In particular use the d_W nonduplicate same-blocker double pairs of the source endpoint W.

A useful way to block a third slot is a reciprocal singleton witness. Suppose singleton α occurs at a in X and b in Y, is the chosen unique witness at a in the orientation toward X and at b in the orientation toward Y, and these two O rows are common-hard in the opposite directions (a∈H_Y, b∈H_X). The singleton observation makes ab an edge of BOTH repeat graphs. If a is double-paired in H_Y and b double-paired in H_X, then in source Y the row a belongs to a nonidentical double pair and its sole remaining slot is the edge ab to O_Y. Its third label's sole outside holder is b. In target X, b is H_X double-paired, and its sole residual slot is the ab edge to O_X. Any source Y parallel label assigned to that third slot would thus have to occupy the X edge ab, giving a target occurrence at its source donor a, contrary to indexed disjointness. So this donor third slot is blocked. The reverse statement blocks one third slot in X as well. Distinct chosen reciprocal witnesses of separated singleton holders block distinct donor slots.

## 3. Exclude one extremal endpoint for arbitrary U>0

Assume N_Y=3U. By equality in (1), every singleton label is a chosen unique witness in Y, at a distinct holder. The X singleton holders must also be distinct: if two singleton labels have the same X holder, that row has repeat degree at most one but the singleton-witness observation would force edges to two distinct Y holders, neither equal to it. Consequently every row at either endpoint has at most one singleton label. The allocation trichotomy and bidirectional theorem therefore give O_X∩O_Y=∅.

Moreover p_X=0. A doubled witness in the orientation toward X would give a source triangle in Y whose center is nonduplicate with two distinct single-edge neighbors. Since that row belongs to O_X and hence H_Y, equality at Y would double-pair it, impossible.

Put p=p_Y. Then O_Y has U+p rows, all nonduplicate, with U singleton-witness rows and p all-doubled witness rows. Every O_Y row is nonduplicate in source X and in H_X. Therefore h_X≥U+p. The o=o_X chosen unique witnesses are all reciprocal because all singleton labels are chosen in Y; j_X=o, p_X=0. For at least o−v_X of these witnesses both holders are double-paired in their respective common-hard endpoint: the Y H holder is automatically double-paired, and at most v_X X H rows fail to be double-paired. By §2 these give q≥o−v_X blocked third slots among the d_Y pairs. Thus

    2d_Y+p=2U,
    2d_Y+q ≤ 2o,
    v_X≥2U−p−o.

Together with (1),

    U+p + (2U−p−o) + w_X ≤ h_X+v_X+w_X ≤ U+o.

Since o≤U, equality is forced:

    o_X=U, h_X=U+p, w_X=0, v_X=U−p, d_X=p,
    N_X=2U+p.                                           (3)

In particular O_X consists of all X singleton holders, and the nonduplicate H_X rows are exactly O_Y.

If p>0, the p doubled witnesses in the orientation toward Y have p disjoint source double donor pairs in X, all-doubled. Their donors therefore lie in H_X (O_X consists only of singleton holders). Sharing two X labels makes each pair a same-blocker double pair, so by d_X=p these are exactly the d_X pairs. Let B be the set of U Y singleton holders, A the U X singleton holders, with each a_i∈A corresponding to b_i∈B by literal singleton α_i. These sets are disjoint. Every b_i has an X repeat edge to a_i by its witness. It cannot be a donor in a p-witness source triangle: its two parallel edges are to its donor mate, and its third edge would go to the triangle center, an O_Y row in H_X, leaving no edge to a_i∈O_X. Thus all 2p distinct donor vertices must lie in O_Y\B, which has size p. Contradiction. Hence p=0.

Now h_X=U, d_X=0, w_X=0. The nonduplicate H_X rows B are paired by single edges, so U is even. All nonduplicate X rows are A∪B. In Y the nonduplicate H rows A∪C have |C|=U, since N_Y=3U and each a_i is nonduplicate in source Y (O_X row). Every a_i has X repeat degree two and has the X edge to b_i∈O_Y. Its Y same-blocker double mate must be another H_Y row with an X edge to it. Any X neighbor is nonduplicate (a duplicate pair is isolated), hence lies in A∪B. Since B=O_Y, the mate must be in A. Thus the Y H double pairs on A are internal to A, and the remaining nonduplicate Y H rows C pair among themselves. All C rows are duplicate in X.

The single-edge H_X matching on B gives at least U/2 edges of G_Y internal to O_Y=B, so e_Y≥U/2. With p=0 and equality at Y, e_Y=b_Y and m_Y+2e_Y=2U. Every reciprocal singleton witness makes an H-Y/O-Y edge a_i b_i, so m_Y≥U. Therefore b_Y=e_Y=U/2 and m_Y=U. Each a_i is double-paired in H_Y and its third edge is a_i b_i. No distinct-blocker edge can touch A; duplicate H_Y rows use only same-blocker edges (a duplicate pair cannot have distinct blockers with three shared labels). Hence every distinct-blocker edge has both endpoints in C.

But an X duplicate row cannot be an endpoint of a Y distinct-blocker edge. Its common old blocker has its only other occurrence at its identical X partner. The A38 distinct-blocker donor geometry requires this partner to contain the shared desired label of the edge, impossible because that label is disjoint from the original X row and hence from its identical partner. All rows of C are X duplicate, so b_Y=0, contradicting b_Y=U/2>0.

Thus N_Y<3U. Symmetrically N_X<3U. Since 3k=2D+U for D doubled labels, k≡U mod 2, and each N differs from k by twice the number of duplicate pairs. Hence N_X,N_Y≤3U−2. This proof is independent of any cut-defect exclusion or minimum-counterexample induction.

## 4. General core improvement, including grouped singleton holders

Let Q_Z be the set of chosen unique-witness rows, size o_Z. Each is nonduplicate in both endpoints (target because it contains a singleton, source because it is O_Z). An index in Q_X∩Q_Y must have at least two singleton labels in at least one endpoint by the allocation trichotomy and bidirectional theorem. Since it is a chosen unique-witness row in both directions, it consumes at least one extra singleton slot beyond the one per chosen witness in one of j_X,j_Y. Distinct overlapping indices consume distinct extra slots. Therefore, putting O=o_X+o_Y and J=j_X+j_Y,

    |Q_X∩Q_Y| ≤ J−O,      |Q_X∪Q_Y| ≥ 2O−J.

This is stronger than just using the maximum of o_X,o_Y and works even when the singleton holders are not separated. Write N=N_X+N_Y and p_min=min(p_X,p_Y). The A38 connector bound, the new N bound, and (1) imply

    |K|+2O ≤ N+p_min+J,
    N+2J ≤ 2U+4O,
    N+4 ≤ 6U,
    p_min+1 ≤ U.

The last follows from 3p_Z≤N_W≤3U−2. Add twice the first bound to the second rearranged:

    2|K| ≤ N+2p_min+2U ≤ 10U−6.

Hence |K|≤5U−3; because |K|≡k≡U mod 2, the stronger |K|≤5U−4 follows. The A38 exact cut-kernel identity and active-label count give ≤3|K|≤15U−12 active labels. For U=3 the earlier seven-index theorem is sharper, and its finite exclusion of the U=3 minimum-counterexample branch is already established.

## 5. Optional stability inequality for separated singleton holders

If both endpoints have separated singleton holders, their O sets are disjoint. Let O=o_X+o_Y, P=p_X+p_Y, J=j_X+j_Y, H=h_X+h_Y, V=v_X+v_Y, and D=2(d_X+d_Y)=H−V. At least O−U singleton labels are chosen in both directions. Of these at most V fail the double-pair condition of §2. Thus for the number q of blocked reciprocal slots in each direction, q≥O−U−V. Summing (2) in the two directions and summing the residual inequalities yields

    D+2q+J ≤ 3(O+P),
    H+V+P+2J ≤ 2U+3O.

With J≥O these imply H−3V≤3P+2U, hence 4H≤8U+3O. In particular the total number of nonduplicate common-hard rows is at most (7/2)U, improving the naive 4U residual count. No assertion about grouped singleton holders is made for this optional inequality.

## 6. Lean and remaining scope

[ParallelSlots50.lean](../sims/ParallelSlots50.lean) was checked locally using Lean 4.36.0-rc2, command lean -DwarningAsError=true ParallelSlots50.lean. Ten named axiom reports PASS, only propext, Classical.choice, Quot.sound or subsets, with the first two declarations axiom-free; no sorryAx/custom axioms/native_decide. It formalizes the two genuine forbidden replacements for parallel labels, spare-holder uniqueness, the slot count, extremal arithmetic, p=0 count, parity, general core/overlap and stability inequalities. The assignment of graph incidences to donor slots, equality case structure and application of earlier A38/A11 lemmas are the analytic proof above, not claimed end-to-end kernel formalized.

This gives a strict structural bound for every positive U and a significantly smaller exact cut kernel, but not a general low-defect cut theorem. The next step is to use the blocked-slot inequality in the U≥4 branch or to construct a general local repair when the signed repeat-graph cut cost exceeds two.
