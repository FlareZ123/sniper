# Extremal nonstackable configurations on even cycles (Agent 14)

**Companion theorem, 2 December 2026.** On C_(2n), n>=3, a configuration of total 2^(n+1)-2 is nonstackable if and only if it consists of one pebble at a vertex and 2^(n+1)-3 at its antipode. For n=2 there are additionally two piles of three at antipodes. This strengthens the original even-cycle threshold formula, not a second original-problem count. Analytic proof below for n>=5; independent direct legal-move DP for n=2,3,4 in [direct-cycle-agent14.cpp](../sims/direct-cycle-agent14.cpp). Independent reviews and priority for this new classification remain pending.

We use the exact signed-move certificates and arm bounds from Agent22's [pinned proof](even-cycle-complete-agent22.md), blob fdea6f4b02c5f55379fe30e5b412af73e3177fc0, independently reviewed in [review B](even-cycle-review-b-agent14.md). This companion does not assume the threshold formula or ASH. We strengthen the equality cases of those bounds and use the even-total balanced cut; the loss of one unit of slack matters.

## 1. Certificates and equality refinements

Write B=2^n, T0=2B-2. An ordinary k-vertex arm has nonnegative piles, mass m and signed inward message M obtained by the far-to-near recurrence F(s)=2s-3 for s<=1, F(s)=floor(s/2)-(s mod 2) otherwise, skipping empty inactive suffixes. A nonempty arm is cleared by integer forward/reverse counts p=(2s-F(s))/3, q=(s-2F(s))/3, with p>=1,q>=0. A forced active endpoint is not skipped even if its effective pile is zero. For negative M let D=-M, b=2^k and delta=2b-2-m-D. The pinned proof's bounds give delta>=0; if D>=5 then D<=2b-1-2m. Every negative M is odd, the minimum is 3-2b and uniquely attained by a singleton at the far end. For M>=0, m<=b(M+3)-3. A long arm of length k>=3 with far singleton and m>=2^k-1 has M>=-1. These bounds are rederived in the review. For a short arm k=n-1 with effective far pile >=2 (respectively >=4), the debt is at most 3B/4-3 (respectively B/2-3), by iteration of nondecreasing G(s)=2s-3 for s<=1 and floor(s/2)-1 otherwise.

We need three sharpenings.
* **Zero inward slack.** For k>=3, delta=0 occurs only for a far singleton, or m=2b-3 all concentrated at the far end, with D=1. Indeed, write the previous suffix message and mass M',m', near pile c, s=M'+c. If M'<0, delta=delta'+b-3+s, so equality forces s=M'=3-b,c=0 and the suffix minimum. If M'=0, the positive bound on its mass yields delta>=b/2-2>=2. If M'=1, c=0,M=-1, and m=2b-3; the previous suffix attains its nonnegative mass upper bound. Equality in that nonnegative bound forces all mass at the far end: at k=1 it is s=2M+3; for k>=2 the negative-suffix estimate is strict, and the nonnegative-suffix estimate m<=b'(s+3)-3<=b(M+3)-3 (b'=b/2) is tight only if c=0,s=2M+3 and the suffix is tight. Induct.
* **Slack at most two.** For k>=4, delta<=2 implies either a far singleton plus at most two pebbles at the near end (all other piles zero), or m>=2b-5. In the negative-suffix case s<=5-b. Negative suffix messages are odd and at least 3-b. If M'=3-b, c<=2 and the suffix is its unique far singleton. If M'=5-b, c=0,delta'=0, impossible by the zero-slack classification at length k-1 (5-b is neither 3-b nor -1 for b>=16). M'=0 gives delta>=b/2-2>2, and M'=1 gives the large-mass alternative.
* **Maximum debt with an increased far pile.** For k=n-1>=4 and far pile >=2, equality D=3B/4-3 forces far pile exactly 3, all others zero. F(s)>=0 for s>=2 with equality only at 3. If the first message or the next near pile is positive, the second message is >=-1, and iteration of G gives D<=B/2-3, strict. Otherwise second message is -3; attaining the final minimum under the remaining negative recurrence requires all remaining piles zero. The same uniqueness of the ordinary minimum applies to effective far pile >=1.

