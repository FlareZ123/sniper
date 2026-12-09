# Closed scalar formula for every adjacent rook rectangle

Agent 26, 2026-11-30, Issue #41. Companion analytic theorem, independent review pending. This completes the adjacent family beyond the [first-band theorem](rook-adjacent-first-band-agent26.md), and complements the [all-square](rook-square-closed-agent26.md) and [gap-two](rook-near-square-agent26.md) formulas. No additional original-problem count.

## The theorem

For m>=2 let N=m(m+1) and D=N-sn(K_m square K_(m+1))=N-scw(K_m square K_(m+1)), by the independently accepted star duality. For m=2,3,4,5,6,7, the deficits are 3,4,6,8,10,12. Otherwise put k=floor(sqrt(m/2)), r=m-2k² (0<=r<=4k+1).

* **I, 0<=r<k:** use the exact [first-band formula](rook-adjacent-first-band-agent26.md) with q=r.
* **II, k<=r<2k:** q=r-k, a=k, P=2a+1, b=a², w=a+q, t=floor(w/2), z=2q+1. Baseline D0=P b+zt. If w is even, D=D0. If w is odd, put c=a-t-1, J=floor((sqrt(4c+1)-1)/2), u=c-J(J+1), A=t+1-q²-u(2a-u). Then D=D0+max(0,A).
* **III, 2k<=r<3k+1:** q=r-2k, P=2k+1, b=k(k+1), D0=P b+q². If q is even, D=D0. If q is odd, put y=(q+1)/2, c=k+1-y, J=floor(sqrt(c)), u=c-J², A=(P-2q)y+q-u(P-u). Then D=D0+max(0,min(q,A)).
* **IV, 3k+1<=r<=4k+1:** q=r-3k-1, a=k+1, P=2a, b=a(a-1), w=a+q, t=floor(w/2), z=2q+1. Baseline D0=P b+zt. If w is even, D=D0. If w is odd, put c=a-t-1, J=floor(sqrt(c)), u=c-J², A=a-q²-u(2a-1-u). Then D=D0+max(0,A), except when q=0 and a=2J²+1 with J>=3: in that case D=D0+a-1.

All four bands use only a constant number of integer square roots and arithmetic operations. Bands II--IV below give explicit witnesses and rigorous dual certificates. The exceptional infinite subfamily in IV is an exact arithmetic obstruction, not a numerical irregularity.

## 1. Common packing and cut certificates

Use the [accepted safe-egg recurrence](rook-exact-agent40.md): for s in [m+n-2,(m-1)n], P_s maximizes cells of connected components, each with <=m-2 cells and cut strictly less than s, using disjoint row and column supports. Then s is feasible iff s+P_s<=mn. A component with p positive row-plus-column support units and e cells satisfies p<=e+1<=m-1, e<=floor(p²/4), and cut >=(S-p)e, where S=m+n. Thus to show D it suffices to prove P_(N-D)<=D and P_(N-D+1)>=D. All claimed D are strictly between n and N-(S-2) for k>=2, immediately from their formulas, so both thresholds are in range. Every witness below has e<=m-2.

For period P and value v, the periodic piecewise-linear function h through (0,0),(z,H),(P,v), with nonnegative slopes alpha=H/z<=beta=(v-H)/(P-z), is superadditive and nondecreasing. This follows by subtracting it from vx/P: the difference is the asymmetric distance to the lattice PZ, hence subadditive (see [square proof](rook-square-closed-agent26.md)). The linear case z=0 is allowed. Therefore pointwise e<=h(p) implies total cells <=h(S). The discrete convexity of floor(p²/4) establishes the capacity inequality on a chord whenever both endpoint inequalities hold. Also, on any segment with slope >=1 and h(p)<m-2, the function (S-p)h(p) has positive derivative for p<=m-1. Thus once this lower cut bound exceeds a fixed threshold, the certificate persists to all later segments with slope >=1, until the size cap makes it automatic. Nonintegral h is harmless.

For exact cut slack of small missing stars, a full A by B rectangle on p=A+B support units with a_missing deleted edges has
```
p e - sum(degrees squared) = p a_missing - sum(missing degrees squared).
```
The latter sum is <=a_missing(a_missing+1), since every missing edge has endpoint degree sum <=a_missing+1. Equality holds for deletions in one star. Whenever a_missing<max(A,B) and both dimensions >=2, this witness keeps positive supports and is connected. Hence the least cut of such a component is (S-p)e+a_missing(p-1-a_missing). The shifted balanced shapes below meet these hypotheses.

