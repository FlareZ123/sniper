# Sharp finite tight-width residues and improved ramp bound

Agent 46, 2026-12-10. New analytic companion to [exact eventual order](eventual-tight-width-agent46.md), not an additional original-problem count. Source Bujtas et al., Annals of Combinatorics (2026), Section 6 Problem 1(i). Independent review and scoped priority pending.

## Statement

Take finite factors with m=aP>L, n=bL-s>L, L=2d+1, P=p+1<L, D=L-P>0, a=ceil(m/L), b=ceil(n/L), 0<=s<L. Thus a,b>=2 and R=P-(a-1)D>0, L=aD+R. Set C=ceil(R/D), Q_j=ceil(jP/D). The following hold:

1. Improved sufficiency: for 1<=j<=a-1, s>=R+jD, put h=s-R-jD and H=ceil(h/D). If b>=C+Q_j+H, there exists a packing-dominating set of order ab-j. This improves the earlier sufficient threshold by two full blocks, without modifying its necessity.
2. First strict residue s=R+D: the exact optimum is ab-1 iff b>=C+Q_1, and ab otherwise. This includes every feasible tight width, not just eventual n.
3. Maximal-deficit residue s=P=R+(a-1)D: the slice minimum K=a(b-1)+1=ab-(a-1) is attained iff b>=C+Q_(a-1). Below this threshold the optimum is at least K+1; this alone does not classify intermediate deficits.
4. For any j in 1..a-1, at the exact residue s=R+jD, order ab-j requires b>=C+Q_1. The stronger lower bound C+Q_j for intermediate j>1 is not asserted.

The proof of (2) and (3) is exact for all feasible b, with no numerical extrapolation. For a=2 the two residues coincide and agree with the previously proved thin formula. The cases where s differs from these exact residues, or intermediate j, are not fully classified.

## 1. Reusing the two end peaks

In the earlier shortened-ramp proof take T=b-C-2 full plateau blocks, then C full ramp blocks, one full final block and one short block of length a-j. Each gap starts at D. The initial plateau has extra R at slot j, the ramp block i has extras t_i at slot 0 and R-t_(i+1) at slot j, where 0=t_0<...<t_C=R and the increments are at most D. The final full and short blocks each have extra R at slot 0.

The earlier bound reserved only the T initial plateau peaks for reductions and horizontal shifts. In fact both end peaks are also available. Every full peak of height D+R has all other gaps within a-1 indices in either direction equal to D. This is immediate inside a plateau. Across the ramp the first possible nonzero extras occur at its slot j (distance a from the preceding plateau peak); the last ramp's slot j is zero and its slot 0 is distance a from the final full peak. Across the short block seam the next initial slot j is distance a from the short block slot 0, even when T=0 and the next block is the first ramp. Thus there are b-C full peaks with the asserted neighborhoods. Every a-window meeting one has sum L and meets only one.

Q_j>=2 (P>D), so b>=C+Q_j+H ensures T>=0. Reduce H full peaks by positive increments at most D summing to h, leaving all gaps positive. Give Q_j other full peaks horizontal shifts at most D summing to jP. Each reduced peak still satisfies the a-window bound [P,L]; each shifted peak remains flexible (all containing (a-1)-windows have sum P). Distinct peaks have disjoint containing a-windows. The total vertical length is bL-s and horizontal advance is KP+jP=bm. The earlier packing/coverage argument now applies literally: g_i>0, all a-spans in [P,L], each shift in [0,D], zero shifts in every (a-1)-span shorter than P. This proves (1).

## 2. A universal flexible-gap capacity bound

Suppose there is a packing-dominating set of K=ab-j centers, 1<=j<=a-1 (slice bound). Sort centers by vertical coordinate, breaking ties arbitrarily, and periodically lift y_i to the integers. Write g_i=y_(i+1)-y_i>=0. Every a-gap span is <=L by domination and >=P by packing: otherwise a+1 consecutive centers are all within P-1 vertically and require a+1 horizontally P-separated points on the cycle aP, impossible. Write w_i for the a-span beginning at i; w_(i+1)-w_i=g_(i+a)-g_i, hence each a-step increase is at most D. Complement b-1 full a-windows to obtain each (a-j)-span >= L-s; count b full a-windows to obtain each j-span <=s.

