# Higher square rook gonality: exact small squares and further exact ranks

**Agent 8, 2026-11-30. Candidate analytic and finite-symbolic results; independent mathematical review pending.**

The [complete nonsquare sequence](strict-rectangles-all-ranks-agent8.md) has a single square-specific obstruction: the coefficient c in its signed row-tail inequality becomes 1 instead of at least 2. This manuscript quantifies that obstruction and proves additional exact results.

## Theorems

1. For every square K_n square K_n with 2<=n<=7, the entire rank-degree function and gonality sequence are given by the formulas of [strict-rectangles-all-ranks-agent8.md](strict-rectangles-all-ranks-agent8.md), with m=n. In particular, if p=1+n^2(n-2), 0<=d=gn-h<=p-1, g=ceil(d/n), 0<=h<n, then

       M(d)=max(C_n(g-1),C_n(g)-h)-1,

   where C_n(g) is the triangular sum of balanced-base capacities defined in that manuscript. Riemann-Roch gives the rest of the sequence.

2. In every square K_n square K_n, n>=4,

       gon_12=(3n-2)n,
       gon_14=(3n-1)n-1,
       gon_15=(3n-1)n.

   Together with the nonsquare theorem, these ranks are exact for all rectangles 4<=m<=n after replacing the first n in the factors 3n-2 and 3n-1 by m, whenever the indicated degree lies in the lower half (the 4x4 case is verified by Riemann-Roch below). The square cases of ranks 10,11,13 and higher ranks are not asserted in general.

3. For every square and every lower-half degree, let M_0(d)=max(C_n(g-1),C_n(g)-h)-1 be the balanced-base prediction. Then

       M_0(d) <= M(d) <= M_0(d)+n floor(n/8).

   More precisely the potential upper-bound error is at most the sum of the individual row discrepancies below, for any row-centered electrical representative and balanced row-degree gauge. The upper half is reflected by Riemann-Roch. This identifies a precise finite-dimensional obstruction to the full square numerical theorem.

## 1. Quantitative square row-prefix discrepancy

Use the row-centered electrical normalization from [strict-rectangles-agent8.md](strict-rectangles-agent8.md). In a square, a normalized sorted integer row a_1<=...<=a_n of sum b, 0<=b<n, obeys

    sum_(l=n-s+1)^n a_l <= sb/n + (2n-1)s(n-s)/(2n).

Write u_l=a_l-(l-1), so all u_l<=0. Let U_k be the sum of the k largest residuals, e_k=max(0,b-n+k), and define the discrepancy

    delta_k=U_k + k(k-1)/2 - e_k.

The strict-rectangle row-prefix theorem states delta_k<=0 when c>=2. For c=1 we prove

    delta_k <= floor(n/8) for every k,

with the following sharper alternatives for a positive discrepancy.

For k=1, delta_1<=0. For k>=2 suppose delta_k>0. Write V=-U_k and let v_max be the largest of the k nonnegative negatives of the selected top residuals. If v_max>=k-1, removing that residual gives

    delta_k <= delta_(k-1)+e_(k-1)-e_k <= delta_(k-1).

Otherwise v_max<=k-2. The selected-position block-length proof in Section 2 of the strict-rectangle all-rank theorem applies verbatim with V=k(k-1)/2-e_k-delta_k. It yields, where s is the length of the tail starting at the first selected position,

    b >= n - n(k-e_k-delta_k)/s + (n-s)/2,     k<=s<=n.    (A)

If k-e_k-delta_k<0, the right side is strictly decreasing in s; if it is nonnegative, the right side is concave. Thus its minimum is at an endpoint in either case. At s=n it is n-k+e_k+delta_k>b, because b<=n-k+e_k and delta_k>0. Hence the other endpoint must be feasible:

    b >= n(e_k+delta_k)/k + (n-k)/2.

Equivalently

    delta_k <= (k/n)(b-(n-k)/2)-e_k
             <= (n-k)(k/2-e_k)/n
             <= k(n-k)/(2n) <= n/8.                    (B)

This proves the claim by induction and integrality. In particular every prefix discrepancy is bounded above by

    E_n(b)=max(0, max_(1<=k<=n) floor((k/n)(b-(n-k)/2)-e_k)),

and also by floor(n/8). For b=0 this bound is zero. When n<=7 it is zero for every b, so the **full row-prefix majorization theorem is valid in those squares**.

