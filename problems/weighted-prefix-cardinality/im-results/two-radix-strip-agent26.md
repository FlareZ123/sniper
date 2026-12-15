# Two-radix strip theorem for saturated UD bayonet heads

Agent 26, 2026-12-15. **Author-level analytic theorem, independent review and external priority pending.** Extends [the second-strip theorem](second-strip-agent26.md) and A52's first-strip bound. It is not a solution of the original unrestricted problem.

## Theorem

Use the notation of the second-strip theorem: the dictionary contains b, m>0 is the first missing exponent sum, n_s counts words of sum s, A and B are the low left and right axes, with 1 in A after reversal. Let d be the smallest positive element of B (if B={0}, use the one-axis result through m). Otherwise define q to be the least positive integer with qd not in B, and w=qd. Then

    sum_{s=m}^{m+k-1} n_s <= k    for 1 <= k <= min(w,m).

Here q>=2. Thus the controlling width is the product of the first two radices, not twice the first radix. If the low head is rectangular (A=[0,d-1], B={0,d,...,floor((m-1)/d)d}), the bound holds throughout the first m shifted levels, regardless of d.

For the three singleton-b rank-four critical tails of A121, each tail from m through N contains L+4 words, where L=N-m. Consequently L>=min(w,m). In the unbounded relative-gap region m>L, every surviving tiling must have d*q<=L. For rectangular low heads this region is excluded entirely. Combining with [the relative-hole theorem](relative-hole-charge-agent26.md), L>=9 as well. This does not settle m<=L, or the remaining deeper alternating low heads, or bb D-loop.

The rank-two reserve consequences of the earlier theorem likewise replace D=min(2d,m) by D=min(w,m): if D>=16 and c_2<=1, A52's three-single reserve and freeze give rank-two exact weighted prefix replacement for arbitrary tail. The double-chain condition is l=D-tau>=8 and 7+(l-2)(l-1)/2 >= (7/2)tau+(11/2)(l+1), in the notation of the second-strip theorem. In particular D>=42 and tau<=D/2 suffice. These are inherited scalar lemmas, not independent proofs of those lemmas.

## 1. Two-scale structure and represented charges

Let S consist of the positive vertices reachable from 0 in the absolute-difference graph, S0=S union {0}. For any two different code pairs, a left difference in S0 forces their right difference into S. Positive A-A differences are outside S and positive B-B differences are in S. Every sum below m has its unique representation by A+B, and every low product (a,b) with a+b<m is mandatory, by A136 as recalled in the earlier note.

The first-radix block lemma gives B in the multiples of d and A in full d-blocks (possibly one final partial block). The set of starts of A blocks, divided by d, and B/d have unique representations and cover the entire range through floor((m-1)/d). Their first positive entries on the B side are 1,...,q-1, and the first on the A side, if the range reaches it, is q. Applying the same block lemma with axes exchanged gives:

* A block starts are multiples of w; each is a full d-block, except for a possible last truncated d-block.
* B is a union of clusters of q consecutive d-multiples starting at multiples of w, except for a possible final truncated cluster.

The two partial types are mutually exclusive: their only possible start is the last w-block and this start cannot belong to both axes. If w>=m the axes are precisely the initial rectangular ones, and A+B=[0,w-1]. If w<m, every low pair (v,kd) with 0<=v<d, 0<=k<q is mandatory.

Fix 0<=L<min(w,m) and V=m+L. A small exponent t<=L has unique low decomposition t=kd+v, k<q, v<d. Call an exponent represented when it belongs to A+B. The represented-coordinate injection of the second-strip theorem does not depend on the cutoff: for a tail word with both coordinates represented, write (i,j)=(a+u,b+v), a,v in A, u,b in B. Its crossed sum a+b is >=m (otherwise (a,b) is a mandatory conflicting low pair), and distinct words cannot share this sum since the left difference would be in S0 and the right difference outside S. There is at most one such word for each represented slot in [m,V].

As V<2m, all other words have precisely one unrepresented high coordinate H>=m and low coordinate kd+v. Denote the forms X=(H,kd+v) and Y=(kd+v,H). It remains to charge these against the unrepresented slots.

Two elementary facts will be used repeatedly. Among X words whose H share a residue mod d in an interval of width <w, the quotients k are distinct: a repeated k gives left difference a multiple of d of magnitude at most (q-1)d, hence in S0, and right difference <d outside S. Among Y words in a high interval of width <d, the low residues v are distinct for the symmetric reason (their low quotient differences are multiples in S0). Moreover a Y of high coordinate K forces K-ld into S if (v,ld) is mandatory, because its left difference from that pair is kd in S0. An X with quotient k forces H-a outside S if (a,kd) is mandatory, for 0<=a<d. Thus if H-(K-ld) belongs to [0,d-1] and both low comparisons are legal, X and Y conflict.

## 2. Final unrepresented interval

