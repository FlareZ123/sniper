# Reciprocal 1/4 with common threes at the exact visibility bound

Agent 39, 2026-12-11. Author-level analytic fixed-pairing companion; independent mathematical review and scoped external priority pending. No new original-problem count.

**Theorem.** On k labelled letters, k>=4, a pairing consisting of m reciprocal (1,4),(4,1) pairs and b>=1 common threes aligns if and only if

    m>=2(k-1),     m+3b>=3(k-1).

The theorem includes the case where the shape itself fails because of another pairing (for example b=m). Alignment here refers to this particular reciprocal pairing.

The two inequalities are exactly visibility of the source and target shape, and necessity follows from that. Write A=(1,4), B=(4,1), C=(3,3), and N=5m+3b. If functions F,G agree on paired literal assignments, we show that F is constant on each class of labelled contents with the same support and coordinate residues modulo three. Every edge preserves these invariants. Since every right content has a neighbor by visibility, F(z)=G(z) follows. This proves alignment without asserting that F is constant across different signatures.

## 1. Small alphabet bases

For 4<=k<=7, reduce by aligned subpair replacement to

    b0=min(b,ceil((k-1)/3)),
    m0=max(2(k-1),3(k-1)-3b0).

Both stocks are available. The subshape (m0,0,b0,m0) is visible, b0>=1 and b0<m0. None of the exclusions in the exact k=4,5,6,7 shape theorems applies (the exceptional k=4 common 3/4 single-swap shape has fourth stock one, whereas m0>=6). Thus the subpair aligns. It contains every weight type, so the component-margin subpair replacement lemma from the preceding proofs establishes alignment for the full visible shape. For the remainder assume k>=8. This proof will not require any further finite alphabet or stock cutoff.

## 2. Residual packing and the two transfers

For a content x put

    Q(x)=sum_i floor(x_i/4),  L=Q(x)-m,
    r_i=x_i mod 4.

Visibility implies L>=0 for every content. The residue deficit has the exact formula

    sum_i (3-r_i) = 3k-(m+3b)+4L <= 3+4L.             (1)

A transfer of mass t from q to a distinct p means a two-edge walk between left contents x and x+t(e_p-e_q). It is realized by reserving two bundles of equal right mass at p and q, packing the residual source shape, and exchanging those bundles. We use two transfers.

**Size nine:** reserve C at p and 3B at q, of left masses 3,12 and common right mass 3. Suppose x_p>=3,x_q>=12. After reservation the remaining fours can be placed exactly when

    L >= [r_p<3].                                      (2)

After placing them arbitrarily, the remaining lower weights are m ones and b-1 threes. They pack automatically: since m>=2(k-1), the sum of residual capacities modulo three is <=m (it is at most 2k and congruent to m modulo three). Then fill with the remaining threes and ones.

In fact every size-nine transfer at these thresholds is available. If (2) fails, L=0 and r_p<3. The desired content itself is visible; adding nine at p raises Q by two, and subtracting nine at q would lower Q by three if r_q=0. Thus r_q>=1. By (1) there is a third label t with residue three (at most three residues can be deficient, k>=8). Transfer nine q->t, possible by (2), and Q increases by one. Now t has at least twelve, and t->p is possible. The net transfer is q->p. The whole path preserves support and the residue signature.

**Size six:** reserve A at p and C+B at q, of left masses 1,7 and common right mass 4. Suppose x_p>=1,x_q>=7. The remaining m-1 fours can be placed exactly when

    L >= [r_p=0]+[r_q<3].                              (3)

The remaining lower weights are m-1 ones and b-1 threes. We record precisely when they could fail to pack.

If m>=2k-1, their visibility makes every placement of the fours work. Suppose instead m=2k-2; then 3b>=k-1 and b>=3. After the fours have been placed, the only bad case is every residual capacity being 2 modulo three: their residues sum at most 2k, are congruent to m-1=2k-3 modulo three, and can exceed the unit stock only at 2k. Let w be the capacities just after reserving the bundles, let d_i=floor(w_i/4), and let J=sum_i d_i-(m-1)>=0.