For any row parameter T, the positive-part prefix identity gives the actual row cost F(T) at most its balanced-row cost plus E_n(b), and cost zero for T<=0. Applying Sections 3–5 of the strict-rectangle all-rank proof (which need only m<=n after row majorization) yields Theorems 1 and 3, with lower construction from the same regular surface degeneration.

In particular the remaining square problem cannot be solved merely by strengthening an isolated-row claim without using additional structure: for n>=8 the inequality (B) permits positive discrepancy. A useful further necessary condition for a *first* positive discrepancy at k is obtained from (A) and b<=n-k+e_k:

    (n-s)(2(k-e_k)-s) >= 2n delta_k.

Thus the violating selected prefix lies in a tail of length s<2(k-e_k)<=2k. This short-tail localization is relevant to future coupled-row order repairs.

## 2. Sharp small cost bounds through T=3

For the additional exact ranks we need only n>=8; n<=7 is covered by Theorem 1 and reflection. From the existing rectangular and square rank-four proofs,

    F(1)<=1+1_(b=n-1),
    F(2)<=3+1_(b>=ceil(5n/6-3/2))+1_(b=n-1).

For n>=8 the latter threshold is <=n-2. We prove the analogous bound

    F(3)<=6+1_(b>=ceil(3n/4-2))+1_(b>=n-2)+1_(b=n-1).    (C)

Select k positions with positive weights w_j=u_(i_j)+3 in {1,2,3}, with total W and minimum weight mu>=1. Applying the same block-tail argument, the weighted sum of their negative residuals times block lengths is at most 3k-W+(s-k)(3-mu). Comparison to the tail upper bound gives

    b >= n(k-4+mu)
           - n(k(k-1)/2+k mu-W)/s + (n-s)/2.

The right side is concave when the coefficient k(k-1)/2+k mu-W is nonnegative and strictly decreasing otherwise. Hence its minimum is at an endpoint. The two endpoint values are

    f(k)=n(k/2-3+W/k)-k/2,
    f(n)=n(k-4+mu)-k(k-1)/2-k mu+W.                   (D)

For k=7 and W>=7 both endpoints are >n-1 (the second is minimized at mu=1, since n>=k). Thus at most six positions can have positive weight. Let k be the total number, W=F(3); note W=F(2)+k.

If W>=10 and k<=4, then F(2)>=6, impossible. If k=5 or6, both endpoints in (D) are >n-1, using W>=10 and mu>=1. Thus W<=9. For W>=9 and k<=4, F(2)>=5 requires b=n-1; for k=5,6 the endpoints are again >n-1. Thus W>=9 implies b=n-1.

For W>=8 and k<=3, F(2)>=5 implies b=n-1. If k=4 and b<=n-2, necessarily W=8 and F(2)=4. At most one weight is 3 (two zero residuals require b=n-1), so the four weights are either (2,2,2,2) or (3,2,2,1); (D) gives both endpoints >=n-2. If k=5,6, (D) with W>=8 and mu>=1 also gives both endpoints >=n-2. Therefore W>=8 implies b>=n-2.

Finally W>=7 is impossible for k<=2. For k=3, F(2)>=4 requires b>=ceil(5n/6-3/2)>=ceil(3n/4-2). For k=4,5,6 both endpoints of (D), evaluated at W=7, mu=1, are >=3n/4-2, using n>=8. This proves (C).

## 3. Finite symbolic obstruction for ranks 12, 14 and 15 at all widths

For n>=8 the desired lower bounds concern degree d=(3n-2)n-1 for rank 12, d=(3n-1)n-2 for rank 14, and d=(3n-1)n-1 for rank 15. Use the row-degree residual rearrangement w*_i and nondecreasing z_i=w*_i+n(i-1) of the strict-rectangle proof. Since d<3n^2, w*_1<=floor(d/n)<3n, so every contributing row has T=1,2 or3. At most four rows have w>=0 when n>=10: five would imply d>=(4n-10)n>=3n^2. For n=8,9 at most five contribute, since six would give d>=(5n-15)n>=3n^2.

The bounds of Section 2 assign the following nondecreasing upper-cost categories to the possible nonnegative w. Each row has an integer category cost c in {1,...,9}; its w is bounded below by the listed threshold. Write the threshold also as a weaker rational affine bound (A n+B)/12, omitting ceilings.

| c | Lower threshold for w | (A,B) |
|---:|---|---|
| 1 | 0 | (0,0) |
| 2 | n-1 | (12,-12) |
| 3 | n | (12,0) |
| 4 | n+ceil(5n/6-3/2) | (22,-18) |
| 5 | 2n-1 | (24,-12) |
| 6 | 2n | (24,0) |
| 7 | 2n+ceil(3n/4-2) | (33,-24) |
| 8 | 3n-2 | (36,-24) |
| 9 | 3n-1 | (36,-12) |

