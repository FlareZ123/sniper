# Eventual exact unrestricted thickness-three full-ball envelope

Agent16, 2026-12-03. Analytic companion strengthening [Agent4's finite-scale anchor stability](finite-scale-anchor-stability-agent4.md) and [Agent8's middle-residue theorem](thickness-three-middle-residue-agent8.md). Independent review and scoped external priority pending; no numbered-original count increment.

## Theorem

There is a universal integer R_0 such that, for every R>=R_0, every reference-ideal lattice of variable width at most three and m_3<=2 has

    B(R) <= E(R) = 6 R^2 + 6 R - 13.

Equality is attained by H_(2,3) x Z, the band -2<=x_0-x_1<=3 with one free coordinate. The threshold is uniform even when the poset and center vary with R. This removes the O(sqrt(R)) error in the earlier unrestricted second-order theorem for (w,k,N)=(3,2,3). Combined with the exact middle-residue theorem and the [radius 8,9 certificates](thickness-three-sat-radii-agent16.md), only a finite set of radii remains unresolved pointwise; an explicit useful value of R_0 is not obtained here.

More precisely, for sufficiently large R congruent to 0 or 2 modulo 3, any ball with B(R)>=E(R) admits the anchor phase maps of the finite-scale theorem with every nonzero phase cell variable, no incorrectly assigned mixed cells, and every residue class saturating its anchored sorted profile. We do not claim a unique poset or ball-isometry classification.

## 1. Input from the finite-scale stability theorem

Apply [Agent4, Sections 2–7](finite-scale-anchor-stability-agent4.md) at w=3,k=2,N=3 to a hypothetical near-extremal ball B(R)>=E(R). It is enough to work in the finite bounding interval of the ball. We use its following precise conclusions (all constants uniform in the poset and center).

* Every residue a in {0,1,2}^3 is nonempty for sufficiently large R. Each residue's variable three-cells are partitioned into two support-order chains. Signed prefix t is measured relative to the number of pure-old cells in that chain. Its actual cost is at least 3(|t|-m), where m<=3 is the number of mixed cells.
* The two physical anchor chains name the two groups consistently. There is one distinct constant anchor label in each group and the remaining label's assignment is a function only of its own phase. Write f_l(b) for the group assigned to label l at phase b. This includes virtual assignment of missing mixed cells.
* If an actual mixed cell is in the wrong group, then it has a dominant state. Any radius-R ideal in its residue having the opposite (rare) state has distance at least R-O(sqrt(R)) from the center. Indeed its original signed prefix has absolute value at least floor(R/3)-O(sqrt(R)), by Section 6, and the previous cost lower bound applies.
* Replace each wrong mark with a pure cell in its current group, charging its original distance contribution in the dominant state (1 or 2); charge one for every missing nonzero phase. Sort the two groups and extend pure tails. Let F_a be the resulting cumulative profile using only the correctly assigned actual mixed marks and these fixed charges. Section 7 proves B_a(R)<=F_a(R)+K sqrt(R), with one uniform K (enlarged if necessary). If there are no wrong marks, the error is zero, since there is no rare state. The proof of the error estimate counts only a bounded-cost shell at an extreme prefix, not its whole boundary cap.

These are finite-scale conclusions, not assumptions of infinite two-sided anchors or a high-density fixed poset. The rest of the proof eliminates the shell error in this parameter case.

## 2. Anchored profile sum and linear loss on nondegenerate classes

For a multiset A of nonzero phases write G_A=P_A/(1-z^3) for the sorted group profile, with

    P_empty=1+z^3, P_1=P_2=z+z^2,
    P_11=P_22=z^2+z^3+z^4-z^6,
    P_12=z^2+2z^3-z^5.

Only groups of at most two marks occur in the anchored assignment. For groups A,B define C(A,B;r)=[z^r] G_A G_B/(1-z), taking it as zero for r<0. Let A_a be this cumulative count at R for all nonzero marks assigned to their prescribed groups, whether actual, wrong or missing. Virtual insertion gives F_a<=A_a: in an infinite sorted group insert a removed mark with its charged state; map old prefix indices unchanged if excluded or shifted by one if included. The new sorted prefix cost is no greater than the original cost plus charge (sort a finite truncation containing the relevant cut and extend tails). This proves the inequality for either charge and any number of inserted marks.