* If J=0, every residual capacity after placing the fours is a residue in {0,1,2,3}. If all are 2 modulo three, each equals two. Their total would be 2k, but it is m-1+3(b-1)=2k+3b-6, forcing b=2, impossible.
* If J>0 and at least two d_i are positive, choose any allocation of the m-1 fours. There are an occupied bin and a bin with slack at distinct labels: otherwise all occupied and slack bins would be a single label, and no second d_i could be positive. If the allocation is bad, move one four from the occupied to the slack bin. This changes their residual residues from two to one and zero. The resulting placement packs the lower weights.
* Thus a packing failure despite (3) requires a unique positive d_i, and every other w_i=2 (these other w_i are at most three). We call this the one-bin exceptional packing situation. No claim is made that every such situation fails.

## 3. A large reservoir always exists in each left component

Every left content is in a finite graph whose edges include the two-edge transfers just established. In the full graph of literal two-edge left-side moves choose a reachable content maximizing sum_i x_i^2. Let p be a largest coordinate, of size R. We show R>=27.

If any second coordinate q>=12, the size-nine transfer q->p increases the squared sum, contradicting maximality. Hence all nonreservoir counts are <=11. Suppose R<=26.

In the following argument a size-six transfer from q>=7 to a recipient p' >= q is allowed whenever (3) holds. Indeed the only potential extra packing failure requires a single positive four bin. That bin must be p', since its post-reservation capacity is >=6. All other residual capacities must then be two: the donor count is nine and all untouched counts are two. This would give

    x_p'=N-9-2(k-2)>=9k-16>=56,

using N>=11(k-1), contrary to R<=26. Thus there is no such packing failure in this range. Every available such transfer strictly increases the squared sum.

If L>=2, (3) always holds, so no nonreservoir count can be >=7. But N<=26+6(k-1)<11(k-1), contradiction.

If L=1 and r_p!=0, (3) holds for every donor >=7, same contradiction. If L=1 and r_p=0, R<=24, and no nonreservoir residue-three coordinate can be >=7. All residue-three nonreservoir counts are therefore three. By (1), the total deficit of the nonreservoir residues is at most seven minus three, i.e. four. Each nonreservoir count <=11 with residue r<3 is <=3+7(3-r), so their total is at most 3(k-1)+28. Thus N<=3k+49<11(k-1) for k>=8, contradiction.

If L=0 and r_p!=0, again any nonreservoir count >=7 of residue three would permit a size-six transfer, so (1) gives N<=26+3(k-1)+21=3k+44<11(k-1). If L=0 and r_p=0, (1) forces every other residue to be three. If two other counts are >=7, the size-six transfer from the smaller to the larger has both indicators in (3) zero and increases the squared sum. Otherwise at most one other count exceeds three, and it is <=11. Hence N<=26+11+3(k-2)=3k+31<11(k-1). All cases contradict the total mass bound.

Consequently every left component contains a content with a reservoir of size at least 27. This argument uses the actual finite graph, not an assumption that all requested six-transfers exist.

## 4. Repair every outward six-transfer from a large reservoir

Suppose q has x_q>=27 and p has x_p>=1. We prove that the size-six transfer q->p is always available as a walk. First repair any failure of (3) by preliminary size-nine transfers from q to third labels of residue three. Such a recipient has at least three. In such a move its residue changes from three to zero, the donor residue s changes to s-1 modulo four, and L increases by one if s>=1, stays unchanged if s=0.

If L=1 and both indicators in (3) are one, we have r_p=0 and s<3. There is a third label of residue three: total deficit <=7 and k>=8. Transfer nine to it. If s>=1 then L becomes two; if s=0 the donor residue becomes three and L stays one. In either case (3) now holds.