First suppose the unrepresented slots form a contiguous final interval [U,V], with U>=m. Write V-U=sd+eta, 0<=eta<d, s<q. Split its slots into full d-blocks indexed j=0,...,s-1, and final block s with residues 0,...,eta relative to U. X or Y in block j of residue h has small coordinate at most (s-j)d+eta-h.

### Complete comparison rectangle

If m>=(s+1)d, every (a,kd) needed with k<=s, a<d is mandatory. Let a Y be in block p at residue z, and an X in block j<=p at residue h. For h>=z choose l=p-j; for h<z choose l=p-j+1. The preceding comparison gives a conflict except possibly j=0,p=s,h<z (when l=s+1 is unavailable). Therefore if the highest Y block is p<s, every X lies in blocks j>p. For each residue, the distinct X quotients satisfy j+k<=s, with strict inequality if h>eta, so the X count is at most the number of slots in blocks >p of that residue. Y counts use at most d in each earlier block. If the highest Y block is s and an earlier Y exists, no X is possible. If Ys occur only in s, any X is in block 0 with residue h smaller than the minimum final Y residue z0. The residue capacity bounds these Xs by slots of residues h<z0; the final Ys have distinct low residues <=eta-z0 and fit the remaining eta-z0+1 final slots. With no Y the residue capacity alone suffices. This also covers s=0.

### Incomplete comparison rectangle

The only other possibility is w>=m=(q-1)d+r with 1<=r<d and s=q-1. Indeed when w<m all initial comparisons are mandatory, and when s<q-1 they are mandatory even in the last partial rectangle. Here U>=w since A+B=[0,w-1]. Thus sd+eta=V-U<2m-w=sd+2r-d, so eta<2r-d<r. Comparisons with quotient l<s are always mandatory; with l=s they are mandatory exactly for low residue <r. Call a Y good if v<r, bad otherwise. Every final-block Y is good.

The following ordering consequences follow directly from the comparison rule:

1. X in block j>=1 conflicts with Y in any block p>=j, using l=p-j or p-j+1. The only possible use of l=s is p=s,j=1,h<z, and that Y is good; the X quotient is <s.
2. X in block j=p+1 has h>=z for every Y in block p, since otherwise H-K=d+h-z lies in [1,d-1], and the comparison with l=0 is legal.
3. X in block 0 has h<z for every Y (otherwise use l=p); if its quotient equals s, then h<=eta<r, so the low comparison remains legal.
4. X in block 0 with quotient k<s is forbidden by any Y in p<=s-2, or any good Y in p=s-1: for h<z use l=p+1, and for h>=z apply (3).

We count the remaining possibilities. With no Y use the residue capacity. If the highest Y block is s, all Xs are in block 0 with h<z0, where z0 is the minimum final Y residue. If any earlier Y is in p<=s-2 or is good in p=s-1, only Xs with quotient s survive; at most one at each h<z0, charged to final slots. The final Ys fit the other final slots, and earlier Ys fit their own blocks. Otherwise any earlier Ys are bad in block s-1, at most d-r by their distinct low residues. For each h<z0 there are at most s+1 Xs, chargeable to the s-1 blocks 0,...,s-2, one slot in s-1 and one in s (h<z0<=eta). The possible X charge to block s-1 is at most z0<r, so its bad Ys fit too. This includes no earlier Ys.

If highest Y block p<s, first suppose a Y occurs in p'<=s-2 or a good Y occurs in p=s-1. Then Xs in block 0 have quotient s only. All other Xs lie in blocks >p. At any residue having a quotient-s X in block 0, rule (3) and (2) forbid X in block p+1. The distinct quotients of the others then satisfy k<=s-p-2. Together with the one quotient-s X these fit the slots above p at that residue (h<=eta for the quotient-s X). Other residues have the usual X capacity above p. All Ys fit blocks <=p.

The remaining case is that all Ys are bad in p=s-1. The cutoff forces z+v<=d+eta, hence z<=d+eta-r<r. Xs in block 0 have h<z0<r, where z0 is minimum Y residue; any other X is in block s, with h>=the maximum Y residue. For h<z0 charge the block-0 Xs (distinct quotients) to blocks 0,...,s-2, the final slot if present at h, and at most one slot in s-1. Their charge to s-1 is less than r, and the bad Ys number at most d-r. Upper Xs use disjoint final residues. Thus all cases fit exactly in [U,V].

## 3. Global slot patterns at scale w

For w>=m only the final-interval case arises. Otherwise w<m, the complete initial rectangle is mandatory. Write m=Q+r_w with Q a multiple of w and 0<=r_w<w. Since L<w, [m,V] intersects at most two w-blocks.

If both axis block types are complete, A+B consists of complete w-blocks. When r_w>0 the first block is represented since its low prefix before m is covered; when r_w=0 only one block intersects the interval. All unrepresented slots, if any, form a final interval.