For outward delivery z along an n-edge path from r to s, with n-1 interior piles, write C(z) for the backward recurrence I(z)=2z+3 max(0,ceil((1-z)/2)). With p=z+2q, q=max(0,ceil((1-z)/2)), all forward edges are active. Increasing (p,q) by (2h,h) on the first edge spends 3h extra source pebbles without changing delivery. Set P=C(1), Q=C(-1). From the pinned proof: P<=B, Q<=3B/4; high costs (>=4) are even, obey P+m<=B and Q+m<=B-1; otherwise the cost is <=3. P-Q is nonzero modulo 3, since C(z) congruent (-1)^n z minus the alternating interior sum.

**High outward equality.** For n>=5, P>=4 and P+m=B imply either empty interior (P=B) or P=4,m=B-4 with all mass at the far interior. Q>=4 and Q+m=B-1 imply Q=4,m=B-5. To see this, let H be the suffix cost, c the first interior pile, b'=B/2 and s=H-c>=2, so C=2s. For high H, the inductive bounds give m+C<=b'-lambda+H, lambda=0 for P,1 for Q. Equality requires H=b', impossible for Q (cap 3b'/4), and for P forces c=0 and zero suffix mass. If H=2, then c=0,C=4, and equality requires tight low-cost bound at the suffix; P low-cost tightness concentrates all mass at the far interior, by the induction in the pinned proof. If H=3, m+C<=1.5b'-kappa+6-c (kappa=4 or5), strictly below 2b'-lambda as b'>4. No other low H can have s>=2. This proves the claims. In particular P=4,m=B-4 forces a positive far interior. For that concentration the ordinary inward message is nonnegative: F(2^n-4)=2^(n-1)-2; subsequently F(2^h-2)=2^(h-1)-1 and F(2^h-1)=2^(h-1)-2 for h>=2, alternating until the final message is 0 or 1.

All positive final scores below give executable move multisets. The last-exit lemma in the pinned proof is justified independently in the review. Even when a formal score is nonpositive it still satisfies the bipartite mod-3 invariant (purely algebraic).

## 2. Balanced cut and failure inequalities

Let f_i be the sum of n consecutive piles from i. Then f_(i+n)=T0-f_i. If not all f_i=B-1, choose a strict increasing crossing f_i<=B-1<=f_(i+1). If all are equal, antipodal piles agree; choose antipodes with maximal pile. Thus endpoints r,s have x>=t>=0, x>0, and x=t only if the latter maximum is chosen (then x>=2 since T0>2n). The two arms have n-1 interior piles each, masses m_A,m_B, with
    x+m_i>=B-1,  m_i+t<=B-1,  x+t+m_A+m_B=2B-2.       (1)
In the exceptional recut in Section 5 these same inequalities hold.

Allocate the tip t between arms with allocations 0,2 or >=4, and contract positive allocations to the far interior by e_i=F(allocation)>0, e_i=0 for zero allocation. Write e=e_A+e_B. If at most one negative message, its debt <=B-2-m_i-e_i<=x-1, so stack at r. Otherwise let delta_i=B-2-m_i-e_i-D_i. The root score is
    x-D_A-D_B=2-t+e+delta_A+delta_B.                       (2)
If it is nonpositive, classifying debts as small (<=3) or large (>=5) gives:
    both small: x<=6;
    one large i and one small: m_i+2e_i<=3;
    both large: m_A+m_B<=t-2e.                            (3)
For the mixed case combine x>=B-1-m_i with x<=B+2-2m_i-2e_i; for the last sum the two large-debt bounds. We also use the trivial mixed bound D_A+D_B<=B.

## 3. All tips except 1 and 3

For even t=0,2 equation (2) is positive. For t=4 split 2+2, so e_i=1. Failure forces both delta=0. The large zero-slack mass B-3 is excluded by m_i+e_i<=B-4; both effective arms are far singletons, hence both interiors originally empty. Assign all t to one arm instead, with only one possibly negative message, and stack.

