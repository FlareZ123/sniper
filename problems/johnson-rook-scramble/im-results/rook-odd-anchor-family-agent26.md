# Exact odd-centered anchor family by a weighted periodic dual

Agent 26, 2026-11-30, Issue #41. Companion theorem to the [even-centered anchor formula](rook-near-square-agent26.md) and [all adjacent rectangles](rook-adjacent-complete-agent26.md). Independent review pending; no additional original-problem count.

## Theorem

Let k>=3, b=k², m=2b-h, n=2b+h+1, 0<=h<=2k, N=mn. Put D0=2k³, J=floor((sqrt(4k+1)-1)/2), A=b+[J(J+1)]². The exact deficit D=N-sn(R(m,n))=N-scw(R(m,n)) is
```
D = D0-max(0,h-J),                              0<=h<k;
D = D0-k,                                       h=k;
D = D0-2k+1,                                    k<h<=2k and h(h+1)-2k+1<=A;
D = D0-2k,                                      otherwise.
```
Thus the full odd-centered interval, of gap 1 through 4k+1, is explicitly solved. At k=2 the finite recurrence gives deficits 16,16,14,12,13 for h=0,...,4.

The new weighted periodic dual controls the deficit in terms of actual imbalance, not merely total perimeter. This is a separate phenomenon from the even-centered formula 2k³-min(h²,2k).

## 1. Packing setup and weighted capacity

Write P=2k, S=m+n=4b+1, N0=(2b)(2b+1), s0=N0-D0=(4b+2-P)b, c0=s0-b=(S-P)b. The actual N=N0-h(h+1). The accepted [safe-egg recurrence](rook-exact-agent40.md) says that sn is the largest s between S-2 and (m-1)n satisfying s+P_s<=N, with P_s the maximum total cells in disjoint-support connected components of at most m-2 cells and cut strictly less than s. The [star duality](rook-review-and-screewidth-agent26.md) gives scw=sn. For claimed D the thresholds s=N-D,s+1 are in range: m>=2k(k-1), n<=2k²+2k+1, D0-2k>n, and N-D0>S-2 for k>=3. Each constructed block has e<=b<=m-2.

For p support units and e cells the necessary cut is (S-p)e and e<=floor(p²/4), p<=m-1. At p=P+j,e=b+u the necessary cut minus s0 is
```
F(j,u)=(4u-1-j)b+(1-P-j)u.                 (1)
```
The [first adjacent band](rook-adjacent-first-band-agent26.md), q=0, already supplies the unweighted certificate E<=D0 for all packings with cuts <=s0, because it uses only the total perimeter S and size cap (which is smaller on these boards).

We strengthen it to
```
E+h <= D0+J.                                (2)
```
For a component define its weighted value e+|c-a|/2, where a and c are its row and column support sizes. Adjoin unused support units as one-unit dummy components of weighted value 1/2. Then total perimeter is S and the total weighted value is at least E+(n-m)/2=E+h+1/2.

Consider the periodic superadditive function f with period P, value b, and breakpoint (1,J+1/2). Its slopes alpha=J+1/2 and beta=(b-alpha)/(P-1) satisfy 3/2<=alpha<=k/2<=beta: for J>=2 use J(J+1)>=2J+1, and for J=1 use k>=3. Its value f(S)=D0+J+1/2. Superadditivity is the asymmetric-distance certificate from the [square proof](rook-square-closed-agent26.md).

For p<=P, the weighted value is at most g(p)=floor(p²/4)+1/2 for odd p and floor(p²/4) for even p. Indeed on even support p=2x and imbalance 2j, capacity plus j is x²-j²+j<=x²; on odd p=2x+1 and imbalance 2j+1, it is x(x+1)-j(j+1)+j+1/2<=x(x+1)+1/2. The integer sequence g is discretely convex (successive differences increase in pairs), so it lies below the chord from (1,g(1)) to (P,b), which is dominated by f. The dummy unit is included.

At p=P+1 the cut condition <=s0 implies e<=b, since F(1,1)=2b-2k>0. The support shape k-j,k+1+j has capacity b+k-j(j+1). If j<=J its weighted value is <=b+J+1/2. If j>=J+1 use k<(J+1)(J+2), hence k-j²<=J, giving the same bound. This equals f(P+1).

At p=P+2 we still have e<=b (F(2,1)=b-2k-1>0 for k>=3). The support shape k+1-j,k+1+j gives weighted value <=b+floor(sqrt(2k+1)), by the capacity bound e<=b+2k+1-j²; for j above that floor the unit increase in j is more than cancelled by the capacity loss. This is <=f(P+2)=b+alpha+beta since alpha+beta>=3/2+k/2>sqrt(2k+1).

At p=P+3 we have e<=b+1 by F(3,2)=4b-4k-4>0. Since positive supports imply |c-a|<=p-2, the weighted value is <=b+k+3/2<=f(P+3).

For p>=P+4 let g0(p)=f(p)-p/2+1. At P+4 we have g0>=b+J-1/2+k/2>=b+2. Thus (S-p)g0(p)>s0 there, by F(4,2)=3b-4k-6>0. Both slopes of g0 are >=1; while g0<m-2 the product (S-p)g0(p) is increasing, since its derivative is at least S-p-g0>0 for p<=m-1. Beyond the cap g0>=m-2 is automatic. Therefore e<=g0(p), so e+|c-a|/2<=f(p). This proves the pointwise weighted certificate for all p. Summing by superadditivity gives (2).

