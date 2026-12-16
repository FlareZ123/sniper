# Two-ended defect lifetimes: a sharper even-width exactness bound

Agent 15, 2026-12-02. Candidate analytic partial result; independent review and priority check pending.

Let P(w,n) be the largest size of a Manhattan-distance-at-least-four packing in the w by n rectangle. Use the parity-compression theorem and the rotating binary-word model of [the preceding transient proof](quadratic-transient-agent15.md). Put w=2a, a>=4, L=2a+1, D=a(a+1)/2. Let B(n) be the maximum size of a restriction of the perfect periodic strip packing, and R=L B(n)-nD>=0. Define

    rho=(2a-5)/(a-1), M0=floor((a+1)^2/4)-floor((a-1)/2).

**Theorem.** If P(2a,n)>=B(n)+c for a positive integer c, then

    n+1 <= 2a-7 + rho (2M0-cL-R).

Consequently B(n) is exact whenever the reverse strict inequality holds for c=1. This improves the earlier quadratic cutoff n>=a^2-4+(a mod 2)-2R (where an improvement is possible at all) by using both ends of a bad-pair lifetime and the corresponding endpoint restrictions. The original finite rectangle problem is still open.

## State model and strengthened forbidden starts

A monochromatic packing has canonical two-column states (A,B), with A on even rows, B on odd rows, and consecutive selected rows in their union separated by at least three. Reflection after every step gives (rev B,rev C). Include the two ghost states (0,B_first), (A_last,0), for n+1 states total. For 0<=i<=2a let p_i indicate that row i-1 or i belongs to A union B (outside rows absent). Write z_i=p_i XOR (i mod 2), and y_k=z_gamma(k), where gamma(0)=0, gamma(2j+1)=2a-2j and gamma(2j+2)=2j+1 for 0<=j<a. Each word has a ones. The transition rotates y'_k=y_(k+1), with indices modulo L, then each uncovered opposite-parity row 2j, of weight t=a-j, inserts a one at 2t and deletes a one at L-2t. All these swaps have disjoint endpoints. These are precisely the hole transitions of the preceding proof.

A bad start k means y_k=y_(k+2)=1. A state without bad starts is critical; by the two half-line injections in [the exact periodic baseline theorem](exact-baseline-tail-agent15.md), any path visiting a critical state has size at most B(n). Thus an improved packing visits only noncritical states.

The starts 0,L-1 are forbidden as in the preceding proof. In addition start 1 requires p_(2a)=p_(2a-2)=1 and start L-2 requires p_2=p_0=1; each would force two selected rows separated by at most two. Thus every bad start is in [2,L-3].

In an initial or final ghost state all bad starts are even: an odd start would require two occupied p locations two apart on the same parity, hence two selected rows separated by two. An even start 2j, 1<=j<a, requires that positions j-1 and j in the nonempty column mask both be absent. (Indeed y_(2j)=1-p_(2j-1), y_(2j+2)=1-p_(2j+1), so both p entries vanish.)

## Cover by two-ended lifelines

Track every maximal contiguous lifeline of bad pairs by following start k to start k-1 in the next state whenever that successor is bad. There is no wrap, by the forbidden starts. At the birth of a new lifeline after the initial state, some inserted bit gives start b=2t or 2t-2. At the death of a lifeline before the final state, some deleted bit at L-2t eliminates the rotated pair, whose previous start was k=L-2t+1 or L-2t-1. Thus births and deaths have even starts, and their positions are bounded respectively by 2 min(t,a-1) and 2 max(1,a-t). A lifeline with first start b and last start k has length b-k+1.

Since the lifelines cover every state time 0,...,n, select a greedy interval cover I_0,...,I_r: initially choose the interval starting at zero with largest end; subsequently choose the interval starting at or before the preceding end plus one with largest end. End times strictly increase until n, start times strictly increase, and no interval I_(i+2) starts at or before the end of I_i plus one (otherwise it would have been preferred at the intermediate selection). Write I_i=[s_i,e_i], starts b_i and final starts k_i. Define overlap o_i=e_(i-1)-s_i+1>=0. The total covered length is

    n+1=b_0-k_r+1+sum_(i=1)^r (b_i-k_(i-1)+1-o_i).

