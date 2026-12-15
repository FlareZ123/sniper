# High-cost inactive finite-orbit ratio: drift-chain reduction to denominators 1 and 2

**Author-level analytic result, 2026-12-15.** This strengthens [the inverse-mesh theorem](zhai-high-cost-resonance.md). It is not a solution of the original Zhai conjecture. The independent proof obligation is the analytic gap/metric argument below, not merely the finite diagnostics.

## Statement

Use the notation of the inverse-mesh theorem: q components, finite difference order m, primitive difference p, inverse v, theta=v/m, equal jump cost a=h/q, inactive common phase phi<=h, 0<=phi<1. Set R_q=2/3-1/(6q^2).

If 256<=h<m<=2q+1 and mu/D>=R_q, there exists a reduced A/b with b=1 or 2 and |b v-A m|<8m/h. In the denominator-two case necessarily A=1 and
```
m/q > 9/5,
24/25 < h*|2v-m|/m < 9/8.
```
Thus every other high-cost inactive case is excluded, uniformly in the integer shift z and real phase phi. This is a finite list of resonance *types*, not a finite list of parameter tuples.

## 1. Drift-chain gap lemma

Let theta=v/m and gcd(A,b)=1, 2<=b<=6, 0<delta=|b theta-A|<1/b. For b<=j<=m consider the first j inverse anchors. Denote their normalized cyclic gaps by G and the largest by L_j. Then
```
L_j >= (1-(j-b)delta)_+/b,
sum G^2 <= delta+b delta^2+(1-(j-b)delta)_+^2/b.    (1)
```
For these gap statistics we can reflect theta to 1-theta and A to b-A, so assume epsilon=theta-A/b=delta/b>0. The b starting anchors i=0,...,b-1, in their true cyclic order, are x_r=r/b+i_r epsilon, where i_r is the unique index with i_r A congruent r modulo b. Indeed their perturbations have absolute pairwise difference <1/b. Put i_b=i_0 and x_b=x_0+1. The subsequent anchors on chain r advance by delta; its last index t_r lies in [j-b,j-1]. Define the formal exterior remainder
```
E_r = 1/b+(i_(r+1)-t_r)*epsilon.
```
These remainders sum to 1-(j-b)delta. Their deviations eta_r from their mean X=(1-(j-b)delta)/b sum to zero and satisfy |eta_r|<=delta (use i_(r+1) in [0,b-1] and t_r in [j-b,j-1]).

On each interval from x_r to x_(r+1), use the consecutive chain-r anchors in that interval, together with the interval endpoints, stopping at the first next-chain start. This is a subpartition of the true prefix. Its subintervals are at most delta long except possibly the positive exterior remainder (E_r)_+. Squared lengths of the short intervals sum to at most delta times their total length, hence at most delta globally. Refining a partition decreases the sum of squared lengths. Finally the scalar inequality
```
(x+e)_+^2 <= x_+^2+2*x_+*e+e^2
```
and sum eta_r=0 give sum (E_r)_+^2<=b X_+^2+b delta^2. This proves the square bound, including chain overlap and wrap.

For the other direction, the union of the b directed chain arcs from their starts to their last anchors has total length at most (j-b)delta. Its complement, if nonempty, has at most b components and contains no prefix anchors. Some complementary interval therefore has length at least (1-(j-b)delta)/b. If this numerator is nonpositive the lower bound is automatic.

## 2. Mean and diameter

Write rho=m/q, y=delta*h, c=rho/(2b), and
```
J(y) = 1-y+y^2/3   (0<y<=1),
       1/(3y)     (y>=1).
E = rho/2 * ((b-1+1/b)/h+delta+b delta^2).
```
The earlier layer-cake envelope gives mu <= (1+(q-1)a)/2 + C/(qm), where C<=sum lambda_j Q_j, lambda_j=clamp(h-j+1,0,1), and Q_j=m^2*(sum G^2)/2-m/2. For j<b use Q_j<=m^2/2; for j>=b apply (1). For decreasing f(x)=(1-delta*x)_+^2, sum_{j>=b}lambda_j f(j-b)<=1+integral_0^h f(x)dx=1+h J(y): for k=j-b>=1 the lambda weight is the length of [k-1,k] intersected with [0,h-b], and f(k)<=f(x) on that interval. Thus
```
mu/h <= (1+1/h-1/q)/2 + c J(y)+E.              (2)
```

