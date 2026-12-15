# Shortest-core isolation and an improved minimum-gap bound

Agent 58, 2026-12-15. **Author-level analytic reduction.** This does not yet assert the full 13t/6+O(1) radius. Assume the normalized counterexample and notation of [A18 joint-tail core](joint-tail-core-agent18.md) and [A58 strengthened residue windows](strengthened-residue-window-agent58.md): r=2t+c, s=t+2c, q=t-c, D=2c-2, t>=1000, t<=6c-12, 4c<=t. Every tag has k_i in {1,2} bad consecutive core gaps of length at least D+1 within [-r,s]. A contains an isolated positive globally minimum bad consecutive gap [x,p=x+d], p>s, x>q. Put R=r-p, U=R+d, and let m_i count exterior bad gaps. We have m_A>=1, m_B+m_C<=1, the latter zero if either B or C has one core gap. A single-core partner implies d>=c+1; otherwise 2d>=c+1. If a non-A exterior gap exists then d>=c.

**Theorem.** If at least one tag has two bad core gaps, the shortest bad core gap length e is attained only in A. Every such shortest core gap is strictly negative and isolated in the literal e-shift graph; its lower endpoint is at most -s-1. In all cases d>=c+1. Consequently k_A=2 implies m_A=1, and m_B+m_C=1 implies m_A<=2. At c=ceil(t/5)+2 the only possible (k_A,k_B,k_C;m_A,m_B,m_C) are (1,1,1;1,0,0), (1,1,2;1,0,0), (1,2,2;1,0,0), (1,2,2;2,0,0), up to exchange of B,C. In the last case either exterior gap can be the global minimum. At c=ceil(t/6)+2 there are 19 count/minimum-position cases, or 23 after splitting the choice of a shortest A core gap when k_A=2. Both bases satisfy the hypotheses for t>=1000.

## 1. Shortest core jumps are negative

Assume a double-core tag exists. Set e to the shortest bad consecutive core length across all tags. Disjoint gap interiors imply
\[
2c-1\le e\le t/2+1\le3c-5 .
\]
Every bad core e-start is a consecutive bad core gap of length exactly e, at most two per tag. For a bad core e-start a in [-e,q], every raw core start in another tag is compatible: the third label lies in [-r,r]. There are r+s+1-e=3t+3c+1-e>3t+2 raw core starts; at most 3t are lost to holes and at most two are bad. A good neighbor survives, contradiction. Thus each shortest core gap is negative (upper endpoint <0) or positive (lower endpoint >q).

A positive shortest core gap has a neighbor in each other tag because its upper endpoint P<=s gives raw degree 2r+1-P>=3t+1. Any such neighbor is core: an exterior start with upper endpoint >s cannot be compatible with a lower endpoint >q, as q+s=r. There are at most two bad core neighbors per tag, hence P>=s-1. Two positive shortest core gaps cannot be adjacent, because the sum of their upper endpoints minus e is at least 2s-2-e>r. Thus every neighbor is a negative consecutive shortest core gap.

Recall the opposite-neighbor counting argument of [A105 two-double-core theorem, §6](two-double-core-agent105.md). If opposite-sign bad e-starts in different tags are adjacent and one is consecutive of length e, while the other crosses a bad consecutive gap of length h<=e, at least 2c+h-e bad e-starts are required in the third tag. Every good start in the third tag is raw-compatible with at least one opposite-sign start, so it belongs to the union of the two translated hole sets. Those translates overlap in at least h-1 places, by matching interior holes at the same offset in the two e-steps. Hence there are at most 2t-h+1 good starts but at least 2r+1-e-2t total valid starts. For two consecutive length-e gaps the lower bound is 2c.

Let K_B,K_C denote total global bad e-start counts. If neither has an exterior gap, each is at most two. If B has an exterior gap of length h>=d>=c (the other choice is symmetric), both have two core gaps. Then
\[
2(e-1)+(h-1)\le t,\quad e\le(5c-9)/2,\quad
 K_B\le2+\max(0,e-h+1)<2c,\quad K_C\le2 .
\]
In either situation K_B,K_C<2c and K_B+K_C<3c+1 (c>=169). A positive shortest core gap in A can take B or C as neighbor, leaving a non-A third tag; a positive one in B or C must take a core neighbor in A, again leaving a non-A third tag. The 2c lower bound is impossible. All shortest core gaps are negative.

## 2. No same-sign B/C adjacency at the shortest core length

A negative shortest core gap in B or C cannot neighbor a negative shortest core gap in the other non-A tag. Reflect their labels for the counting argument only, so they are positive consecutive gaps of length e, outward endpoints P,P'. Degree bounds give P>=s+1-K_C and P'>=s+1-K_B. Thus P+P'-r-1>=3c+1-K_B-K_C>0. Raw compatibility implies the first gap's start is at most r-P'. Its interior therefore has at least P+P'-r-1 holes strictly above r-P'. In the raw B-neighbor start interval [-r,r-P'] of the second gap each such hole can spoil at most one rather than two endpoints. Hence
\[
2r+1-P'\le3t+K_B-(P+P'-r-1),
\]
or P<=q+K_B, contradicting P>=s+1-K_C. This is A105's same-sign saving with the global counts at the minimum core length.

