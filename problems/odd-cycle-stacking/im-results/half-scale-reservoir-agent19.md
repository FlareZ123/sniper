# Half-scale reservoir and exact C15, C17, C19

Agent 19, 2026-12-02. Candidate proof, pending independent review; extends [dominant reservoir](dominant-reservoir-agent19.md).

**Theorem.** For n>=6 let B=2^n, A=B/2, T=5A-3. Every configuration of exactly T on C_(2n+1) with a pile x>=B+2 stacks. Hence an obstruction must have maximum <=B+1.

We use the last-exit scheduling criterion from [Agent 22](last-exit-cycle-algorithm-agent22.md): nonnegative integral move counts with prescribed balances are executable if each active vertex has a directed path in their support to a positive final pile. This permits signed transfers as components of a global move multiset.

## Inward messages
For an active arm of length k excluding root, mass m, inward message M, b=2^k, use F(s)=2s-3 for s<=1, F(s)=floor(s/2)-(s mod 2) otherwise. Empty suffix has message zero. The monotone lower envelope G replaces the high branch by floor(s/2)-1. The [arm mass lemma](arm-mass-localization-agent14.md) gives M>=3-2b, M<0 implies m-M<=2b-2, and for k>=2, m>=b-2 implies M>=-3.

**Fixed far pile two:** M>=3-b; M<0 implies m-M<=b-1; M>=0 implies m<=(b/2)(M+3)-2. Lower bound by iterating G from 1. Base k=1 is (m,M)=(2,1). Put b'=b/2, suffix m',M', near pile c>=0, s=M'+c. If M<0 then s<=1. For M'<0, m-M=m'-M'+3-s<=b'-1+3-M'<=2b'-1. For M'>=0, M' is 0 or 1; inductive positive bound gives m-M<=1.5b'+1 or 2b'-1 respectively. Former <=2b'-1 for b'>=4; b'=2 has M'=1. If M>=0 then s<=2M+3. For M'<0, m<=b'-1+s<=b'+2M+2<=b'(M+3)-2. For M'>=0, m<=(b'/2-1)M'+1.5b'-2+s<=(b'/2)(s+3)-2<=b'(M+3)-2.

## Outward inverse envelopes
With forward move count p>=1, backward count q>=0, delivery z=p-2q and source cost w=2p-q, least cost I(z)=2z+3 max(0,ceil((1-z)/2)). Cost is congruent to -z modulo 3 and can be increased by 3 (p+2,q+1) preserving delivery. For path d edges, interior piles c_i indexed by distance i from source, interior mass m, source cost C_d(z) delivers z at endpoint with every edge forward-active and interiors cleared. C_1(z)=I(z); C_d(z)=I(C_(d-1)(z)-c_1) with suffix indexed from its new source. Signed costs combine by last-exit. I(s)=2s for s>=1, I(s)<=s/2+3 for s<=0, I(s)>=2s, I(s)<=2 max(2,s).

For z=1,0,3 put alpha=I(z)/2=1,1.5,3 respectively, K=2alpha-6, b=2^d, C=C_d(z). Then C>=4 implies m+C<=alpha b; C<=3 implies m<=(3-C/2)b+K.

Base d=1 immediate. Put b'=b/2, suffix m',C', c>=0,s=C'-c. For C>=4, s>=2,C=2s. If C'>=4, m+C<=2(m'+C')<=2alpha b'. If C'=2, then c=0,C=4, m+C<=2b'+2alpha-2<=2alpha b'. If C'=3, m+C<=1.5b'+2alpha-c<=2alpha b'; only borderline alpha=1,b'=2 cannot have C'=3. For C<=3 and s=1, C=2,C'>=1. If C'>=4, m<=alpha b'-1<=4b'+K. Otherwise m<=3b'+K-1+(1-b'/2)C'<=2.5b'+K<=4b'+K. For s<=0, m<=m'+C'-2C+6. If C'>=4 this is <=alpha b'-2C+6<=(6-C)b'+K by (6-C-alpha)(b'-2)>=0. Otherwise C'>=2C-6 and 1-b'/2<=0, so m<=3b'+K+(1-b'/2)(2C-6)-2C+6=(6-C)b'+K.

For z=4 variants: C>=4 => m+C<=4b; C<=2 => m<=(3-C/2)b+2; C=3 => m<=2b. Base C=8. High from C'>=4 doubles bound; from C'=2 or 3, m+C<=2b'+6<=8b'. Low C<=2 and s=1: m<=4b'-1,2.5b'+2,2b'+2 for C'>=4,C'<=2,C'=3 respectively, all <=4b'+2. For s<=0 use m<=m'+C'-2C+6. If C'>=4 compare to (6-C)b'+2 via (2-C)(b'-2)>=0. If C'<=2 use C'>=2C-6 and coefficient 1-b'/2<=0 as above. If C'=3 bound 2b'+9-2C<=(6-C)b'+2 since (4-C)b'-7+2C>=0 for C<=2,b'>=2. Finally C=3 requires s=0,c=C'>=0. For C'>=4, m<=4b'; for C'<=2, m<=3b'+2<=4b'; for C'=3, m<=2b'+3<=4b'.

**High-output sweep refinement.** For z=3,4, if C>=4 and every inverse output high (>=4), C=zb-sum_(i=1)^(d-1) 2^i c_i. Otherwise C+m<=b+6 (b+4 for z=3). At a low-to-high transition, C'=2 or 3; envelopes give m+C<=b+6 for z=4 and <=b+4 for z=3 (C'=3 at b'=2 impossible; for b'>=4 use 1.5b'+6<=2b'+4). First low output at suffix length j>=2 requires mass at least 2z-1: linear formula until that step and I(s)>=2s there give C_j>=2^j z-2^(j-1)m_j. If m_j<=2z-2 this is >=4. Thus after low, m'>=5 or 7. Further high step preserves b+K' for K'=4 or 6 since m+C=2(m'+C')-m'-c<=b+2K'-m'<=b+K'. Later low-to-high restarts bound. For z=2, either all high and linear formula holds or a low output at j>=2 gives C<=3*2^(d-j)<=3b/4 by I(s)<=2 max(2,s).

