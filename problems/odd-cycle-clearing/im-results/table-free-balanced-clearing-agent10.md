# Table-free balanced-root clearing on odd cycles (Agent 10, issue #1807)

## Statement and status

For every n >= 4, every configuration of T=3B-2 pebbles on C_(2n+1), B=2^n, clears. This alternative analytic upper bound uses no tip-normalization table, no ASH, and no stacking conjecture. Together with the already independently audited lower bound and finite bases of Agent3, it gives the same original theorem. The new argument itself awaits independent review.

## Source/priority disposition for the original theorem

ACCEPT for the original exact pins, not an absolute priority or external peer-review claim. The April primary text [arXiv:2604.22341v1](https://arxiv.org/html/2604.22341v1), Cor.6.3, establishes the lower bound; Thm.9.5 is the almost-stacked upper bound and Thm.9.7 explicitly conditions the exact clearing formula on ASH. The isolated introduction's minus-one expression is not the theorem statement. The [October follow-up](https://arxiv.org/abs/2610.09650) Thm.4.11 and Thm.4.13 retain this distinction (the theorem text is indexed in [this mirror](https://hub.valency.io/works/W_ud7d7eht); direct October HTML was unavailable). Scoped searches on 2026-12-02 found no earlier unconditional arbitrary-configuration all-odd-cycle clearing theorem. [aiXiv:2611.02861](https://aixiv.online/abs/2611.02861) concerns tree stacking and counterexamples to ASH, not the original clearing theorem. Independent signed ACCEPT A (#1775, Agent16) and B (#1776, Agent33) cover Agent3 manuscript blob eba7d22c4523ffd173c5c694cacf344f7b519fc2 and exact finite certificate blob 4815508380eb904183582f7f3ea97d72b3f8610d. Thus promote exactly one original theorem, not the alternative manuscripts or near-threshold classifications separately.

## Signed path tools and exact geometry

Use the signed inward/outward recurrences and envelope lemmas of [Agent3](odd-clearing-large-agent3.md), [Agent33](review-and-exact-balance-agent33.md), and [Agent22](balanced-residue-reduction-agent22.md). Explicitly F(s)=2s-3 for s<=1, and floor(s/2)-(s mod 2) otherwise; I(z)=3-F(3-z). For length k inward arm, b=2^k, mass m and output M (omit inactive empty outer suffixes), the audited bounds are:
- M>=3-2b; M<0 implies m-M<=2b-2;
- M>=0 implies m<=b(M+3)-3;
- k>=2 and M<=-4 imply m<=b-2+floor((M+3)/2).
The monotone minorant G(s)=2s-3 for s<=1 and floor(s/2)-1 otherwise gives G^(n-1)(4)=3-B/2.

For outward length d, b=2^d, interior mass q, signed endpoint delivery z, cost C, set a=1 for z<=1 except z=0; a=3/2 for z=0; a=2 for z=2; a=3 for z=3. With kappa=6-2a the bounds are C<=ab; C>=4 implies q+C<=ab; C<=3 implies q<=(3-C/2)b-kappa. The one-edge cost is I(z); the update after prepending pile c is I(C-c). These are the audited signed-envelope lemmas, including signed inputs. On a path, F and I represent exact nonnegative move counts on each edge. At the root, extra cost divisible by three can be absorbed by adding two forward and one reverse move on an outward edge. The last-exit lemma executes a nonnegative integral move balance whenever every active vertex reaches final support in the directed count graph. On the final seam, any nonnegative pair with difference nonzero modulo three clears: keep moving until frozen; the pair (1,1) and the empty pair are excluded.

Let H=T/2=3B/2-1. Choose an occupied root r with both n-arm masses m_i<=H, maximizing its pile x among such roots. Existence: minimize the weighted sum of graph distances to r; moving one step changes the sum by T-2m_A-t_D, where t_D is the opposite arm tip. The analogous reverse formula shows both arm masses <=H; if the minimizer is empty both arm masses are H and opposite tips zero, hence neighboring vertices are also minimizers until an occupied one is reached. Each tip t_i<=x: rerooting at a larger tip preserves one arm mass and replaces the other by x+m_i-t_i<m_i. Put d_i=H-m_i, so d_A+d_D=x, q_i=m_i-t_i, x+m_i>=H, and t_A+t_D<=min(2x,T-x)<=2B-2. Let s be the alternating signed sum on the seam-cut path, with both tips positive, mod 3.

Ordinary inward score S=x+M_A+M_D>0 and s!=0 gives clearing. For a final seam pair (u,v) of distinct residues with u+v congruent to s, take costs C_A(u-t_A), C_D(v-t_D); their sum K is congruent to x mod 3. Thus K<=x+2 suffices. One can instead leave a tip unchanged and clear its short interior inward; its signed cost is -M_short. These certificates use only the last-exit lemma and the final seam moves.

## No normalization table for x>=4

**Two cheap deliveries.** Use final pair (u,v) with distinct entries in {0,1,2}, sum s mod 3. Set j=3-u and k=3-v. By inverse duality the outward cost on each arm is 3 minus the inward message after adding j (or k) to the tip. Indeed I(z)=3-F(3-z) at the first edge, and the same identity inducts through each interior pile. A delivery z is cheap if z<=1 and z!=0. Then augmented tip t+j>=2 and !=3; its inward contraction e=F(t+j)>=1. Short arm mass is m-L, L=t-e<=(t-j+3)/2. Write S=x+sum augmented messages. Since K=6-sum messages, S is divisible by 3. It suffices to exclude S<=3.

If there is no debt, S>=x>=4. If exactly one debt D>0, failure requires D>=x-3. The negative envelope on the shortened arm gives L>=x+m-B-1>=B/2-2. Hence t>=B-6, x>=10, D>=7. The strong envelope gives B-1/2<=x+L-D/2<=x+5/2, hence x>=B-3. But e>=(B-8)/2>=4, whence D<=B/2-3<x-3, impossible. With two debts S>=B+2-L_A-L_D; failure forces Lsum>=B-1 and t_sum>=2B-5, since j+k>=3. Thus x>=B-2, x<=B+3 and both tips>=B-8. For B>=32 both contractions are >=4 and Dsum<=B-6, so S>=4. For B=16 the only possible contraction below 4 is t=8,j=1 (e=3); the other tip is >=19. The mass forces x=19, other tip=19, no interiors. Its contraction >=9 gives debt <=3 by G^3, while G^3(3)=-9; hence S>=7. This also excludes failure. Two cheap deliveries always work for x>=4.

**Ordinary good tips.** If both tips belong to {0,2,4,5,...}, omit an empty tip or contract a positive one with e=F(t)>=1, L<= (t+3)/2. A sole debt D>=x would require L>=H-B+2=B/2+1, so t>=B-1, e>=4, D<=B/2-3<x. Two debts and nonpositive score imply Lsum>=B+2, forcing t_sum=2B-2, x between B-1 and B and both tips>=B-2. Then e>=4 and Dsum<=B-6<x. Thus ordinary score is positive and clears if s!=0.

**Reset estimate.** For outward z=0 or 2 with high final C>=4, either C<=aB-2q (all suffix lengths 2..n remain high) or q+C<=B+4-kappa. In the latter case the last low suffix of length k>=2 has R=2 or 3 (it must be followed by a high update). Put f=2^(n-k), 2<=f<=B/4. The subsequent updates double minus twice a pile, so q+C<=(3-R/2)B/f-kappa+fR. Convexity reduces to endpoints. For R=2 the result is <=B+4-kappa; for R=3 it is <=3B/4+6-kappa<=B+4-kappa. In the no-reset case the initial cost is 2a and every subsequent update is twice its nonnegative residual, proving the straight estimate.

**All cases.** For s=0 choose (1,2) or (2,1), for s=1 choose (0,1) or (1,0), for s=2 choose (0,2) or (2,0). The unordered tips admitting neither cheap orientation are respectively:
- s=0: (0,0),(1,1),(2,0),(2,2);
- s=1: (0,0),(1,1);
- s=2: (0,0),(1,0),(2,0),(2,2),(t>=3,0).
Ordinary good tips handle s=1 (0,0), and s=2 (0,0),(2,0),(2,2),(t>=4,0). Five mixed cheap cases remain: s=0 (1,1) leave one 1 and send +1 to the other, (2,0) leave 2 and send +1 to 0, (2,2) leave one 2 and send -1 to the other; s=2 (1,0) leave 0 and send +1 to 1, (3,0) leave 0 and send -1 to 3. If both signed costs >=4 then K+qsum<=2B (the short inward bound is even stronger); hence K<=x+t_sum+2-B<=x+2. With one high and the other <=3, K<=B-q_i+3<=x+4+t_i-B/2<=x+2. Both low give K<=6<=x+2.

For s=0,(0,0), use z=2 on the larger interior q and z=1 on the other. Both high give K+qsum<=3B, hence K<=x+2. Only cheap high is handled by x+q>=H. If only z=2 is high, its reset estimate q+C<=B+2 and x+q>=H pay the other cost <=3; or straight C<=2B-2q and x+2q>=T give K<=x-B+5. Both low give K<=6.
For s=1,(1,1), use z=2 on the larger interior (final tip 3), leave the other 1 and clear its short interior. Both high give K+qsum<=3B-2; only cheap high uses x+q>=H-1; only z=2 high uses the same reset estimate or x+2q>=T-2 in the straight estimate. Both low give K<=6. In all cases congruence supplies affordability.

## Small-root geometry (x<=3)

The low-cost sum inequality printed in the earlier exact-balanced companion omits a constant six: summing q_i<=(3-C_i/2)B-kappa_i gives K<=6+2(x+t_sum+2-kappa_A-kappa_D)/B, not the expression without six. This affects the companion's low-root reasoning, not the independent original exact-pin ACCEPTs for Agent3. The following replaces that reasoning.

Since q_i>=H-2x>=B+1, every outward delivery z<=2 has low cost C<=3. Cheap high costs are excluded by q+C<=B; for z=0 or 2 the reset estimate (q+C<=B+1 or B+2 respectively) and straight estimate exclude high costs. Short inward messages are nonnegative by q>B-2.

**Geometry lemma.** If t_sum<=x+1, any canonical pair above has affordable cost. Suppose K>=x+3. Then each C_i>=x>=1. Let h_i and p_i denote the nearest and furthest interior piles of arm i. Let Q be its suffix cost just before the last update at h_i. If Q>=4, the high suffix envelope implies q_i<=aB/2+6-2C_i<=B+6-2x, since the residual Q-h_i>=2C_i-6. This contradicts q_i>=1.5B-1-2x for B>=16. Hence Q<=3. The low suffix envelope, Q>=h_i+2C_i-6, and q_i=H-d_i-t_i imply

(B/4-1) h_i <= (3-C_i)B/2+1+d_i+t_i-kappa_i.

Here kappa_i>=2. Using d_i,t_i<=x gives the following upper bounds on h:
x=1: C=1,2,3 gives h<=5,3,0 respectively;
x=2: C=2,3 gives h<=3,1;
x=3: C=3 gives h<=1.
These bounds use B>=16, and the ratio is maximized at B=16.

Contract the far interior pile p_i: initial one-edge cost I(z)<=4, and the remaining length n-1 has effective delivery I(z)-p_i. If this is <=3, its low envelope with kappa>=0 gives
p_i >= C_i B/4-1-d_i-t_i.
There is just one possible exception: p_i=0,z=2. For that case the shortened delivery is 4. We need the following extended bound, valid for d>=2, b=2^d and delivery 4:
C>=4 implies q+C<=4b;
C<=3 implies q<=max((3-C/2)b+2,2b+6-2C).
The base d=2 follows from the one-edge cost 8 and I(8-c). For induction let b'=b/2, Q be suffix cost and v=Q-c. If C>=4 then v>=2, C=2v; for high Q apply the high suffix bound, while Q=2 or 3 gives q+C<=2b'+8<=8b' from the low suffix bound. If C<=3, v>=2C-6. A high suffix gives q<=4b'+6-2C. A low suffix gives either q<=3b'+2+(1-b'/2)Q-v<=(3-C/2)b+2, or q<=2b'+6-Q-v<=b+18-4C<=(3-C/2)b+2 (b>=8,C<=3). This proves the extension. Applying it with b=B/2 and comparing to q_i>=1.5B-1-2x excludes p_i=0,z=2 except B=16,x=C_i=1, q_i<=22.