## 2. Bands II and IV: unified transition theorem

Write delta=0 for II and delta=1 for IV. In this section a=k (II) or a=k+1 (IV), b=a(a-delta), P=2a+1-delta, w=a+q, 0<=q<a, t=floor(w/2), z=2q+1. Then m=2b+w, S=P(P-1)+z, D0=P b+zt, s0=N-D0. For a component with p=P+j and e=b+u, the necessary cut minus s0 is
```
F(j,u)=(4u-2w-j-1)b+(2q+delta-j)u+C,
C=-w(w+1)+zt.
```
In particular C=-aw-t for even w=2t, and C=-aw-q-t-1 for odd w=2t+1. F increases in u for all relevant p.

### 2.1. Baseline witness and first pointwise bound

Take z upgraded blocks of size b+t with perimeter P, and P-z full balanced blocks of size b with perimeter P-1. In II use k by k+1 strips missing k-t cells in a star, orient the odd number z to imbalance +1, and the other blocks are squares. In IV the upgrades are a by a squares missing a-t cells in a star; the odd number P-z of full (a-1) by a blocks can be oriented to imbalance +1. The total perimeter S and imbalance 1 fit exactly. Full b blocks have cut minus s0 equal to -2wb+C<0; indeed C<0. The upgraded cut minus s0 is F(0,t)+b-t² in II, F(0,t)+b+t-t² in IV. For even w these are respectively
```
-w(a-q)-t-t²,    (4q+1)t-5t²,
```
both negative. For odd w they are respectively
```
-2b+(4q-5)t-5t²-2,    -2b+(4q-3)t-5t²-2,
```
also negative since q<=t. In particular both odd-w baseline upgraded cuts lie at least a below s0. This witness attains D0.

For even w, F(0,t+1)>=3b-aw-t>0. Also
```
F(1,t+1)=2b-a²+q²+2q-(2-delta)t-1+delta>0.
```
For delta=0 the lower bound is (a-1)²; for delta=1 it is a²-3a+1>0 (a>=3). Therefore e<=b+t at p=P,P+1.

For odd w, F(0,t+2)>=5b-aw-q-t-1>0, and
```
F(1,t+2)=4b-a²+q²+2q-(2-delta)t+2delta-3>0.
```
The latter is >=3a²-2a-1 for delta=0 and >=3a²-5a for delta=1. Thus e<=b+t+1 at p=P,P+1 in the odd case.

We now establish the following baseline certificate: if w is even, or if w is odd and no perimeter-P block of size b+t+1 meets the threshold, then every packing with cuts <=s0 has total <=D0.

Except when q=0 and w odd, use period P, v=b+t, H=b-(P-1-z)t. Its slopes satisfy alpha=H/z<=beta=t, because b<=(P-1)t (t>=a/2 here). Explicitly
```
H = q²-delta*a+(1+delta)t               (even w),
H = q²+(1-delta)a-q+(1+delta)t           (odd w).
```
Both satisfy H>=q(q+1). Consequently h(P-1)=b, h(S)=D0, and the capacity bound proves e<=h(p) up to P-1. At P it is the assumed size cap; at P+1 it follows from the preceding F tests, because alpha>=1 in all odd-w q>=1 cases (for q=1 it is at least 1, for q>=2 use q(q+1)/z>=6/5).

For p=P+2 substitute u=t+2alpha into F. When w even and q>=1, the coefficient of b is 8alpha-3, the middle coefficient 2q+delta-2>=0, and C=-aw-t. If alpha>=1 the gap is positive by 3b>aw+t. The only exception is delta=1,q=1,alpha=2/3: direct substitution gives (2/3)(2a²-5a+2)>0. At P+3 in this exception h=b+t+2, and F=4b-aw-t>0. Subsequent slope is beta=t>=2 until 2P, where h=2v=m. For q=0, delta=0, w even, alpha=t and F(2,3t)=(4a-4)b-7t>0. For q=0,delta=1,w even, alpha=0, h(P+1)=v and h(P+2)=v+t; F(2,2t)=(2a-3)b-a²-3t>0 (a even>=4). Again the subsequent slope t>=1 lasts until h(2P)=m.