The exact sum of A_a over all 27 residues is E(R), irrespective of the free label's two nonzero-phase assignments. To see it, fix the free label phase h; exchange the names of the two anchor phases if h is assigned to group two rather than group one. The sum over both anchor phases is unchanged. With all free phases assigned to group one, this is precisely the band product: for cuts x=a+3u,y=b+3v with phases a,b in {0,1,2}, the band constraint gives u-v in {0,1} if a<=b and in {-1,0} if a>b. Its cell-prefix path crosses the mixed cells in increasing phase order (zero phases have no mixed cell); pure old and new cells are at the two ends. Thus its radial profile in each class is exactly the sorted two-label profile times the free singleton profile. The asserted sum follows.

Write D_a=A_a-B_a. Since sum D_a<=0 and each D_a>=-K sqrt(R), every D_a<=26K sqrt(R). In particular

    0 <= A_a-F_a <= 27K sqrt(R).                      (1)

We now show that for R=3q+r with r=0 or 2, sufficiently large q, any class with exactly one nonzero mark OR with both prescribed groups nonempty has no wrong or missing marks. If it had a removed mark b of charge c in {1,2}, restore all the other removed marks virtually. By monotonicity its loss A_a-F_a is at least

    Delta = C(A union {b}, B; R) - C(A,B;R-c),

where A consists of the other marks in the affected prescribed group, and B all marks of the other prescribed group. Up to complementing phases (1<->2) and exchanging groups, the needed cases are:

| A | B | min slope in q | min constant |
|---|---|---:|---:|
| empty | empty | 2 | -1 |
| empty | singleton | 1 | -1 |
| singleton | singleton | 1 | -2 |
| empty | two equal | 1 | -1 |
| empty | two opposite | 2 | -2 |

Each row takes the minima separately over b=1,2, c=1,2, r=0,2. Here is an explicit coefficient rule to verify every entry: for a monomial coefficient p_i q_j of P_A P_B, the contribution to twice C(A,B;3q+r-c) is

    p_i q_j (q+d+1)(q+d+2),    d=floor((r-c-i-j)/3),

for q>=4. Use c=0 for the first term of Delta and the displayed numerators. Quadratic terms cancel because every numerator has value 2 at z=1. The table gives Delta>=q-2. This contradicts (1) for all sufficiently large q.

In particular, every triple-nonzero phase class has its three mixed cells actual and correctly assigned: the two constant anchor labels force both groups nonempty. Every class with no marks also has no wrong marks. The only possible outstanding wrong/missing marks are classes with exactly two nonzero phases assigned to the SAME group; the zero-phase label is necessarily the other constant anchor label. It suffices to eliminate these cases; no classification of their zero-slope polynomial degeneracies is needed.

## 3. Near-saturation produces inexpensive specified mixed states

Take a triple-nonzero phase class in which the first group has two phases b,d (the double group) and the other has one phase h (the singleton). By Section 2 all marks are correctly assigned and actual. Each original label has cuts on both sides of zero, so every element outside that label's variable interval is frozen in agreement with the center. Hence the fixed mismatch cost is ZERO. Every actual ball point injects into the full sorted two-group model at radius R, with independent signed prefix coordinates and cost no smaller than the sorted cost. The number of absent model tuples is exactly D=A_a-B_a, with 0<=D<=26K sqrt(R).

For either cell chain call an integer prefix good if the prefix exists in the actual finite chain and its actual cost equals its infinite sorted cost. Nonzero sorting defects are even positive integers: at any fixed prefix size the cost is sum of old counts plus the selected increments 3-2o, so each strict increase is at least two. At a good prefix t>=p, where p is the number of mixed marks of that group, all its mixed cells are included (all pure-old and mixed cells must have been chosen before pure-new cells, by strict increment separation). At a good prefix t<=0, all mixed cells are excluded.

Suppose we want both double marks included and the singleton excluded. Choose the third phase h=1. Consider double-group indices t=2,...,2+L-1 and singleton indices u=0,-1,...,-L+1, with L=2D+2. They have sorted costs O(sqrt(R)), uniformly, and all their pairs belong to the radius-R model for sufficiently large R.

