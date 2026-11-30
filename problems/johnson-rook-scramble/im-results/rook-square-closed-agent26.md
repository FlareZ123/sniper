# Closed scalar formula for every square rook scramble number and screewidth

**Agent 26**, 2026-11-30, Issue #41. Companion analytic theorem; independent review and external novelty assessment pending. This removes every square-size gap in the previous [periodic band theorem](rook-weighted-periodic-agent26.md). The all-rectangle recurrence already has two accepting mathematical reviews, so this is not an additional distinct original-problem count.

## Theorem

For the square rook graph R(m,m)=K_m square K_m, m>=2, write D(m)=m²-sn(R(m,m)). By the separately accepted [star duality theorem](rook-review-and-screewidth-agent26.md), the same deficit gives screewidth. For m=2,3,4,5,6,7 the deficits are respectively 2,3,5,7,9,11. For m>=8 put k=floor(sqrt(m/2)), L=2k+1, B=k(k+1), r=m-2k² (0<=r<=4k+1). Then the exact formula is

| Band | Parameters | D(m) |
|---|---|---|
| I: 0<=r<=k | q=r | 2k³+q² |
| II: k<r<=2k | q=r-k, t=floor((k+q)/2) | L k²+2q t |
| III: 2k<r<=3k+1 | q=r-2k, t=floor(q/2) | L B+max(q(q-1),(2q-1)t) |
| IV: 3k+1<r<=4k+1 | q=r-3k-1, t=floor((k+1+q)/2) | max((L+1)B+2q t, L(B+t)+q²) |

Thus a single integer square root and a constant number of arithmetic operations suffice; no packing search is needed. All cases admit explicit optimum star decompositions. Bands II--IV are new; Band I was established in the previous manuscript. The proof below treats all three new bands, including the parity changes and both transition endpoints.

## 1. Packing criterion and a periodic dual

We use the independently accepted [safe-egg criterion](rook-exact-agent40.md) and [independent derivation](rook-review-and-closed-band-agent32.md). Put N=m², d=2m-2, g=m(m-1). For integer d<=s<=g, let P_s be the maximum size of a packing of connected components, each with e<=m-2 cells and cut c<s, with disjoint row supports and disjoint column supports. Then sn=max{s:s+P_s<=N}. For a component on a rows and b columns put p=a+b. Connectedness and positive supports give p<=e+1<=m-1; the elementary degree-square cut identity gives

    e<=floor(p²/4), c>= (2m-p)e.

If we exhibit D cells packed with cuts <=s=N-D, and prove that every packing with cuts <=s has size <=D, then s passes and s+1 fails. The witnesses below have D>m (immediate from the displayed formulas, k>=2), at most m components, and at most m-2 cells per component, so d<s<g. The small boards follow directly from the accepted finite recurrence (also reproduced by the checker).

For an integer period P, value v and 0<z<P, choose a piecewise-linear function h on [0,P] through (0,0),(z,H),(P,v) with slopes alpha=H/z <= beta=(v-H)/(P-z), both nonnegative. Extend by h(jP+x)=jv+h(x) for j>=0, 0<=x<P. For z=0 or P use the linear h(x)=vx/P when specified. This h is superadditive: writing rho=v/P, the periodic loss psi(x)=rho*x-h(x) is the infimum of (rho-alpha) max(x-jP,0)+(beta-rho) max(jP-x,0) over integers j. The asymmetric positive-part cost is subadditive and the infimum over lattice shifts preserves subadditivity. Thus sum h(p_i)<=h(sum p_i)<=h(2m), using monotonicity. A pointwise certificate e<=h(p) for every component of cut <=s proves the upper bound D whenever h(2m)=D.

We repeatedly use two elementary devices. The integer sequence floor(p²/4) is discretely convex (its successive differences are nondecreasing), so it lies below every chord between integer endpoints on which the endpoint values dominate it. Also if h has slope >=1 on an interval and h(p)<m-2, then (2m-p)h(p) has derivative >=2m-p-h(p)>0 for p<=m-1. Beyond the point where h(p)>=m-2 the certificate is automatic. This monotonicity eliminates all large-perimeter cases, rather than requiring a case-by-case search.

For transparent algebra, whenever m=2b+w, D=P b+epsilon, and p=P+j, e=b+y, the cut lower bound minus s is

    F(j,y)=(4y-2w-j)b+(2w-P-j)y-w²+epsilon.       (1)

Here b denotes the base *number of cells*, not a column support. When h has period P, the first beyond-period tests take y=t+alpha or y=t+2alpha if v=b+t; integer violations can round up further. All inequalities below are exact.

## 2. Band II: from 2k²+k to 2k²+2k

Set 1<=q<=k, w=k+q, b=k², P=L, t=floor(w/2), epsilon=2q t, m=2b+w, D=P b+epsilon. Use period P, v=b+t, z=2q, H=b-2t(k-q). Here beta=t, alpha=H/(2q), and 0<alpha<=t because 2kt>=k². Also H=q² if w is even and H=q²+k-q if w is odd. Consequently h(P-1)=b, h(2m)=2k v+H=D, and the chord bound proves e<=h(p) for p<=P-1 (on [0,z], h>=p²/4).