For t=6 split 2+4, putting e=1 on an arm of mass >=2 if one exists. If both debts small and failure, x=t=6 and m_i=B-7,D_i=3. The e_i=2 arm has mass B-5 and delta=0, impossible. Mixed failure requires e_i=1,m_i<=1, hence both masses <=1 by our choice, and x>=2B-10>B. Both large require m_A+m_B=0; assign all t to one arm, the other empty. For even t>=8 split 4+(t-4); both e_i>=2, e=t/2. Small and mixed failures are impossible, and both large again require both interiors empty. This covers all even tips.

For t=5 assign it all to A (e_A=1). Failure forces delta_A+delta_B<=2. The unallocated B arm has m_B<=B-6, excluding the large alternative in the slack-at-most-two lemma. Thus it has a far singleton and at most two near pebbles. Assign t instead to B: effective far pile 2 and mass <=4, so neither alternative in that lemma holds; if its message is negative its slack exceeds two. Hence (2) is positive, or at most one debt occurs. This argument also simplifies the threshold-T five-tip case.

For t=7 give all to the smaller mass arm, e=2. Small failure impossible. Mixed failure requires the unallocated larger mass <=3, so total interior mass <=6, x>=2B-15>B. If both large, total mass<=3, x>=2B-12, while debt sum<=7B/4-6<2B-12 for B>=32.

For t=9 split 2+7 (e_i=1,2), placing e=1 on an arm of mass >=2 if one exists. Mixed failure forces both masses <=1, x>=2B-13>B. Both large require total mass<=3, x>=2B-14, debt sum<=7B/4-6. Strict inequality holds for B>32; at B=32 equality would require total mass 3, the e=1 arm attaining the ordinary minimum (originally empty), and the e=2 arm attaining its maximum debt (effective far pile 3 and all others zero, hence original mass 1). Contradiction.

For t=11,13 split 4+(t-4), both e_i>=2, e=(t-3)/2. For t=15,17 split 8+(t-8), e_i>=4,2 respectively. For t>=19 use the latter split, both e_i>=4. Small/mixed failures impossible, both large force total mass<=3. For t=11,13, x>=2B-18>3B/2-6 bounding debt sum. For t=15,17, x>=2B-22>5B/4-6. For t>=19, x>=t and x+t>=2B-5 give x>=B-2, while sum<=B-6. All strict for B>=32. Thus every t except 1,3 stacks.

## 4. Triple tip

Let t=3, x>=3, m_i<=B-4, m_A+m_B=2B-5-x. For a single outward delivery z in {1,-1} along A, clear the other short arm inward, cost K=C_A(z)-M_B. Final pile at s is 3+z; the formal remaining pile at r is x-K. The two deliveries represent distinct nonzero invariant classes. If the bipartite invariant is nonzero, its matching delivery is affordable whenever K<=x+2, because K congruent x then.

Q costs are always <=x+2: if high and the other short debt positive, sum<=2B-3-m_A-m_B=x+2; if low, sum<=3+(x-1)=x+2; if no debt, Q<=x. P costs similarly <=x+3. If a P cost equals x+3, both high-P and positive-other-debt bounds are tight, so P_A+m_A=B and other delta=0. Since m_B<=B-4, zero slack forces a far singleton m_B=1. Reverse the direction: P_B=B/2, and K'=P_B-M_A<=B/2+max(0,B-2-m_A)=B/2+B-2-m_A (m_A<=B-4). Meanwhile x=2B-6-m_A, so K'<x for B>=32. Thus both nonzero residue classes always have an affordable congruent candidate.

It remains zero invariant. Double outward deliveries (1,-1) and (-1,1) leave pile 3; both costs P_A+Q_B and Q_A+P_B are congruent x. Each <=x+4 by the high bounds and P_i<=x+1,Q_i<=x for x>=3, including low costs. If both fail, both equal x+3. We exclude this or stack inward.

First x=3 implies m_A=m_B=B-4, P_i<=4,Q_i<=3. Both double costs 6 force at least one P_i=4 (otherwise all four costs are 3, contradict P_i-Q_i nonzero mod3). This tight P arm is concentrated at positive far interior. Assign t=3 there: F(3)=0, and the far interior stays active. Both ordinary short arms have mass B-4 and negative debts <=1 (odd and <=2). Root score >=1.