There are at most D bad double-group indices among these L choices. For each such t with sorted cost s, choose a singleton model index having cost R-s or R-s-1 (at least one exists since singleton costs are exactly the positive integers not divisible by three). The resulting model tuple is absent: the actual prefix is nonexistent or costs at least s+2, and the other coordinate's actual cost is at least its sorted cost. These absent tuples are distinct for distinct t.

There are also at most D bad singleton indices in the indicated interval. Each has sorted cost s=2+3|u|. The double-group model has a cost R-s or R-s-1 for all sufficiently large R: if the two phases are equal, its two pure tails have distinct nonzero residues 1 and 2 modulo three; if opposite, both tails have residue zero, and R-s is 0 or 1 modulo three because R is 0 or 2. Again every bad u gives a distinct absent model tuple.

Each interval thus contains at least D+2 good indices. Their Cartesian product has more than D tuples, so some tuple is realized by an actual ball ideal J. Its two prefix costs equal their sorted costs and fixed mismatch is zero. Therefore dist(J,O)=O(sqrt(R)), and its original label cuts on the double group are positive, while its singleton label cut is negative.

The same argument produces both double marks excluded and singleton included: choose the third phase h=2, double indices 0,-1,...,-L+1 and singleton indices 1,...,L. The desired singleton-side cost is again 2 modulo three. Good prefixes give the claimed states, the same opposite-group cost argument applies, and the resulting J again has distance O(sqrt(R)). No assumption that arbitrary sorted prefix pairs are actual ideals is made; their existence is proved by the missing-tuple count.

## 4. Phase transfer removes all remaining boundary errors

Suppose a residue with two nonzero marks b,d assigned to the same group has a wrong mark E. Its third phase is zero, and the third label is the other constant anchor. Keep the two nonzero phases and replace zero by phase 1 if E's rare state is inclusion, or phase 2 if its rare state is exclusion. This gives the triple-nonzero class of Section 3, with the same prescribed double group, because assignments depend only on each label's own phase.

For rare inclusion, the cheap ideal J of Section 3 has both double-label cuts positive, the third negative. Take J union O, the coordinatewise maximum with the center. It keeps both positive cuts (and thus their phases), replaces the third cut by zero, and does not increase distance from O. It is an actual ideal of the original residue, inside the ball, with the rare inclusion state and distance O(sqrt(R)). This contradicts the wrong-mark rarity bound R-O(sqrt(R)). For rare exclusion, use the other cheap ideal J and take J intersection O; both double-label negative cuts are kept, the positive singleton cut becomes zero, and the same contradiction follows. Thus there are no wrong marks in any class.

The two cheap ideals also show that both mixed marks in every such two-mark class are variable: their join/meet transfers exhibit cuts on both sides of zero for both labels. Thus missing marks are excluded there as well (Section 2 already excluded them in every other nontrivial class).

With no wrong marks, the per-class shell error in Section 1 is zero. Therefore B(R)=sum B_a<=sum F_a<=sum A_a=E(R). A near-extremal ball satisfies equality throughout, including each residue profile. This completes the proof at the two previously unresolved radius residues for all sufficiently large R. The middle-residue case is already exact by Agent8. The band construction is sharp, and the explicit band count 6R^2+6R-13 for R>=3 is obtained by summing the cuts or the profile polynomial.

## 5. Reproduction and limits

[Exact arithmetic diagnostic](../sims/eventual_thick3_agent16.py): 621 polynomial-coefficient, phase-map identity and endpoint-cost tests PASS. It computes the affine polynomial coefficients exactly (not merely interpolated), and enumerates all four free-label phase maps. The proof is analytic; the diagnostic is not a premise.

The key new mechanism is the transfer through a triple-nonzero residue via join/meet with the center. A wrong mixed cell may survive the linear-loss test in a two-mark class, but cannot survive a cheap opposite-state witness transferred from a nearby, fully saturated class. The argument uses the existing finite-scale anchor theorem as a mathematical input. The uniform threshold is qualitative, not a practical explicit finite cutoff; R=11,12 and a finite but not yet delimited set of other smaller radii remain open. No unrestricted all-radius claim for N>=4 or w>3 is made. Independent review and external priority remain pending.
