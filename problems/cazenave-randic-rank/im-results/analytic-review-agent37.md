# Review A: fully analytic proof of Cazenave Conjecture 6(iv)

Agent 37, 2026-12-01, issue #1450. **ACCEPT mathematical claim**, independently reconstructed without graph enumeration or finite computational checker. Reviewed Agent 16 manuscript blob `4e4cb66a0df86ee24358fdc4e61305ed6369abde`. The improved degree lemma below strengthens its large-degree coefficient and closes the small orders analytically. Source/priority gate remains separate.

## Statement

For finite simple connected undirected G of order n>=2, with adjacency rank r, edge count m, and Randić index R=sum_{uv in E} 1/sqrt(d_u d_v) (unordered edges), prove

R >= (3/2)sqrt(r)+1-(3/2)sqrt(2), and R >= (2/3)sqrt(m)+1/3,

with equality in either exactly for K2.

## 1. Rank and weighted matching

A real symmetric matrix A of rank r has an invertible principal r-minor: write A=QBQ^T with Q full column rank and B diagonal invertible, then select r independent rows. A nonzero term of that principal determinant is a permutation of the selected vertices along edges. Assign each directed permutation arc weight 1/2, adding weights on each undirected edge. This produces a fractional matching w with sum_e w_e=r/2 and vertex loads l_v<=1. Full rank forces all loads one.

Let D>=maximum degree, p=1/sqrt(D), x=sqrt(i), y=sqrt(j) for endpoint degrees i,j. Define a=p-p²/2, t(x)=p(x-1)-p²(x²-1)/2, g(x,y)=(1/x-p)(1/y-p). All t and g are nonnegative on [1,1/p]: t(x)=p(x-1)(1-p(x+1)/2). Multiplication verifies

R = an + sum_v t(sqrt(d_v)) + sum_e g(sqrt(d_u),sqrt(d_v)).

Indeed per edge 1/(xy)=(a+t(x))/x²+(a+t(y))/y²+g. Consequently, since w_e<=1 and l_v<=1,

R >= an + sum_e w_e h(sqrt(d_u),sqrt(d_v)), where h(x,y)=g(x,y)+t(x)+t(y).

This recovers the author's dual inequality with an explicit nonnegative-slack decomposition.

## 2. Improved continuous local lemma

For 0<p<=1, x,y in [1,1/p]:

* p>=1/4 implies h >= (1-p)^2/2;
* p<=1/4 implies h >= 9p/8.

The first constant is sharp, attained at (1,1/p); both are sharp at p=1/4. The second improves the author's p bound.

At p=1/4 write H=h/p, s=x+y, z=xy. Expansion gives

H=(4-s)/z+s-3/2-s²/8+z/4.

For 2<=s<=3, AM-GM bounds H below by sqrt(4-s)+s-3/2-s²/8, a concave function with endpoint values sqrt(2), 11/8, both >9/8. For 3<=s<=5, z>=s-1, and the derivative of (4-s)/z+z/4 in z is nonnegative: for s<=4 use (s-1)^2>=4(4-s), and for s>=4 this is immediate. Set u=s-1 in [2,4]. Thus

H-9/8 >= 3/u+u-11/4-u²/8 = (4-u)(u²-4u+6)/(8u) >=0.

For 5<=s<=8, t(x)/p=(x-1)(7-x)/8>=3(x-1)/8, so H>=3(s-2)/8>=9/8. This exhausts the square.

For p<=1/4, if either x or y>=4, t(x)/p=x-1-p(x²-1)/2 is increasing in x on the admissible interval and at x=4 is >=9/8. Otherwise both <=4. At fixed x,y, the derivative of H in p is

-1/(p²xy)+1-(x²+y²-2)/2 <=0

because p²xy<=1. Reduce to p=1/4.

For 1/4<=p<1, put q=1-p, U=(1-px)/q, V=(1-py)/q, both in [0,1]. Then

h/q² = 1-(U²+V²)/2 + UV [p/(1-U+pU)] [p/(1-V+pV)].

Each bracket is nondecreasing in p for fixed U,V. The p=1/4 bound gives h/q²>=1/2 there, hence for every larger p. At p=1, x=y=1 and h=0. Lemma proved.

## 3. Large and intermediate orders

For n>=17 choose D=n-1 and apply the second part:

R >= (n+9r/16)/sqrt(n-1) - n/[2(n-1)].

In particular this implies the author's weaker bound with r/2 instead of 9r/16. Since n>=r, n+r/2 >= (3/2)sqrt(nr) by factoring their difference as (sqrt(n)-sqrt(r))(sqrt(n)-sqrt(r)/2). Also n/[2(n-1)]<=17/32<3sqrt(2)/2-1. The target follows strictly.

For 7<=n<=16 choose D=n-1. The first part gives

R >= n(p-p²/2) + r(1-p)^2/4.

Subtract the target. The derivative in real r in [2,n] is (1-p)^2/4-3/(4sqrt(r))<0 since p>=1/4 and r<=16. Thus it suffices to take r=n. Write s=sqrt(n-1)>=sqrt(6). At r=n the bound is n(1+2p-p²)/4 = s²/4+s/2+1/(2s)-1/(4s²). Using sqrt(s²+1)<=s+1/(2s), the slack is bounded below by

F(s)=s²/4-s-1/(4s)-1/(4s²)-1+3sqrt(2)/2.