### Partial B cluster

Suppose the partial B cluster starts at Q and contains j0<q multiples of d, where j0=ceil(r_w/d). All A blocks are full. The block at Q has exactly its prefix of length j0*d represented. The block at Q+w has the same represented prefix, using the full A block at w (which exists since Q>=2w). Uniqueness of A+B rules out other block-start representations. Since V<m+w<=Q+w+j0*d, only the unrepresented suffix I of the block at Q can occur. If it is final, Section 2 applies.

Otherwise I consists of q-j0 full d-blocks followed by represented slots. Every X high H in I, with low quotient k, has H+kd in I as well. To prove this, if H+kd crosses Q+w, write H=Q+jd+h, j>=j0, h<d. Then H+kd=a+b where a=w+h is in A and b=Q+(j+k-q)d is in B, since H+kd<=V in the next represented prefix. The mandatory pair (a,kd) (its sum <=2w-1<m) has left difference H-a=b-kd in S0 and right difference v outside S, a contradiction. Thus the X shift remains within I. Number the d-blocks in I. Any X in a block <= a Y block conflicts by the comparison rule: the needed shift quotient is at most q-j0<=q-1. Hence if highest Y block is p, Xs can only occur above p and, by the distinct quotient bound and their shifts remaining in I, fit those slots per residue. Ys fit the earlier blocks. Without Ys just use the shift and residue bound.

### Partial A block

Suppose the partial A block starts at Q, so m=Q+r with 1<=r<d and Q>=w. All B clusters are full. In the block at Q, the represented slots are exactly residues 0,...,r-1 in each of its q d-subblocks, via the partial A block and the initial B cluster. Uniqueness of block-start representation gives no other slots. If the next w-block is reached its intersected prefix ends at residue t<r, and is either entirely represented or entirely unrepresented. This is because a representation at its start contributes a full block or at least the partial prefix of length r.

For X with high H in the first block, the shift H+kd<=V remains among its unrepresented residues h>=r: it cannot cross into the next prefix of residues <r. Thus Xs fit the first-block unrepresented slots per residue; X in next unrepresented prefix has quotient 0.

A Y in subblock j<q-1 of the first block, at high K=Q+jd+h with h>=r, conflicts with the mandatory pair (v,(j+1)d): the left difference is kd in S0 and right difference Q-(d-h) is outside S, since Q and d-h belong to A. Ys are therefore confined to the last subblock or next unrepresented prefix.

If the next block is reached and represented, choose its block-start decomposition Q+w=a+b. Necessarily a>=2w: a=0 makes b>=m, and a=w gives b=Q, impossible because Q belongs to A. Thus b<=Q-w and (v,b) is mandatory. For a Y in the last first-block subblock, K=Q+w-z, 1<=z<=d-r, the right difference K-b=a-z is outside S (a,z in A). This excludes all Ys; the X count suffices.

Otherwise the next block is absent or unrepresented. If a last-subblock Y exists, let z0>=r be the minimum high residue of such Ys relative to its d-subblock. By the comparison rule with p=q-1, X in the first block can occur only in subblock 0 with residue h<z0 (the necessary shift in every other case is <=q-1). X in the next prefix conflicts with a last-subblock Y, since their high difference is positive and <d. Hence the Xs fit first-block slots of residues below z0. The Ys have high coordinates in a contiguous interval starting at the earliest last-subblock Y and extending to V, of width <d (the next prefix ends at t<r<=z0). Their small coordinates have distinct residues v and are <=V-K_min, so they fit the last suffix at residues >=z0 and the next prefix, all disjoint from the X charges. If no last-subblock Y exists, the only Ys are in the next prefix, whose residues <r are disjoint from those used by first-block Xs. The next-prefix Xs and Ys satisfy the width-<d order count of Section 2. If V stops before the last subblock, all Ys are absent. This exhausts the partial-A case.

All unrepresented-coordinate words thus fit the unrepresented slots in [m,V]. Together with the represented injection this gives at most L+1 words, as required.

## 4. Finite corroboration and limitations

The diagnostic [two_radix_strip26.py](../sims/two_radix_strip26.py) calls the previous exact Boolean difference-cut solver, only for **new** cutoffs 2d<=L<min(w,m). It exhausts the low axis tilings at each tested m. Local run through m=9: 32 new UNSAT cases. At m=10 the rectangular case d=2,L=9 returned UNKNOWN at 15 seconds; it is not counted. The analytic proof does not depend on the finite solver. Replay from the repository root with `python3 problems/weighted-prefix-cardinality/sims/two_radix_strip26.py 9 15000`.

This proof and its new consequences are author-level, not independently accepted or Lean-kernel-formalized. The next alternating block width, or a more global argument beyond L>=min(w,m), remains a distinct question. In particular the theorem does not imply the generally false unrestricted cumulative triangle claim.