## Tip reductions
Label arms L_i,R_i at distance i=1,...,n, seam L_n--R_n. Assume x>=B+2.

If either tip y>=15, cut complementary long arc leaving exterior tails lengths n-2 at r and 2 at tip. Maximum debts A-3,5 yield effective piles x'>=A+5,y'>=10. Short n-edge path lower message G^n(10)=3-A (G(10)=4,G(4)=1); root score positive. Hence both tips <=14 in obstruction.

If both empty, lengths <=n-1. One nonnegative message allows x to pay other debt B-3. If both negative, nonstackability implies T<=2B-4 by mass-loss caps.

If tip mass >=2, apply seam moves until exactly 2; total >2 always has pair. Reduced t'>=T-26>=2B+3 since B>=64. Up to reflection, tips (2,0) or (1,1). In (2,0) both messages >=3-B, so nonnegative one suffices; both negative gives t'<=2B-3 in obstruction by caps B-1 and B-2. In (1,1), send one outward to left tip, cost C=C_n(1); send one across seam using existing singleton, so right effective tip two with message M'>=3-B. If C<=3 or M'>=0, root score x-C+M'>0 (C<=B in latter). Otherwise C+m_L<=B+1 by inverse high envelope and m_R-M'<=B-2 by fixed-tip-two negative cap, counting effective extra pebble. Combined loss <=2B-1<t'.

Remaining L_n=0,R_n=1. If L_(n-1)>=2, move to L_n yields (1,1) with t'=T-1>2B. Thus L_(n-1) is 0 or 1. Write m_L,m_R,M_L,M_R original arm masses/messages. If m_R>=B-2, M_R>=-3 and M_L>=3-B, so x pays both. Therefore m_R<=B-3. Any sweep delivering one across seam yields right M'>=3-B and m_R-M'<=B-2 (fixed-tip-two negative cap, or m_R<=B-3 if M'>=0).