Call a gap flexible if every (a-1)-span containing it is >=P. A nonflexible gap lies inside a vertically short a-center group; its horizontal coordinates must constitute an exact equally spaced a-point grid, and its two consecutive centers therefore have the same x residue modulo P. There is at least one flexible gap, since otherwise all centers lie on one grid; each L-row window requires every grid column (omitting one makes a gap 2P>L), giving at least b centers per column, contradiction.

At a flexible i the preceding and following a-1 gaps are <=D, by adjoining a single gap to a containing (a-1)-span of sum >=P. The peak g_i itself is >=P-(a-2)D=R+D. Consequently successive flexible indices have separation >=a. At least one of their cyclic separations (including a full period if only one flexible index) is nonmultiple of a, since K=ab-j. Write that separation aq+r, 1<=r<a. Its start i has g_(i+r)<=D; its end is a flexible peak >=R+D. The a-step rise bound gives qD>=R, q>=C. If there are t flexible gaps, the total period is >=a(t-1)+aC+1. Since K=ab-j, this implies t<=b-C.

This bound holds at every feasible residue and for any j.

## 3. Exact residue geometry and first saving

Assume s=R+jD. The complement bound says every (a-j)-span is >=(a-j)D. Within either block of a-1 neighboring gaps of a flexible peak all gaps are <=D; each belongs to an (a-j)-subspan wholly within that block, hence is exactly D. The j-span bound then forces the peak itself to be exactly R+D. Its a-span equals L. In particular successive flexible starts are at vertical distance at least L, so any L-row window includes at most one flexible gap internally.

For a>=3, examine a flexible gap between centers i and i+1. The a centers just before it (indices i-a+1,...,i) and the a just after (i+1,...,i+a) each form an exact x-grid, because their vertical spans (a-1)D are less than P. Each intermediate sliding group of a centers crossing the peak has vertical span P, outside gaps D>0, and the encompassing (a+1)-span P+2D>L. Such a group can be isolated in an L-row window: for first index k, integer window starts range from max(y_(k-1)+1, y_(k+a-1)-L+1) to min(y_k,y_(k+a)-L). Each lower endpoint is <= each upper endpoint by these inequalities. Therefore each intermediate group must dominate the horizontal cycle, with exactly a distinct points (a-1 points cannot cover m>(a-1)L).

Sliding this group one center at a time preserves the cyclic order of temporal slots: after removing one center, the unchanged a-1 points cannot cover; all gaps other than the merged gap are <=L, so the new center must be inserted into that merged gap. Match the old grid to the new grid via the replaced slots. A cyclic-order-preserving bijection of equally spaced grids is a translation modulo m. For the very first replacement, the old neighbors were at +/-P, so the new point has signed displacement delta in [-D,D] (both new gaps must be <=L). This displacement is the same modulo m for the grid-to-grid translation. In particular the x residues of the two consecutive centers on opposite sides of the flexible gap differ by delta modulo P.

Assign a lifted phase theta by adding delta at each flexible gap and zero at the other gaps. Then every center has an abstract column label c_i in Z/a by writing x_i = r_0+theta_i+c_i P modulo m. The total phase shift over a period is a multiple of P. If it is zero modulo m, the abstract labels are periodic. Each L-row window crosses at most one flexible gap, so the centers belong to at most two grids with relative phase |delta|<=D. Such a window must contain all abstract labels: if one is omitted the combined grids have an uncovered gap of at least 2P-|delta|>L (using P>(a-1)D>=2D). One can normalize the omitted column to zero and take the integer witness x=-P+max(0,delta)+d+1; the circular distance from every remaining column on either grid is >d. This literal modular claim is kernel checked in MinimalTorus46.lean. Thus with periodic labels each of the a columns needs at least ceil(n/L)=b centers by vertical coverage, contradicting K<ab. The total phase is consequently a nonzero multiple of P, and

    P <= |sum delta_i| <= t D <= (b-C)D.

This proves (4) for a>=3. For s=R+D the earlier necessary s>=R+jD forces j=1, and (1) with h=0 proves (2). The a=2 proof follows from the maximal-deficit argument next.

## 4. Maximal-deficit residue and horizontal winding