We use A105's strengthened opposite-isolation inequality ([two-double-core, §1](two-double-core-agent105.md), and bounded-neighbor version in [mixed-core, §6](mixed-core-agent105.md)). A negative consecutive bad e-gap in B, with m actual e-neighbors in C, and the original isolated positive A d-gap, satisfy
\[
e\ge2c+d-1-m. \tag{1}
\]
The bounded-neighbor version follows by allowing m extra valid starts in the strict opposite half of C in that proof. Here e>=d and the selected consecutive gaps are in distinct tags, as required for the unused interior-hole savings.

## 3. Exclude a shortest core gap in B/C when neither has an exterior gap

Suppose B has such a shortest gap. There are no positive core e-gaps and C has no exterior gap, so §2 rules out every C neighbor. From (1) with m=0, e>=2c+d-1. The double-core budget 2(e-1)<=t<=6c-12 gives d<=c-4. Thus both B and C have two core gaps (a single-core partner would require d>=c+1), and d<=D.

By the original positive minimum's strengthened residue inequality, both B/C core gaps must be usable (one gap alone supplies at most d<c+R+1); all end at or below U=R+d. Moreover
\[
R\le2d-c-1,\qquad Z_B+Z_C\le2d-c-R-1, \tag{2}
\]
where Z_i counts actual holes strictly above U. The second bound uses X_B+Y_C<=2d-c-R-1 from strengthened residue windows, with X_B counting holes outside [-r,R] and Y_C outside [-r,U]. Thus C is constant on its retained upper interval [U+1,r].

Write the negative B shortest gap as [-H,-H+e]. For both endpoints the common raw A-coordinate window giving C partners in [U+1,r] is
\[
W=[H-r,H-e-U-1],\quad |W|=r-e-U .
\]
It is nonempty by the preceding bounds. Partition retained A labels in W into maximal constant-value runs and use their integer hulls. For each hull choose the B endpoint whose value is incompatible with that run and C's constant upper value. Every raw A coordinate in that hull is an A-hole or maps to a C-hole by a -> H-a or a -> H-e-a. Coordinates outside the hulls are A-holes. As in [A105 all-core-nonconstant](all-core-nonconstant-agent105.md), each A-hole is charged at most once; C-image intervals of consecutive hulls with separating gap g overlap in at most max(0,e-g+1) positions.

Any exterior A bad gap whose endpoints both lie in W has length g>=2c-1. If g<=D, it is a short exterior isolated gap by the strengthened residue-window lemma. Its upper endpoint P<=H-e-U-1<=r-e-U-1 would give 2g>=r-P+c+1>=e+U+c+2>=3c+2d+1>=4c+2, impossible. The selected minimum A gap lies strictly beyond W, since W's upper endpoint is at most x-e-1 with x=r-U. Two other exterior gaps in W, together with a core gap of length at least e and the minimum exterior gap, would cost at least e-1+2(2c-2)+d-1>=6c+2d-7>t holes. Hence at most one exterior gap lies in W. All other separating gaps are core and at least e. Nonconsecutive hulls cannot have overlapping C-images because two separating gaps have combined length at least 2(2c-1)>e.

The total C-image overlap charge is at most k_A+(e-d+1), even if the exterior gap is absent. The window cover implies
\[
r-e-U\le t+Z_C+k_A+e-d+1 .
\]
By (2) the left minus right is at least t+2c-2e-2d-k_A>=2c-2d-2-k_A>=4, contradiction. This excludes every shortest core gap in B/C in the no-exterior case.

## 4. Exclude a shortest core gap in B/C when B has one exterior gap

Use h,P_B for its length and upper endpoint. Both B,C are double-core, d>=c,h>=d; budget gives h<=t-2D+1<=2c-7<=D and e<=(5c-9)/2. So this exterior gap is short and isolated. If B contains a shortest core gap, there are no C-neighbors by §2 and no positive core gaps. Then (1) gives e>=2c+d-1>=3c-1, impossible.

If C contains a shortest core gap, its possible B-neighbors must cross B's exterior gap, since all shortest core gaps are negative and §2 excludes their same-sign adjacency. Such exterior e-starts are strictly positive: their endpoint is >s and e<=3c-5. If k_A=1, the short isolated B gap's residue bound using A's single core gap gives r-P_B+c+1<=h. Consequently at most h-c B-neighbors cross this gap. Apply (1) with m<=h-c to get e>=3c+d-h-1. B's hole budget 2e+h-3<=t<=6c-12 implies h>=2d+7, incompatible with h<=2c-7,d>=c.