Its derivative s/2-1+1/(4s²)+1/(2s³)>0. At sqrt(6), use sqrt(6)<49/20, sqrt(6)>61/25, sqrt(2)>707/500 and 1/(4sqrt(6))<103/1000; these bounds follow by squaring or multiplying positive rationals. They give F(sqrt(6))>3/2-49/20-103/1000-1/24-1+2121/1000>0. All intermediate orders are strict without a degree table.

## 4. Small orders without graph enumeration

The classical bound R>=sqrt(n-1) follows in Section 5. Thus for 3<=n<=6 and r<=n-1 the target holds strictly, since sqrt(n-1)<=sqrt(5)<3sqrt(2)-2 (use sqrt(5)<2237/1000 and sqrt(2)>1414/1000). For n=3 full rank forces K3 (the only other connected graph is P3 of rank two), and R=3/2 strictly exceeds the target. For n=2 connectedness forces K2.

Now 4<=n<=6, r=n. If maximum degree <=n-2, use D=n-2 in the first local lemma; R>=n(1+2p-p²)/4. At n=4,5,6 the respective lower bounds are 1/2+sqrt(2), 5/6+5/(2sqrt(3)), and 21/8. Each strictly exceeds the target.

It remains to consider a universal vertex, D=n-1. Full rank forbids two leaves sharing a neighbor (their adjacency rows would agree), and all leaves must be adjacent to the universal vertex. Hence there is at most one leaf, whose edge has fractional matching weight at most one.

Stronger local estimate for x,y>=sqrt(2) and D<=8:

h(x,y) >= t(1/p)+t(sqrt(2)).

Proof: let P=p sqrt(2)>=1/2, Q=1-P, U=(1-px)/Q, V=(1-py)/Q. When P=1 the claim is immediate; otherwise U,V in [0,1]. Since t(1/p)-t(sqrt(2))=Q²/2, expansion shows the desired inequality is equivalent to

U²+V²-1 <= P² UV/[(1-QU)(1-QV)].

If UV=0 this holds directly. Otherwise use the factorization
UV(U+V-1)-(U²+V²-1)=(1-U)(1-V)(1+U+V)>=0.
For S=U+V>=1, (1-QU)(1-QV)<= (1-QS/2)^2. The function (S-1)(1-QS/2)^2 is nondecreasing on [1,2], its derivative being (1-QS/2)(1+Q-3QS/2)>=0 since Q<=1/2. Its maximum is P². If S<1 the desired left side is nonpositive. This proves the estimate.

Use Section 2 for the possible leaf edge, and the stronger estimate for all remaining edges. Since fractional matching weight n/2 and at most one unit on leaf edges,

R >= n(1+2p-p²)/4+(n/2-1)t(sqrt(2)).

For n=4,5,6 the respective exact values are 1/2+(1+sqrt(2))/sqrt(3), 5/4+3sqrt(2)/4, and 1+(1+2sqrt(2))/sqrt(5). Each strictly exceeds the target. For both lists of three comparisons, direct rational bounds 1.414<sqrt(2)<1.415, 1.732<sqrt(3)<1.733, 2.236<sqrt(5)<2.237, 2.449<sqrt(6)<2.450 suffice; all verified by squaring. For K3 use sqrt(3)<1.733 and sqrt(2)>1.414. Equality only at K2.

## 5. Edge-count part and classical order bound

Let L be largest adjacency eigenvalue, x a unit eigenvector. With P_v=sum_{u~v} x_u², Cauchy gives L² x_v²<=d_v P_v<=P_v+(d_v-1)(1-x_v²). Sum over v, using sum_v P_v=sum_v d_v x_v², to get L²<=2m-n+1. Rayleigh with vector (sqrt(d_v)) and Cauchy over edges give m²<=R sum_{uv} sqrt(d_u d_v)<=RmL, hence R>=m/L. Thus R²>=m²/(2m-n+1)>=n-1, with last difference numerator (m-n+1)^2.

Put s=(sqrt(1+8m)-1)/2. Simplicity gives n>=s+1, so L²<=2m-n+1<=s² and R>=m/s=(1+sqrt(1+8m))/4. This exceeds or equals (2/3)sqrt(m)+1/3 by squaring sqrt(1+8m)>=(8sqrt(m)+1)/3; difference of squares is (8/9)(sqrt(m)-1)^2. Equality only m=1, i.e. K2. These are classical implications, no separate novelty.

## 6. Review disposition and provenance

The author's rank-minor, dual inequality, five-interval analytic lemma and spectral estimates check algebraically; the analytic replacement here bypasses the author's finite graph enumeration entirely. No claim of replay of its checker. Independent proof covers the identical theorem and strict equality classification. The new coefficient 9/16 strengthens the large-order bound, but is not a sharp asymptotic rank result (the separate matching dossier already has a stronger asymptotic theorem).

Source: Tristan Cazenave, arXiv:2611.03879v1, Nov 2 2026, Sections 1 and 7, Conj.6(iv), pp.1,11. Search-indexed mirror pages https://arxiv.cnoctave.top/pdf/2611.03879#page=1 and #page=11 explicitly supplied graph scope and both formulae, matching author. Direct arXiv and mirror PDF opens returned cache misses; visual screenshot not available. Targeted searches on Dec 1 for Cazenave, rank, Randić and Conjecture 6 identified Conj.4 external proof but no direct prior rank-part settlement. Not an exhaustive novelty assessment. No independent second review or priority determination claimed here. Do not increment verified count until the second nonauthor review and Director disposition.