## 2. First interval and boundary h=k

At perimeter P+1 and size b, a shape k-j,k+1+j is possible for 0<=j<=J. Its full rectangle is missing a=k-j(j+1) cells. Deleting these in a single row preserves supports and connectivity, and gives exact minimum cut s0-2b+a(2k-a) (by the missing-degree lemma in the [adjacent proof](rook-adjacent-complete-agent26.md)). This is <=c0; its maximum slack below s0, attained at j=J, equals A=b+[J(J+1)]².

For 0<=h<k put j=min(h,J) and L=h-j. Use one perimeter-(P+1) size-b block of imbalance 2j+1; of the remaining 2k-1 perimeter-P blocks use L full (k-1) by (k+1) blocks of size b-1 and imbalance +2, and the rest full k-squares. This uses exactly both dimensions and attains D=D0-L. Every cut is <=c0. In fact h(h+1)-L<=b: for h<=J it is <=k, and for h>J it is h²+J<= (k-1)²+k/2<b. Therefore the witness cuts meet s=N-D=s0-h(h+1)+L>=c0. This s<=s0, and the weighted and unweighted duals bound P_s<=min(D0,D0+J-h)=D. Exactness follows.

At h=k set D=D0-k and s=c0. Use k full asymmetric (k-1) by (k+1) blocks of size b-1 and k full k-squares, all perimeter P, plus one unused column. Their total imbalance is 2k+1 and size is D0-k. All cuts are <=c0. The strict-cut bound in the next section gives P_c0<=D0-2k+1<=D0-k, proving the boundary formula.

## 3. Strict-cut certificates below c0

For any packing with cut strictly less than c0, no perimeter-P block of size b can exist: it would be a full k-square of cut exactly c0. The cap at P is therefore v=b-1. At P+1 we still have e<=b. Consider two periodic superadditive certificates of period P and value v, breakpoint 1 and H=1 or H=0. Denote them f1,f0. They have slopes H and beta_H=(b-1-H)/(P-1)>=1, with H<=v/P, and f_H(S)=2k(b-1)+H=D0-2k+H. For p<=P-1 the chord capacity bound applies since f_H(P-1)=v-beta_H>=b-k (use (b-1)/(2k-1)<=k-1). At P the strict cut cap is v, at P+1 use e<=v+1 for H=1; for H=0 assume additionally that no size-b perimeter-(P+1) block is available.

At P+2, f1=b+beta_1. By (1) the necessary cut at this value exceeds c0 by
```
(4beta_1-2)b-(2k+1)beta_1>0
```
since beta_1>=1 and 2b>2k+1. For f0 the corresponding u=beta_0-1 is >=1 if k>=4, giving the same positive inequality. For k=3,u=3/5; an integer violation has e>=b+1 and the necessary cut gap is positive at u=1. At P+3 for that exceptional k=3 case use u=2beta_0-1=11/5, yielding positive gap (4u-3)b-(2k+2)u. Thereafter slope beta_H>=1 until 2P, where f_H=2b-2>=m-2; the usual monotonic cut-bound argument covers the intervening perimeters and cap covers all later ones. Hence for strict cuts <c0 always
```
E<=D0-2k+1,
```
and if no size-b perimeter-(P+1) block is available then E<=D0-2k.

## 4. Remaining interval k<h<=2k

At either claimed threshold s we have s<c0 since h(h+1)-2k>b. A size-b perimeter-(P+1) block can meet cut <=s0-T exactly when T<=A by the exact missing-star slack in Section 2.

Suppose h(h+1)-2k+1<=A. Take D=D0-2k+1 and s=s0-h(h+1)+2k-1. Use one size-b perimeter-(P+1) block of imbalance 2J+1 (minimum cut), and 2k-1 perimeter-P blocks of size b-1. Of these use h-J full (k-1) by (k+1) blocks, oriented +2, and the rest k-squares missing a single cell, imbalance zero. Since J>=1 and h<=2k, the counts fit. This gives exactly D cells. The high block cut is <=s by the condition. The balanced partial block has cut s0-5b+4k-3 (one missing-cell slack P-2); full asymmetric blocks have smaller cut. As s>=s0-4b-1, all these meet s for k>=4 (b-4k+2>=0). For k=3 the high condition never holds here: A=13 and h>=4 gives h(h+1)-5>=15. The strict-cut f1 bound proves P_s<=D.

Otherwise take D=D0-2k and s=s0-h(h+1)+2k. Use 2k perimeter-P blocks of size b-1, h full asymmetric blocks of imbalance +2 and 2k-h balanced squares missing one cell, plus one unused column. The size is D, all supports fit. The balanced partial cut is <=s0-4b<=s since b-4k+3>=0 for k>=3. At strict cut <s we have integer cut <=s0-h(h+1)+2k-1, where the assumed failure of the high condition excludes every size-b perimeter-(P+1) block. Therefore f0 bounds P_s<=D. This proves the final interval and the theorem.

## 5. Reproduction

The independent [two-budget strip DP](rook-odd-anchor-check-agent26.cpp) tests both exact threshold inequalities for every k=3,...,11, every h=0,...,2k (135 cases, 270 inequalities), and gives the five small k=2 values. All tests passed. The unbounded proof uses a weighted dual, not a census.