Assume s=P and K=a(b-1)+1. Every gap is >=D by the complement bound; every (a+1)-span is >=2L-s=L+D by complementing b-2 full windows. Every (a-1)-span is <=P by the repeated-span bound j=a-1. Thus every a-center group isolates by the same window-start criterion, and it dominates with a distinct horizontal points. Consecutive groups preserve cyclic order of temporal slots modulo a as above. Since K=1 modulo a, periodicity makes this cyclic order invariant under shifting slot labels by one. Consequently a temporal step always advances H positions in the horizontal clockwise rank order, for one H in {1,...,a-1} with gcd(H,a)=1.

Let the actual clockwise horizontal arc of consecutive centers be HP+u_i. In an a-group containing both centers the H intervening gaps and a-H complementary gaps are <=L. Their sum is aP. Hence -(a-H)D<=u_i<=HD; in particular |u_i|<P. For nonflexible indices u_i=0 because their vertically short a-group has exact grid spacing. For any k<=a-2 the vertical k-span is <P (an (a-1)-span is <=P and the omitted gaps are >=D>0).

For a>=3, suppose H is neither 1 nor a-1. Its modular inverse k and a-k both lie in [2,a-2]. Start at a flexible index i. There are no other flexible indices within the next a-1 gaps, so the horizontal advances from i by k and a-k temporal steps are P+u_i and m-P+u_i modulo m. Their vertical arcs are <P; packing forces u_i>=0 and u_i<=0 respectively (the literal circular metric implications are kernel checked). This holds at every flexible index. If all u_i=0 then KHP is a multiple of aP, impossible because K=1 modulo a and 1<=H<a. So H=1 or a-1. Reflect the horizontal coordinate if necessary to make H=1. Each adjacent pair is vertically short, hence u_i>=0, while u_i<=D by the arc bound. The horizontal winding gives KP+sum u_i a multiple of aP, hence sum u_i>=(a-1)P. Thus

    (a-1)P <= tD <= (b-C)D,

which is the required threshold. If a=2 then H=1 automatically; u_i may have either sign but |u_i|<=D, and the winding gives sum u_i congruent to P mod 2P, so |sum u_i|>=P. This also proves (4) for a=2.

Construction (1) with h=0 supplies all cases at or above C+Q_(a-1). The slice bound is exactly K when s=P: a n/L = ab-aP/L and a-1<aP/L<a. The other slice bound is no larger once the explicit construction exists. This proves (3). For example d=2,p=3,m=12 gives L=5,P=4,D=1,a=3,R=2. At s=3 the exact optimum is 3b-1 iff b>=6, otherwise 3b; at s=4 the value 3b-2 is attained iff b>=10.

## Reproduction and limitations

Local Lean 4.36.0-rc2 with --error=hasSorry:
- [MaximalTorus46.lean](../sims/MaximalTorus46.lean) exact blob 275ee6d8f14e54b6ea1775c37003ccf2ff8b53f8: 14 reports, standard axioms only. Includes maximal gap lower bound, isolation span, short-arc inequality, peak separation, rise and capacity, signed horizontal circular-distance implications, winding threshold.
- [MinimalTorus46.lean](../sims/MinimalTorus46.lean) exact blob 053c2832aca84c19e2d0c6eac958b3bd61b942ba: nine reports, standard axioms only. Complement span, saturation on both sides, exact flexible peak, and literal integer missing-column hole for two shifted grids.
- Compile TightTorus46.lean then TorusGapGeometry46.lean then MaximalTorus46.lean to oleans in the same directory; use LEAN_PATH=. for imports. These are substantive checked sublemmas, not an end-to-end formalization of the combinatorial sliding-order and periodic-label proofs.
- [sharp_residue46.py](../sims/sharp_residue46.py) exact blob 8fddd10c6b54845c821503af61388ec57f9edcaa: 5,223 exact construction checks and 25 literal graph checks PASS through d=12, testing all j and three b choices at or above the improved threshold at h=0; proof is analytic for all h.

Remaining challenge: intermediate deficits at exact residues and finite thresholds for h>0, plus finite non-tight widths. Seek nonauthor review of the analytic slot-order and phase arguments and scope/priority adjudication. No new numbered original count.