For the diameter put t=h-phi, j=ceil(t+1). If j<=m-1, an inverse arrival of size H_j-1, where H_j=m L_j is the largest integer gap, supplies a cell with d_n>=j for n=min(q-1,H_j-2). The exact route envelope is at least n*a+s+min(d_n,I_1), since inactive I_l is nondecreasing. As s ranges over the cell, sup(s+min(j,I_1))=1+h: take s approaching phi from below when phi>0, or 1 from below when phi=0. Here the selected n is nonnegative, because j<m. Since j-b<=h, (1) gives H_j>=(m/b)(1-y)_+, and m/b<=q+1/2. Hence n>=(m/b)(1-y)_+-2. If j>=m, then h>m-2, and delta>=1/m implies (rho/b)(1-y)_+<2/(bq)<=1/q. In that case the baseline D>=1+(q-1)a suffices. In either case,
```
D/h >= 1+1/h+2c(1-y)_+-2/q.                    (3)
```
These are bounds on the full metric, not on a surrogate metric with its first-cycle holes filled.

## 3. Exclude b=3,...,6

By the inverse-mesh theorem an offending configuration has b<=6 and delta<8/h. Also q>=128 and rho<=257/128. Combine (2),(3), writing R=R_q:
```
R D/h-mu/h >= (R-1/2)(1+1/h)
                +c*[2R(1-y)_+-J(y)]
                -(2R-1/2)/q-E.
```
The bracket is >=-1/3: for y<=1 it is (2R-1)(1-y)-y^2/3, and for y>=1 it is -1/(3y). Set R0=2/3-1/(6*128^2), r0=257/128. A uniform lower bound is therefore
```
R0-1/2-r0/(6b)-5/(6*128)
 -(r0/2)*((b-1+1/b+8)/256+b*64/256^2).
```
Its exact values for b=3,4,5,6 respectively are 12121/2359296, 22373/786432, 53051/1310720, 13819/294912, all positive. This excludes every denominator 3 through 6.

## 4. Narrow the denominator-two case

For b=2 and upper bound r on rho use the more precise error
```
E(r,2,y) = r/2*((3/2+y)/256+2*y^2/256^2).
```
For y<=1 the bracket decreases and E increases. For a terminal y0 with negative bracket, the uniform lower bound over 0<y<=y0 is
```
R0-1/2+(r/4)*[(2R0-1)*(1-y0)-y0^2/3]
 -5/(6*128)-E(r,2,y0).
```
For y>=1 the lower bound R0-1/2-r/(12*y)-5/(6*128)-E(r,2,y) is concave, so its minimum over a closed interval occurs at an endpoint. With r=9/5, endpoint values at y=1,8 are 1307/983040 and 52219/491520. This excludes all y if rho<=9/5. With r=r0, the lower-tail endpoint y=24/25 gives 46607591/15728640000; upper-tail endpoints y=9/8,8 give 15749237/14495514624 and 1229/12288. All are positive. As |2theta-A|<8/256, coprimality and 0<theta<1 force A=1. The stated restriction follows.

## 5. Evidence and limits

- [Exact replay](check_drift_chain.py): 163,528 inverse-gap checks (both inequalities), 3,096 exact rational piecewise full-metric checks, nine rational endpoint margins. The finite replay does not establish uniformity; the above analytic proof does.
- [Lean companion](DriftChain136.lean): kernel-checks the positive-part square inequality and all nine margin inequalities, no sorry or nonstandard axioms. The cyclic geometry and measure argument remain mathematical prose.
- Remaining high-cost cases: denominator-one and the narrow denominator-two resonance. The original task includes substantially more than this high-cost range; no original-conjecture completion is claimed.