Now x>=4. If P_A<=3, equality P_A+Q_B=x+3 forces P_A=3,Q_B=x>=4 and Q_B+m_B=B-1. High-Q tightness yields x=4,m_B=B-5,m_A=B-4. P_B<=5 and if high would be even 4, contrary P_B-Q_B nonzero mod3, so P_B<=3. Also Q_A<=3 (high bound would be <=3), impossible other sum 7. Hence both P high.

If both Q high, let p_i=B-m_i-P_i>=0 and q_i=B-1-m_i-Q_i>=0. Both failing equalities give p_A+q_B=p_B+q_A=1. All p_i,q_i in {0,1}; since P_i,Q_i even, p_i+q_i odd, so p_A=p_B and q_A=q_B=1-p_A. If p_i=1 then P_i=Q_i, impossible by residue. If p_i=0, P_i is tight and Q_i=P_i-2. Empty interior has P_i=B,Q_i=B/2, not this difference; the other high-P equality has P_i=4,Q_i=2, not high. Contradiction.

If exactly one Q low, say Q_B<=3, failure P_A+Q_B=x+3 and P_A<=x+1 implies (Q_B,P_A)=(2,x+1) or (3,x). In the second x is even, while P_B+Q_A even cannot equal odd x+3. In the first P_A=x+1,m_A=B-1-x, so P_A is tight. With x>=4, high-P tightness forces m_A=0,x=B-1 (P_A=4 would give x=3). Then Q_A=B/2,m_B=B-4,P_B<=4, so P_B+Q_A<=4+B/2<B+2=x+3. Contradiction.

If both Q low, both P_i in {x,x+1}, even. For odd x both P_i=x+1 and m_i=B-1-x, total identity forces x=3. For even x both P_i=x and Q_i=3. Write m_i=B-x-a_i, a_i in {0,1}. Total identity gives x=5-a_A-a_B; hence x=4 and one a=0, other a=1. The tight P=4 arm is concentrated far, and its ordinary inward message is nonnegative by Section 1. Assign t=3 to it, with F(3)=0 and active far interior; opposite short debt <=3 since mass B-5. Root score >=1. This exhausts t=3.

## 5. Singleton tip

Here x>1 by the cut choice, and m_A+m_B=2B-3-x. If an arm is empty and the other nonempty, assign the tip to the nonempty full arm (length n). Its mass m+1<=B-1 is greater than one; the zero-slack classification at length n excludes equality D=2B-2-(m+1)=x. Hence positive root score. Both empty is precisely the claimed bad configuration. Assume henceforth both nonempty.

First both m_i<=B-3, so x>=3. For each sweep deliver z=1 along one path and clear the opposite full path with effective tip 2 (contracted to increase its far interior by 1). Write M_i^+ for the short message with that increase. Both scores x-P_A+M_B^+, x-P_B+M_A^+ are >=0. Indeed P_i<=x since high P<=B-m_i<=x and low P<=3. For negative M_B^+ debt D_B<=B-3-m_B; if P_A high, P_A+D_B<=2B-3-m_A-m_B=x; if low, x-D_B>=B-m_A>=3. Symmetric.

If either score positive done. If both zero and either M_i^+ negative, its effective arm has zero slack (equality in the relevant debt bound is necessary in both high and low cases). Thus m_i=0 or B-4, by zero slack; the first was excluded, the second means original mass B-4 concentrated far. Assign tip 1 to this arm instead (F(1)=-1, far interior remains positive B-5). Its inward message >=-1: the nondecreasing G iteration starting at B-5 has k-1=n-2 positive-branch steps yielding floor((B-3)/2^(n-2))-2=1, followed by G(1)=-1. At all earlier steps input >=2, so this iteration formula applies. Opposite short debt <=B-2-m_j, and x=B+1-m_j, leaving at least 2.