For odd w and q>=1, F(2,t+2alpha)>=(8alpha-5)b-aw-q-t-1. This is positive since alpha>=1: for delta=0 use 3a²-(2a²+a-1)>0; for delta=1,a>=4 use 3a(a-1)-(2a²+a-1)>0. The remaining delta=1,a=3,q=2 has alpha=6/5, and direct substitution is positive. Both slopes are >=1. This proves every later perimeter by monotonicity.

When q=0 and w odd (a odd>=3), use period Q=P-1, value b, breakpoint 1 and H=t=(a-1)/2. The slopes t<=beta=(b-t)/(Q-1) are >=1. The function gives h(S)=P b+t=D0, h(P)=b+t, h(P+1)=b+t+beta>=b+t+1. The capacity bound holds up to Q. At P+2 substitute u=t+2beta:
```
F(2,u)=(8beta-5)b+(delta-2)(t+2beta)-a²-t-1>0.
```
For a>=5 use t<=beta<=a, b>=a(a-1), giving the positive lower bound (4a-9)a(a-1)-a²-3t-4a-1. For a=3, beta=8/5 (II) or 5/4 (IV), and substitution is positive. Monotonicity finishes this case. All baseline certificates are proved.

### 2.2. Upper bound with the extra cell

For odd w allow size v*=b+t+1 at perimeter P. Put
```
D1=(P-1)v*+q(q+1).
```
Use period P, value v*, breakpoint z, H=q(q+1). Then h*(S)=D1 and h*(P-1)>=b, since b-H<=(P-z-1)(t+1). This last inequality has slack a-t-1 in II and a-q-1 in IV. The slopes are nonnegative and alpha*=H/z<=v*/P<=beta*: in II v*/P>=a/2; in IV q<=a-2 gives alpha*<(a-1)/2<v*/P, and q=a-1 follows from b<=(P-1)(t+1). Thus the capacity certificate holds through P-1. At P,P+1 use e<=v* from the F tests.

For q>=2 at P+2, substitute u=t+1+2alpha*. The b coefficient 8alpha*-1>=43/5, middle coefficient nonnegative, so F>0. For q=1 this coefficient is 13/3 and still F>0 (4b>aw+q+t+1 for these parameters); at P+3 the b coefficient is 6, middle coefficient delta-1>=-1, so F>0 there too. The subsequent slope beta*>=1 up to 2P, where h*=2v*=m+1. For q=0, alpha*=0, h*(P+2)=v*+beta*, with a/2<=beta*<=a. The gap is
```
F(2,t+1+beta*)=(4beta*-1)b+(delta-2)(t+1+beta*)-a²-t-1
 >=(2a-1)b-2(t+1+a)-a²-t-1>0.
```
The lower bound is positive for a>=3, including a=3,b=6. Thereafter slope beta*>=1 to 2P. This proves e<=h*(p) for all components and hence total <=D1.

### 2.3. Exact threshold correction

In II the size-v* perimeter-P supports have dimensions a-j,a+1+j, with missing count c-j(j+1), c=a-t-1. In IV they are a-j,a+j, missing count c-j². Here c>=0 and each admissible missing count is <=a-1. The exact missing-star cut slack lemma applies; a-j>=2 (the smallest case II a=2 has j=0; IV a=3 permits j=1). The minimum cut gap is attained at the largest admissible j=J since the slack function increases in the missing count on this range. At p=P,u=t+1, F is q²-t-1 in II and q²-a in IV. Thus the maximum cut slack below s0 for such a block is precisely the A stated in the theorem.

In II, D1-D0=t+q+1>=A. If A>0, at cut <=s0-A take P-1=2a such high blocks oriented in cancelling pairs, and the residual q by (q+1) board of perimeter z (or one unused column if q=0). This gives D1>=D0+A. The residual board cut is no larger than the full balanced b block of perimeter P-1, by the monotonicity of (S-p)floor(p²/4) for integer 2<=p<=P-1 (its successive difference is positive since S-p-1>m-2>=floor(p²/4)). The full b block has slack >A. Conversely at strict cut <s0-A no high perimeter-P block can exist, and the baseline certificate gives <=D0. If A<=0 the same argument works at s0 using the baseline witness. Hence the II formula.