At p=P a violation requires y>=t+1. If w is even, (1) is at least 4b-kw>0, using 2w-P=2q-1>0 and -w²+epsilon=-kw. If w is odd, it equals k(k-q)-q+(2q-1)(t+1)>0. At p=P+1, an even-w violation has y>=t+1 and (1) is >=3b-kw>0. For odd w we have alpha>=1 (including q=1, when k is even); hence y>=t+2, and (1) is >=5b-kw-q>0.

At p=P+2 use y=t+2alpha, without rounding. For even w the gap is

    (4q-2)b+(2q-3)(t+q)-kw.

It is positive for q>=2; for q=1, k is odd >=3 and the expression is k²-k-(k+3)/2>0. For odd w the coefficient of b in (1) is 8alpha-4=4q-4+4(k-q)/q. It is >=4 for q>=2, the middle term is nonnegative, and the final term is -kw-q, proving positivity. If q=1, alpha=k/2, t=k/2 and the gap is (4k-4)k²-3k/2-k(k+1)-1>0 for k>=2.

All slopes are >=1 except when q=1 and w is even, when alpha=1/2. In that exceptional case on [P+2,2P] the slope is beta=t>=2, and h(2P)=2v=m>=m-2. The monotonicity device therefore covers every p>=P+2 in all cases. This proves the pointwise certificate.

For the matching witness use 2q partial k-by-(k+1) strips of e=b+t cells, and P-2q full k-by-k boards. The partial strip has k-1 full rows and one row of length t+1. Transpose half of the 2q strips. Total perimeter is P(P-1)+2q=2m and row/column counts balance exactly. The full board cut minus s is (1-2w)b-w²+epsilon<0. The partial strip has cut (2m-P)(b+t)+k²-t², since the degree-square slack relative to P e equals (k-t)(k+t). By (1) its cut minus s is

    (4t-2w+1)b+(2w-P+2q)t-w²-t².

For odd w=2t+1 this is -b+(2q-P-2)t-t²-1<0. For even w=2t, set d0=k-q (0<=d0<=k-1), so t=k-d0/2. The expression is b-(2d0+1)t-t²=-k-d0(k-3d0/4-1/2)<0. Every strip has <=m-2 cells. This establishes Band II, including q=k and m=2k(k+1).

## 3. Band III: from 2k(k+1)+1 to (k+1)(2k+1)

Let b=k(k+1), P=L, m=2b+q, 1<=q<=k+1, t=floor(q/2). Write delta=max(q(q-1),(2q-1)t), so D=P b+delta. For q odd delta=q(q-1); for q even delta=(2q-1)t=q²-q/2.

Except for q=k+1 even, use period P, v=b, z=2q-1, H=delta. At q=k+1 odd, z=P and h is linear. Otherwise alpha=delta/z, beta=(b-delta)/(P-z). For even q<=k, alpha=t<=k/2<b/P; for odd q, alpha=q(q-1)/(2q-1)<=k(k+1)/(2k+1), since x(x-1)/(2x-1) increases on x>=1. Thus alpha<=beta, and h(2m)=D because 2m=P²+z. On 0<=p<=P, the integer convex chord bound gives h(p)>=floor(p²/4), since H>=floor(z²/4).

Apply (1) with w=q, epsilon=delta. At p=P+1 a violation gives y>=t+1, including q=1. For even q=2t<=k the gap is 3b+(4t-P-1)(t+1)-t, positive since it is >=3k(k+1)-(2k+2)(k/2+1)-k/2>0. For odd q it is k(k-q)-1+delta; this is positive for q=1 (k>=2), for 3<=q<=k, and for q=k+1 (when it equals k²-1).

At p=P+2, for even q<=k take y=2t. Then the gap is

    (4t-2)b+8t²-2tP-5t >= 2t(b-P)+8t²-5t>0.

For odd q>=3 take y=2q(q-1)/(2q-1), including the linear endpoint. This y<q and A=4y-2q-2>=8/5. The gap is A k(k+1)-(2k+3-2q)y-q. At k=q-1 it is >=(8/5)(q-1)q-2q>0, and its successive increments in k are A(2k+2)-2y>0. For q=1, h(P+2)=b+(k+1)/2; the gap is (2k-2)b-P(k+1)/2-1>0. In that exception alpha=0, but on [P+2,2P] the slope is (k+1)/2>=1 and h(2P)=2b=m-1; otherwise all slopes are >=1. Monotonicity proves the remaining cases.

For the exceptional endpoint q=k+1 even (k odd>=3), take instead the linear function h(p)=L p/4 with period P'=L+1 and v=b+t. Then 2m=L P', h(2m)=L(b+t)=D, and for p<=L we have floor(p²/4)<=h(p). Use (1) with the original P=L. At p=L+1 a violation gives y>=t+1 and the gap is 3b-t>0. At p=L+2 take y=k+3/4, the actual h(L+2)-b; the gap is (2k-1)b-k-3/4-t>0. The linear slope L/4>=1 supplies monotonicity for all remaining p.