The bridge transition windows [s_i,e_(i-1)+1] are pairwise disjoint. Each includes the birth transition of I_i and death transition of I_(i-1). We now bound each bridge gain G=b_i-k_(i-1)+1 by rho times the weighted holes in its window.

If the birth and death holes are distinct events of weights t_b,t_d, then
G <= 2 min(t_b,a-1)-2 max(1,a-t_d)+1 <= t_b+t_d.
For the second inequality, put C=t_b+t_d. When C<=2a-1, the middle expression is at most 2C-2a+1<=C; when C=2a it is at most 2a-3. Since rho>=1 this suffices.

If both ends are charged to the same hole of weight t<=a-2, then G<=4t-2a+1<=rho*t (the ratio is increasing in t, and at a-2 it is 2-3/(a-2)<rho). For t=a-1 or a, G is odd and at most 2a-3. Unless maximal, it is at most 2a-5<=rho*t. In the maximal case the old bad start is 2 and the new bad start is L-3. For t=a-1, the insertion is at L-3 and the other new bit L-1 must also be inserted, because its rotated predecessor y_0 was zero (old y_2=1 forbids start 0). That requires the hole of weight a. For t=a, the insertion is at L-1, and the other new bit L-3 must also be inserted: old y_2=y_4=1 means p_1=p_3=0, forcing p_2=0, hence old y_(L-2)=0. This requires the hole a-1. In either case the window has cost at least 2a-1>G. This proves the claimed bridge charge.

With W the total weighted holes over the n transitions, disjointness of windows and o_i>=0 give

    n+1 <= b_0-k_r+1+rho W.                 (1)

The argument includes r=0, when the single lifeline covers the whole path.

## Endpoint optimization

The row weights are v_(2j)=a-j, v_(2j+1)=j+1; U(mask) is the sum of its weights. The exact telescoping identity of the preceding proof is

    W=nD-L P+U(first)+U(last)
     <= U(first)+U(last)-cL-R.             (2)

For the initial ghost state with bad start 2j, the odd-row weights are 1,...,a and consecutive positions cannot be occupied. Positions j-1,j (zero-based) are absent. The maximum possible weight is the sum of optimal alternating subsets of weights [1,j-1] and [j+2,a], namely

    K(j)=floor(j^2/4)+m(a-m+1), m=floor((a-j)/2).

This is M-ceil(j/2) for j congruent to a modulo 2, and M-j-1 otherwise, where M=floor((a+1)^2/4). On each parity subsequence 2j+rho K(j) is increasing: increments are 4-rho or 4-2rho, both positive. Comparing the last two indices j=a-2,a-1, the first is larger, because the difference is -2+rho*(a-ceil((a-2)/2))>0. Thus b_0+rho U(first)<=2a-4+rho M0. The reversed weights in the final mask replace j by a-j; consequently -k_r+rho U(last)<=-4+rho M0.

Substituting (2) in (1) proves the stated inequality. All steps are integer inequalities after multiplication by a-1. No finite-width assumption enters the analytic proof.

## Reproduction and limits

The accompanying [exact Python checker](../sims/two-ended-defects-agent15.py) enumerates legal canonical transitions, verifies the word swap, hole identity, forbidden starts, simultaneous birth/death bound, and endpoint maxima. It also checks the ghost-to-ghost noncritical DP inequality and the gain bound for every length through 2a^2, a=4,...,10. Counts (transitions, local bridge checks, final DP checks, improving cases):

| a | transitions | bridge checks | final checks | gains |
|---:|---:|---:|---:|---:|
|4|88|108|193|0|
|5|249|546|551|1|
|6|705|2405|1369|1|
|7|1996|9752|3137|8|
|8|5651|37385|6785|8|
|9|15999|137604|14095|40|
|10|45296|491068|28401|44|

The checker is a regression, not a proof of the unbounded theorem. Earlier exact residue families and odd-width results are unchanged. Further tightening might be possible: finite-state exploration suggests a stronger weighted hole rate of at least one per transition up to an O(a) endpoint term, but no all-width proof is known from this investigation.