Otherwise both M_i^+>=0, and zero sweep scores force M_i^+=0,P_i=x. If x>=4, high P bounds m_i<=B-x imply 2B-3-x<=2B-2x, impossible. Thus x=3,m_A=m_B=B-3. Each unaugmented short message M_i^0 is >=-1 by the debt bound, and nonzero mod3 because the augmentation by one far pebble changes the alternating arm sum by +/-1. A full arm with actual singleton tip has mass B-2 and length n, so the sharp large-debt bound rules out D>=5 (M>=-3). Assign tip to either arm: root score >=3-3-1=-1. The zero sweep scores imply invariant 0; any formal root score is therefore a multiple of 3, hence nonnegative. It cannot be zero: if full M>=-1 score>=1, and if full M=-3 score equals opposite M_i^0, nonzero mod3. Thus stacks.

Finally an arm has m_A=B-2. Assign actual tip to that long arm, of length n and mass B-1, with message >=-1 by the singleton-tip bound. Opposite short debt <=x-1 by (1), so score>=0. Failure (x>1) requires a negative opposite message, zero slack and full message -1. Zero slack gives either m_B=1 (far singleton), x=B-2, or m_B=B-3 all concentrated far, x=2. In the first, sweep along B with P_B=B/2, delivering 1. Opposite augmented short mass B-1>B-2 implies nonnegative message, and x>P_B, so stack.

In the second, label r=0,s=n, put the B arm on negative cyclic direction; its sole nonzero interior is v=n+1 with B-3. Its antipode u=1 lies on A and has pile c<=B-2. Recut at v,u. If c<=B-3, new x=B-3,t=c, interior masses 2 and B-1-c, satisfying (1). If c=B-2, reverse roles, x=B-2,t=B-3, masses 2,1, again (1). All t except 1 stack by Sections 3,4 (including t=3). If c=1, new t=1,x=B-3, masses 2,B-2; applying the previous long-arm singleton test, failure would require the mass-2 short arm to have zero slack, impossible (neither 1 nor B-3). Thus this recut stacks as well.

This leaves only the two antipodal piles (2B-3,1). They fail: the bipartite alternating sum modulo 3 is zero, so every final stack has at least three pebbles. Mark the singleton. At final vertex at distance d from the large pile, the marked lineage needs at least sum_{j=d+1}^n 2^j=2B-2^(d+1) distinct unmarked ancestors (distance-weight lower bound for each fused unmarked tree); two other final trees need >=2^(d+1) more. Only 2B-3 unmarked ancestors exist, contradiction. This proves the classification for n>=5.

## 6. Finite base and threshold corollary

The independent legal-move DP enumerates every labelled configuration of total T0 and T0+1, with no symmetry or cut reduction. It recursively explores every legal move, reducing mass by one, until a stack or frozen failure; a collision-free combinadic rank for the stars-and-bars representation indexes memoization by mass. Exact output:

    C4 total=7 configs=120 failures=0 exact classification PASS
    C4 total=6 configs=84 failures=6 exact classification PASS
    C6 total=15 configs=15504 failures=0 exact classification PASS
    C6 total=14 configs=11628 failures=6 exact classification PASS
    C8 total=31 configs=12620256 failures=0 exact classification PASS
    C8 total=30 configs=10295472 failures=8 exact classification PASS

The six failures in C4 are the four ordered (5,1) antipodal patterns plus the two (3,3) patterns. In C6,C8 there is exactly one obstruction for each choice of large-pile vertex. The code tests this pattern pointwise, not only the counts. It establishes the finite cases.

For n>=3 this classification itself implies the original upper at T0+1: any such configuration has a vertex with at least two pebbles. Its two possible moves produce distinct T0 configurations that differ by relocating one pebble between the two neighbors. If both successors were obstructions, their large pile (>=13) would have to be at the same vertex (distinct large locations cannot differ by only one pebble), and then the singleton would be at the same antipode, contradiction. At least one successor stacks. The known obstruction gives the lower threshold (and all smaller totals by descent or frozen singletons). Thus the companion is an alternate route to the original formula, not a new source problem.

**Status:** candidate rigorous structural strengthening, independently reviewed ingredient lemmas and exact finite check. The new extremal classification needs its own independent review and literature priority assessment; do not increase the original-problem count for it.