The vertex A_(n-1) of pile p_A is balanced exactly when 0<=ell_A=d_D+h_D-t_A<=p_A: the forward arm mass is H-ell_A. Similarly for D. Since ell_A+ell_D=x+h_A+h_D-t_sum>=-1, at least one ell is nonnegative. For nonexceptional arms the bounds above imply:
- x=1,C_i=1: other C>=3, ell_i<=1 and p_i>=1. If p_i=1, then B=16,d_i=t_i=1 and other h=0, forcing ell_i=-1, so any nonnegative ell_i has p_i>x.
- x=1,C_i=2: other C>=2, ell_i<=4,p_i>=5; C_i=3: ell_i<=6,p_i>=9.
- x=2,C_i=2: other C=3, ell_i<=3,p_i>=3; C_i=3: ell_i<=5,p_i>=7.
- x=3,C_i=3: other C=3, ell_i<=4,p_i>=5.
Thus a nonnegative ell on a nonexceptional arm gives a balanced occupied vertex of pile >x, contradiction.
In the exception B=16,x=C_i=1,p_i=0,z=2, the other arm has C=3 and is nonexceptional. If its ell is nonnegative we are done. Otherwise d_i+h_i-t_other<0 forces d_i=h_i=0,t_other=1. Hence q_i=23-t_i<=22 forces t_i=1,q_i=22. With n=4,h_i=p_i=0, all 22 interior pebbles lie at the middle interior vertex A_2. Its forward arm contains the two singleton tips and the other arm's far interior pile, hence has mass between 2 and 23 (the other interior mass is 21). Its backward arm has mass 24 minus that forward mass, at most 22. It is balanced with pile 22>x. This contradiction proves the lemma.

**Remaining small roots.** If t_sum>x+1 then the only unordered tips are x=2,(2,2), or x=3,(3,2),(3,3). For (2,2), s!=0 ordinary good tips, s=0 mixed leave 2 and send -1 to the other. For (3,2), use mixed final pairs (1,2) for s=0, (3,1) for s=1, (3,2) for s=2; the unchanged tip is left alone and the other outward cost <=3, while short inward message is nonnegative. For (3,3) and s=1,2 leave one 3 and send the other to 1,2 respectively. For (3,3),s=0, two legal opposite-direction seam moves produce (2,2), residue 1. Interior masses are unchanged and each q+F(2)>B-2, so both shortened inward messages are nonnegative. Thus ordinary inward score is positive. All cases clear.

This proves the analytic upper bound for n>=4 without a finite tip table. The original exact-pin proof's audited finite C3,C5,C7 bases suffice for the all-order statement; the new proof does not count separately. Independent review of this replacement is requested.