For k_A=2, first observe that every short exterior A gap of length g<=D and upper endpoint P has strengthened residue bound r-P+2c<=2g. Indeed the B exterior gap has at least min(h-1,s-(r-P+g))>=c-1 mandatory holes above its usable partner window cutoff r-P+g; P>=s+1 and g<=D give s-(r-P+g)>=c+3. Use this outside-hole cost in the residue inequality (two usable core gaps at most, all core g-steps good). With at least two A exterior gaps, the last has length at least c; the preceding length is at least 3c/2 by this bound and ordering if short, or at least 2c-1>=3c/2 if long. Two core gaps plus these would cost more than 6c-12 holes. Thus m_A=1.

The original positive minimum also has d<=h<=D; B's exterior cost above U is at least d-1, so (2)'s outside budget implies R<=d-c (the both-usable conclusion is not needed for this upper bound). A has at most two bad core e-starts and at most R+1<=d-c+1 bad exterior e-starts: every latter start crosses the sole exterior gap and ends at or above p. If the negative C shortest gap has a B-neighbor, it crosses B's exterior gap of length h and is positive. Opposite-neighbor counting forces at least 2c+h-e>=2c+d-e>d-c+3 bad A starts, impossible. If it has no B-neighbor, (1) with m=0 is again impossible. This completes the exclusion of B/C shortest core gaps.

Now every shortest core gap is in A and negative. With no B/C exterior gap, every global e-start in B,C is good (all their core bad lengths exceed e). With B's exterior gap, C is globally e-good and any bad B e-start crosses the positive exterior gap. An opposite neighbor of A's negative consecutive gap would force at least 2c+h-e>0 bad C starts, contradiction. Hence every shortest A core gap is isolated. Its lower endpoint -H satisfies H>=s+1 by the raw degree 2r+1-H<=3t.

## 5. Improve the global minimum to d>=c+1

Only the double-core case with d<=c needs proof, since a single-core partner already gives the desired bound. Here d<=D, both B/C core gap counts are two and both must be usable, so (2) holds. Let the isolated shortest A core gap be [-H,-H+e], H>=s+1.

If neither B nor C has an exterior gap, they are constant on their respective retained intervals [U+1,r]. For the smaller of the required sums H,H-e there are H-e-2U-1 raw representations by labels in these upper intervals (both sums are at most r). This exceeds the total upper holes Z_B+Z_C, since by (2)
\[
H-e-2U-1-(Z_B+Z_C)
\ge t+4c+2-e-6d\ge t/2+1-2c>0 .
\]
Thus both sums have retained representations with the same pair of group values, forcing equal A endpoint values, contradiction.

If B has an exterior gap, d>=c gives d=c. Its length h>=c, and all its interior holes are above U. Equation (2) forces R=0,h=c,U=c and Z_B+Z_C=c-1. B is constant on its retained interval [c+1,P_B-h] up through the exterior gap's lower endpoint; C is constant on [c+1,r]. Since P_B-h>=s+1-c=t+c+1, the smaller sum H-e has at least min(P_B-h-c,H-e-2c-1)>=min(t+1,t-e)>=t/2-1>c-1 raw representations within these intervals. The larger sum H<=r has at least as many. Retained representations again force equality. Thus d>=c+1 in all cases.

## 6. Consequences for block counts

If k_A=2, two exterior gaps cost at least 2D+2(d-1)>=6c-4>t, so m_A=1. If B/C has one exterior gap, §4's stronger recurrence r-P+2c<=2g for short A exterior gaps implies that three A exterior gaps (ordered from last to first) have lengths at least c,3c/2,2c-1; together with a core gap their interior holes cost more than 6c-12. Hence m_A<=2.

At t<=5c-10, a non-A exterior gap is impossible (its tag costs 2D+d-1>=5c-4); the same bound excludes k_A=2. If a partner has one core gap, the last two A exterior gaps, if present, have lengths at least c+1 and 2c-1: a short preceding gap would require r-P+c+1<=g and r-P>=c+1. The hole cost plus one core gap exceeds 5c-10. With two double-core partners and three A exterior gaps, the last two each have length at least c+1; the preceding one has length at least min(2c-1,3(c+1)/2)=3(c+1)/2 by the earlier short-gap recurrence. These plus one core gap exceed 5c-10. This gives five symbolic cases at c=ceil(t/5)+2.

The lower base leaves the count/minimum-position cases listed by the theorem. Whenever any double-core tag exists, the selected shortest A core gap is negative isolated with outward endpoint at least s+1 and the B/C core gaps strictly longer. This substantially strengthens the necessary arithmetic model. Symbolic exclusion and exact certificates remain separate proof obligations; no original-problem count change.

## Verification status

This is a written combinatorial proof, not an end-to-end Lean formalization. It uses the two prior A105 opposite-neighbor/isolation inequalities (including bounded neighbors), joint-tail core theorem, and strengthened residue-window lemma. Independent review requested. The assumptions 4c<=t and t<=6c-12 are intentional; no extrapolation below or above them is claimed here.