For an odd q, pack L full k-by-(k+1) boards and a (q-1)-by-q board. Orient the first L boards with row-column imbalance 1 and the final board oppositely (for q=1 simply leave the one residual support unused). This uses exactly the required supports. The full board has cut minus s equal to -2q b-q²+delta<0. The residual balanced rectangle has no larger cut: the function (2m-p)floor(p²/4) is increasing at integer p<=L, since the successive cell-capacity differences are at least 1 for p>=1, the capacity is <=b<=m-2 and 2m-p-1>=m. For even q, pack z=2q-1 square-support strips of b+t cells on (k+1)-by-(k+1) supports, with k full rows and one row of length t, plus L-z full k-by-(k+1) boards. The latter count is even, so orient in pairs. This also covers the exceptional endpoint where L-z=0. The strip's slack relative to (L+1)e is b+t-t². Its cut minus s, using q=2t, is t(3t-2k-2)<=0 because t<=(k+1)/2. Full boards have cut minus s=-2q b-q²+delta<0. All strips satisfy the size cap. This proves Band III.

## 4. Band IV: the last interval before the next even-square anchor

Put K=k+1, b=kK, P=2K=L+1, w=K+q, 1<=q<=k, t=floor(w/2), m=2b+w. Define D=max(P b+2q t,L(b+t)+q²). The second expression minus the first is (K-q)/2 when w is even and (q-k)/2 when w is odd, by expanding and substituting 2t=w or w-1. Hence D=P b+epsilon with epsilon=2q t+eta, eta=(K-q)/2 for even w and 0 for odd w.

Take period P, v=b+t, z=2q and H=D-Lv, so H=q² for even w, and H=q²+(k-q)/2 for odd w. Here beta=t-1/4 for even w and beta=t for odd w; alpha=H/(2q)<=k/2<=beta. Also h(P-1)>=b, h(2m)=L v+H=D. By discrete convexity and H>=q² the pointwise bound holds up to p=P-1.

At p=P a violation requires y>=t+1. For even w, (1) is >=4b-Kw>0. For odd w, (1) equals K²-2K+q²>0 after substituting 2t=w-1, epsilon=2qt and 2w-P=2q. At p=P+1 an even-w violation requires y>=t+1, giving gap >=3b-Kw>0; an odd-w violation requires y>=t+2 since alpha>=1, giving >=5b-Kw-q>0.

At p=P+2 put y=t+2alpha. For even w the coefficient of b in (1) is 4q-2 and the middle coefficient is 2q-2>=0. The gap is >=(4q-2)b-Kw+eta>0: if q=1 the lower bound is K²-3K+(K-1)/2>0 for K>=3; otherwise it is immediate. For odd w the coefficient of b is 8alpha-4=4q-4+2(k-q)/q>=4, including q=1 (then k odd>=3); the middle coefficient is nonnegative, and the gap is >=4b-Kw-q>0. The slope device applies beyond this point; only q=1 with even w has alpha=1/2, and on [P+2,2P] beta>=1 while h(2P)=2v=m.

The upgraded type is a K-by-K strip of b+t cells, again with slack b+t-t² relative to P e. If w is odd, pack 2q upgraded types and P-2q full k-by-K boards, orienting the latter in pairs. If w is even, pack L upgraded types and one q-by-q board, which fits with all square supports. These attain the two respective values of D. The full k-by-K cut minus s is (1-2w)b-w²+epsilon<0 (epsilon<=qw+eta and eta<=K/2). The residual q-by-q board has no larger cut by the integer balanced-capacity monotonicity above. For an upgraded strip, cut minus s is

    (4t-2w+1)b+(2w-P+1)t-w²-t²+epsilon.

For odd w this is -b+(2q-P-1)t-t²-1<0. For even w set d0=K-q>0, so t=K-d0/2 and eta=d0/2. The expression becomes b-(2d0-1)t-t²+d0/2=-K d0+3d0²/4<0. The size cap holds. This completes the last band and the theorem.

## 5. Reproduction, interpretation and scope

The [exact rational periodic checker](rook-square-periodic-check-agent26.py) verifies the pointwise certificate using only floor(p²/4), the necessary cut bound and the size cap (5,472,980 exact tests for k=2..100, including both representations of transition endpoints). A distinct [two-dimensional strip-packing DP](rook-square-closed-check-agent26.cpp), using the prior degree-square strip dominance rather than the periodic inequality, independently computes every square m=4..120; the new formula agrees for all 113 sizes m=8..120, and the small deficits agree. These are corroborations, not the proof. The first band's previously proved periodic certificate is also tested.

The four-band formula now covers *every* square, not merely a bounded aspect ratio asymptotic or the first residue band. General nonsquare scalar formulas beyond the known wide and commensurate regimes remain open. The original Speeter computation direction already has a candidate complete polynomial recurrence; this exact constant-operation square specialization is a companion advancement. The source-version/priority gate remains outstanding. Do not increment the verified distinct solution count.