If L=0 and r_p=0, every other residue equals three. Transfer nine from q to two distinct third labels of residue three. The first increases L to one and the second to two, with donor residues two then one. Now (3) holds.

If L=0, r_p!=0 and s<3, use one third label of residue three (guaranteed by the deficit <=3). If s>=1 we gain one unit of L, otherwise the donor becomes residue three. Again (3) holds. These are all floor-capacity failures.

After one preparatory move the donor remains >=18; after two it remains >=9. Each relay now has >=12. In the one-relay case the donor still has positive four capacity after reserving seven; in the two-relay case both relays do. Thus there are at least two positive four bins after reservation, so the lower-weight packing argument in Section 2 applies as well. Perform the six-transfer, then undo the preliminary nine-transfers in reverse order. The reservoir has size at least 27-18-6=3 at the start of the undo; every relay donor has >=12. Hence the universal nine-transfer lemma guarantees all undo moves. Only the desired net transfer remains.

If (3) held originally but lower-weight packing failed, q is the unique positive four bin after reservation (because q>=27). Then p=3 and all untouched counts are two. The deficit in (1) is at least k-2>=6, so L>=1. First transfer nine q->p. Its new recipient residue is zero; if the donor residue was positive, L increases to >=2, and otherwise its new residue is three while L remains >=1. Thus (3) still holds. Both p and q now have positive four capacity after reservation, so pack and perform six q->p. Finally return nine p->q, allowed by the universal nine-transfer lemma. This realizes the desired transfer. If no packing failure occurred, use the direct transfer.

We have proved the large-reservoir outward transfer lemma in all cases. By reversibility of a walk on left contents, it also yields a six-transfer into an existing large reservoir from a donor >=7: apply the outward lemma at the desired resulting content, where the reservoir is six larger and the other count is still positive, and reverse that walk.

## 5. Canonicalization by residue

Starting at the large-reservoir content of Section 3, repeatedly transfer six into the reservoir from each other positive count >=7. All other positive coordinates become members of [1,6], and the reservoir has size

    R>=N-6(k-1)>=5(k-1)>=35.

To make the normal form independent of the starting content, choose a deterministic reservoir from the positive support. If this differs from the current reservoir and its count is one or two, first transfer six to it from the old reservoir. The new recipient is >=7. Repeatedly transfer nine from the old reservoir to the new one until the old count lies in [3,11], using the universal nine-transfer lemma. The sum of the two counts was initially >=36, so the new reservoir is >=25. If the old count is >=7, move six into the new reservoir by reversing the outward lemma at the desired content, whose new reservoir is >=31. Otherwise it already has size <=6 and the new reservoir is >=30. In either case all nonreservoir positive counts are now in [1,6], and the new reservoir is again >=35 by the total mass bound. The support-one case is already a single literal constant-label content.

For each nonreservoir count 4,5,6, first transfer nine from the reservoir to it. Then return twelve by two six-transfers into the reservoir. After the outward nine its size is >=26, and the proposed resulting reservoir for the first return is >=32, so both returns are justified by the reverse outward lemma. The donor count after each return remains positive (the net change to it is minus three). This changes the selected count to 1,2,3 respectively, preserving its residue modulo three. The reservoir grows by three net and the total bound remains true. Repeat for all such counts.

The resulting nonreservoir positive counts are precisely the least positive representatives of their residues modulo three; the chosen reservoir is determined by the total mass. Every move preserved the support and all residues, so the final content is determined solely by the initial signature. All such initial left contents have equal F values. As explained at the beginning, right visibility then gives alignment.

This completes the proof at every visible stock for k>=8, and the finite bases cover k=4..7. The theorem uses exact bundle packing, not numerical extrapolation. For general 1/4 with both common twos and threes it proves sufficiency whenever the visible full pairing contains a visible common-three-only reciprocal subpair. The remaining mixed-diagonal sparse cases and nonsimple component systems are separate obligations.