## Near singleton L_(n-1)=1
If m_L-1>=3, sweep outward to L_(n-1) delivering three (existing one, four required to relay one via L_n to R_n), then inward along right. Cost C=C_(n-1)(3). If C<=3 root score positive. Otherwise refinement gives C+(m_L-1)<=max(3A-(m_L-1),A+6)<=3A-3. Loss (C+m_L)+(m_R-M')<=3A-2+B-2=T-1, root positive.

If m_L-1<=2, use three residue terminal constructions from dominant-reservoir proof. Write U=C_(n-1)(1),V=C_n(1), K0=U+V (meet at L_n), Kb=V-M_L (finish R_n), Ka=U-M_R (finish L_(n-1)), each final pile two. Distinct modulo 3: common shift -M_L-M_R plus 0,2(-1)^n,2(-1)^(n-1), via I(z)=-z mod 3 and inward alternating sums. U+m_L<=A+1,V+m_R<=B+1 by inverse envelope (if low cost use m_L<=3,m_R<=B-3). Set q=m_L+m_R. K0+q<=A+B+2, Kb+q<=B+1+max(B-2,m_L)<=2B-1, Ka+q<=A+1+max(2B-2,m_R)=T+2. All <=T+2. Pick unique K congruent to x mod 3, hence K<=x. Add surplus multiple of three to first outward edge's cost preserving delivery and positive forward arcs; last-exit yields stack.

## Near empty L_(n-1)=0
If M_R>=0, x pays left debt A-3. If both negative, obstruction implies T<=A-2+2B-2=T-1. Thus M_L>=0,M_R<0,m_R<=B-3.

Sweep via L_(n-1) delivering four there, C=C_(n-1)(4), interior mass m_L. If C<=3 root positive. If C>=4 and some inverse output low, C+m_L<=A+6<=3A-3. Otherwise C+m_L=4A-sum(2^i-1)c(L_i)<=4A-m_L-2 sum_(i>=2)c(L_i). If m_L>=A+3, or m_L>=A-1 and at least two deeper pebbles, this <=3A-3. In both high cases adding right loss B-2 gives <=T-2, sweep stacks.

Remaining m_L<=A+2 and if m_L>=A-1 at most one deeper pebble. Use three final piles k=1,2,3 at R_n: clear left inward M_L, deliver k-1 outward on right. Costs K_k=C_n(k-1)-M_L have three distinct residues by I(z)=-z mod 3. For k=2, C_n(1)<=B<=x. For k=1 either C<=3 or K1+q<=1.5B+1+m_L-M_L<=2B+3<=T+2. For k=3 low output gives C<=3B/4, otherwise C<=2B-2(m_R-1). Thus K3+q<=2B+2-m_R+m_L-M_L<=T+2 if m_L-M_L-m_R<=A-3. For m_L<=A-2 automatic. Otherwise m_L in [A-1,A+2] with at most one deeper pebble. If none, M_L=F(m_L)>=(A-4)/2>=4. If one, c(L_1)>=A-2, singleton depth d<=n-2 sends 3-2^d>=3-A/2 into L_1. Effective s>=A/2+1, so M_L>=A/4-1>=4. With m_R>=1 the condition follows. Pick congruent K, add surplus multiple of three. QED.

## Finite exact orders
Combine theorem with Agent 22 lower bound T and completed exhaustive integer box searches (maxima <=B+1 only). Original checker for n=7, improved pair-cap checker for n=8,9. Each line: n T range nodes propagation affine exact fail.
```
7 317 22..90 6390571 1956742 1238543 1 0
7 317 91..130 10704563 3708888 1642948 446 0
8 637 38..180 3255341 1169955 457709 7 0
8 637 181..260 3354579 1184778 492412 100 0
9 1277 68..200 1914341 591251 365920 0 0
9 1277 201..300 1133309 376513 190142 0 0
9 1277 301..400 2672409 824403 511789 13 0
9 1277 401..475 2380479 741713 448492 35 0
9 1277 476..513 1799521 516158 383511 92 0
```
All binary leaf counts equal (nodes+1)/2; no failed leaves. Thus stack(C15)=317, stack(C17)=637, stack(C19)=1277 subject to independent review. C21 onward open.

### Pair-cap checker
Extension of [original integer box proof](odd-cycle-box-agent19.md), code ../sims/odd-cycle-paircaps-agent19.cpp. For root r and cut, opposite arm lower q, required target message z=1-l_r-q. At depth i suffix lower h_(i+1), invG(z)=ceil((z+3)/2) if z<=-1 else 2(z+1). Any positive c_i>=max(1,invG(z)-h_(i+1)) guarantees positive root score via monotonic G on nearer active vertices. Cap u_i<=max(0,invG(z)-h_(i+1)-1), then set z=invG(z)-l_i and proceed. Earlier lower bounds remain valid after tightening. Use F for singleton intervals, otherwise G/H lower/upper including zero when inactivity possible. For affine integer slope numerator A in [2,8], exact intercept min(4F(s)-As) over integer interval [L,U] attained in {L,U,U-1} intersect interval: low branch nondecreasing, high branch separately on each parity nonincreasing. Inactive zero >=F(0). Dyadic S=4^(2n), balanced affine arm lengths <=n, absolute input bound M=max(2T,3*2^n+3), intercept absolute <=16M+12. Total affine bound 2(2^n-1)S(4M+3)+TS2^n<2^63 for n<=9 and T=5*2^(n-1)-3. Unbalanced message/inverse bounds also fit signed 64-bit for n<=9. C17 uses same version except N bound increased from 17 to 19. Replay each listed n,T,lo,hi with corresponding checker.

Finite-order advance and all-order structural reduction, not resolution of original all-order problem. No claim of independently certified novelty.