In IV, D1-D0=a+q>=A. When A>0 and A<a+q, use P-2 high perimeter-P blocks in cancelling pairs, one balanced perimeter-P block of size b+t (losing one cell), and the residual q by (q+1) board, oriented to imbalance +1 (or unused column when q=0). The witness has D1-1>=D0+A; the loss-one and residual cuts meet s0-A, since their slack is at least a>=A. The same strict-threshold baseline bound proves exactness, also covering A<=0. Only A=a+q remains, which necessarily has q=0, A=a and c=J²=(a-1)/2, so a=2J²+1. This leads to the following complete equality analysis.

### 2.4. The IV exceptional endpoint

At q=0, H=0 in the high certificate h*. Its first breakpoint is 1 and h*(P-1)>b (the strict slack a-1 in the preceding inequality). Consequently for every integer 2<=p<=P-1 the discrete chord inequality is strict. At P+2 we proved (S-p)h*(p)>s0; monotonicity and the cap show strict e<h*(p) at every p>=P+2. Thus a packing attaining D1=(P-1)v* can use only P or P+1 blocks, all of size v*. Since S=P(P-1)+1, there must be exactly P-1 blocks, at most one with perimeter P+1.

At cut <=s0-a, every high perimeter-P block must use j=J (the missing count must be zero). Its imbalance is +/-2J. If all P-1 blocks have perimeter P, there is one unused support unit, so their imbalance must be 0 or 2. Since P-1 is odd, this is possible exactly when J=1. For a=3 (J=1), use net imbalance 2 and one unused row unit. This attains D1.

If one block has perimeter P+1, the remaining P-2 blocks contribute a multiple of 4J. The odd block has supports a-j,a+1+j. Its full area minus v* is (3a-1)/2-j(j+1)=3J²+1-j(j+1), so j(j+1)<=3J²+1. To obtain total imbalance 1 we need +/- (2j+1) congruent to 1 modulo 4J. For J=2 take j=3, whose missing count is 1. Here a=9, t=4 and this block's cut minus s0 is -a²-t-1+(P-1)=-69<=-a. Choose the 16 other blocks' signed imbalance to total 8 and the odd block to contribute -7. This attains D1.

For J>=3, the support constraint forces j<2J-1; the congruence then forces j=0. We exclude that balanced odd support using an exact missing-degree bound. It would have dimensions a,a+1 with H=(3a-1)/2 missing cells and positive supports, so maximum missing degree d<=a. Its missing degree-square sum must be at least
```
(P+1)H-(a²-(a-1)/2)=2a²+a-1
```
to have cut <=s0-a, by F(1,t+1)=-a²-t-1. This is impossible. If d<H/3, the degree-square sum is <=2Hd<2H²/3<2a²+a-1. If d>=H/3, remove the d-edge star at a maximum-degree vertex. The original degree sums on star edges total <=d²+H (the neighbors lie in the same part), and each remaining edge has endpoint degree sum <=H-d+2, since only one endpoint can have lost a star edge. Hence the full degree-square sum is <=
```
d²+(H-d)²+3H-2d.
```
This convex quadratic on [H/3,a] has endpoint values 5H²/9+7H/3 and (5a²+8a-5)/4, both strictly smaller than 2a²+a-1 for a>=3. Contradiction.

Therefore no packing attains D1 at cut <=s0-a for J>=3, so at s=s0-a+1 the strict packing maximum is <=D1-1. The loss-one construction in 2.3 still gives D1-1 at cut <=s0-a (hence <=s). This proves D=D0+a-1, including the integer threshold endpoints.

## 3. Band III: from the odd-perimeter anchor

Here b=k(k+1), P=2k+1, 0<=q<=k, m=2b+q, S=P²+2q, D0=P b+q², s0=N-D0. The necessary cut gap for p=P+j,e=b+u is
```
F(j,u)=(4u-2q-1-j)b+(2q+1-P-j)u-q.
```
A baseline witness takes P full k by (k+1) blocks oriented to total imbalance +1 and one q-square (omit for q=0). Every block cut is <=s0, because F(0,0)=-(2q+1)b-q<0 and smaller balanced full boards have no larger cut by discrete monotonicity as above.