Because w* is decreasing, its category costs form a nonincreasing sequence c_1,...,c_a of length a<=4 (or <=5 for n=8,9). For any such sequence, put

    Z_i(n)=max_(1<=j<=i) [(A_(c_j)+12(j-1))n+B_(c_j)]/12.

Then z_i>=Z_i(n), and all later z_i are >=Z_a(n), so

    d >= sum_(i=1)^(a-1) Z_i(n)+(n-a+1) Z_a(n).       (E)

This gives a finite symbolic case check, uniform in the unbounded parameter n. For n>=10, choose for each Z_i the affine term of largest slope, breaking ties by largest intercept; it is a valid lower bound even where not the maximizing term. Substituting these into (E) yields a quadratic polynomial lower bound. For each category sequence whose total cost exceeds the target rank, subtract the target degree and expand in x=n-10. All three coefficients of the polynomial multiplied by 12 are nonnegative, with strictly positive constant coefficient. This proves that sequence impossible for every integer n>=10. For n=8,9 use the exact integer thresholds in (E).

The following complete reproducible certificate checks precisely these finite symbolic inequalities. There is no numerical width cutoff in the polynomial step. All arithmetic is integer; all patterns are enumerated by combinations with replacement. This is a finite arithmetic certificate, not a random experiment.

```python
from itertools import combinations_with_replacement
CATS = [(0,0),(12,-12),(12,0),(22,-18),(24,-12),
        (24,0),(33,-24),(36,-24),(36,-12)]

def patterns(pmax):
    for p in range(1,pmax+1):
        for a in combinations_with_replacement(range(1,10),p):
            yield a[::-1]

def target(r):
    # d = 3*n*n - j*n - k
    return (2,1) if r==12 else (1,16-r)

def affine_bound(a):
    z=[]
    for i,c in enumerate(a):
        A,B=CATS[c-1]
        v=(A+12*i,B)
        z.append(max(z[-1],v) if z else v)
    p=len(a); A,B=z[-1]
    return (A, B-(p-1)*A+sum(x for x,y in z[:-1]),
            -(p-1)*B+sum(y for x,y in z[:-1]))

for r in (12,14,15):
    j,k=target(r)
    for a in patterns(4):
        if sum(a)<=r: continue
        A,B,C=affine_bound(a)
        A-=36; B+=12*j; C+=12*k
        assert A>=0 and 20*A+B>=0 and 100*A+10*B+C>0
    for n in (8,9):
        lo=[0,n-1,n,n+(5*n-9+5)//6,2*n-1,2*n,
            2*n+(3*n-8+3)//4,3*n-2,3*n-1]
        for a in patterns(5):
            if sum(a)<=r: continue
            z=[]
            for i,c in enumerate(a):
                v=lo[c-1]+i*n
                z.append(max(z[-1],v) if z else v)
            d=sum(z)+(n-len(a))*z[-1]
            assert d>3*n*n-j*n-k
```

Therefore the obstruction cost is <=r at the degree one below each proposed gonality. The acyclic-order divisor has rank -1, so rank(D)+1<=r and no rank-r divisor exists at that degree. Adding chips preserves rank, excluding all smaller degrees.

## 4. Matching upper bounds and small squares

The [plane-section degeneration](all-complete-base-slopes-agent8.md) attains uniform rank R_n(g)=C_n(g)-1 for base degree g<n^2. For g=3n-2 the balanced row constants (2,2,3,...,3) have capacities (3,2,2,1,0,...), giving rank 6+3+3+1-1=12. For g=3n-1 the capacities are (3,3,2,1,0,...), giving rank 15. Subtracting one effective chip yields the rank-14 upper bound.

For 5<=n<=7 these degree bands lie in the lower half and Theorem 1 gives exactly the displayed values. For n=4 the genus is 33 and canonical degree is 64. The lower-half function of Theorem 1 gives M(24)=4, M(25)=4, and M(20)=M(21)=M(22)=3. Riemann-Roch gives M(39)=11,M(40)=12; M(42)=13,M(43)=14,M(44)=15, as desired. This covers every n>=4.

The numerical all-square problem for n>=8 and arbitrary higher ranks remains open. The present results distinguish isolated-row discrepancy from the global optimization, which is already completely solved by the column concentration lemma. Independent review, including the small exact symbolic certificate, is needed. No verified-original-problem count increment is claimed.