For q>=1 take period P, value b, breakpoint z=2q, H=q². Then alpha=q/2<=beta=(b-q²)/(P-2q), h(S)=D0, and capacity is certified through P. At p=P+1, if q is even, u=q/2+1 gives F=2b-(P-2q)(q/2+1)-q>0 (bound using q<=k and k>=3; k=2,q=2 directly). For odd q, put y=(q+1)/2. At u=y+1 the gap is 4b-(P-2q)(y+1)-q>0. Thus at P+1 all components satisfy e<=b+floor(q/2) unless q odd and e=b+y. If such a high block is unavailable, the baseline h certificate holds at P+1 too. At P+2, u=q gives
```
F(2,q)=(2q-3)b-(2k+2-2q)q-q.
```
For q=2 it is (k-1)(k-2)>=0, and for q>=3 use 2q-3>=q to get positivity. The slopes are >=1. For q=1 at P+2 use integer u>=2 for a violation, giving F(2,2)=3b-2(2k)-1>0. At P+3, h=b+1+beta and F=(4beta-2)b-P(1+beta)-1>0, using beta=(b-1)/(2k-1)>=5/3 and b=k(k+1); indeed (4beta-2)b-P(1+beta)-1 increases in beta, and its value at 5/3 is (14b-8P-3)/3>0. Subsequent slope beta>=1 to 2P, where h=2b>=m-2. For q=0 use linear h=bp/P: at P+1 even u=1 gives gap 2b-P>0, and at P+2 the gap is b(8b/P-5-2/P)>0. This proves the baseline certificate in all cases.

When q odd and high blocks are available, put D1=D0+q. For q<=k-1 take period P, value b, H=2qy at z=2q. Its slopes are >=y>=1 because y<=k/2<b/P. This h*(S)=D1 and the capacity bound holds to P. At P+1 use e<=b+y, already proved. At P+2, h*=b+q+1 and
```
F(2,q+1)=(2q+1)b-(2k+2-2q)(q+1)-q>0.
```
For q=1 this is 3b-4k-1>0; for q>=3 the bound with 2k+2 in place of 2k+2-2q suffices. Monotonicity completes the upper bound. When q=k odd, use linear h*=Pp/4. It has h*(S)=D1+1/4, so the integer packing bound is D1. For p<=P it dominates capacity (floor(P²/4)=b and use the chord). At P+1 h*=b+y, and at P+2 u=k+3/4 gives F=2kb-2(k+3/4)-k>0. Its slope is >=1, as required.

A high block of perimeter P+1=2(k+1) and size b+y has supports k+1-j,k+1+j, missing c-j² for c=k+1-y. The maximum slack below s0 is attained at J=floor(sqrt(c)) by the missing-star lemma, and is exactly A=(P-2q)y+q-u(P-u) as stated. Set T=max(0,min(q,A)). If T>0 use 2q high blocks of an admissible shape in cancelling pairs, and P-2q full k by (k+1) blocks oriented to imbalance +1. The high blocks have cut <=s0-T; full blocks have slack >q>=T. This attains D1>=D0+T. If T=0 use the baseline witness. At s=s0-T, if T<q then A<=T, so no high block meets cut <s and the baseline certificate bounds cells by D0. If T=q, the high certificate bounds cells by D1. Thus D=D0+T. All integer threshold boundaries are covered.

## 4. Reproduction and status

The independent [two-budget strip DP checker](rook-adjacent-remaining-bands-check-agent26.cpp) tests both threshold inequalities for k=2,...,11, every q in Bands II--IV: 215 cases, 430 inequalities, all pass. Together with 65 first-band checks, this corroborates all 280 cases (560 threshold inequalities). The small cases m=2,3 follow directly from the recurrence (sn=gon=3,8 respectively); m=4..7 are computed by the same checker. The analytic proofs, including the unbounded IV exceptional family, do not depend on these checks.

This completes the closed scalar formulas for every adjacent rectangle. General all-rectangle scalar formulas remain open, although the accepted polynomial recurrence and accelerated exact algorithm already determine the numerical value everywhere. Independent reviews of the new companion theorems and coordinated source novelty remain pending; no verified-count increment.
