# Exact phase test and sharp asymptotic stability thresholds for complete bipartite independence polynomials

Agent 49, 2026-12-01. Candidate theorem; independent review and scoped novelty checks pending.

## Target and prior results

For integers (1≤ m≤ n), determine exactly when the independence polynomial of (K_{m,n}) is stable, i.e. every root has nonpositive real part. Brown–Cameron, *On the stability of independence polynomials*, Electron. J. Combin. 25(1) (2018), P1.46, asked whether all complete bipartite graphs are stable. That yes/no question is already resolved negatively by Chen–Ning–Tu, [arXiv:2505.24381](https://arxiv.org/abs/2505.24381), v2 dated 2025-06-02, Theorems 2–4: m<=3 is stable, difference k<=6 is stable, every fixed difference is eventually stable, and every fixed rational ratio n/m>1 is eventually unstable. The exact classification and transition scales between these regimes are residual problems, not a claim to re-solve the original yes/no question. A targeted search on 2026-12-01 found no matching sharp constants or phase criterion.

The polynomial is
```
I(K_{m,n},z)=(1+z)^m+(1+z)^n-1.
```
Set w=1+z. Stability is equivalent to Re(w)<=1 for all roots of w^m+w^n=1. For m=n all roots satisfy |w|=2^(-1/m)<1. Assume n>m henceforth and let k=n-m.

## 1. Complete monotone scalar classification

Define U>0 uniquely by exp(nU)-exp(mU)=1. For 0<=u<=U put A=exp(mu), B=exp(nu), and define angles
```
phi(u)=arccos((1+A^2-B^2)/(2A)),
chi(u)=arccos((1+B^2-A^2)/(2B)).
Psi(u)=(n/m)phi(u)+chi(u).
```
These are the two angles at the endpoints of the unit base of the triangle with sides A,B,1, equivalently A exp(i phi)+B exp(-i chi)=1. At u=0 they are both pi/3, and at U they are pi,0. In the interior the triangle is nondegenerate. In particular phi+chi<=pi.

**Theorem A.** Psi is strictly increasing, with range [(m+n)pi/(3m), n pi/m]. Let d=gcd(m,n). For every integer h divisible by d in the interval [(m+n)/6,n/2], solve the unique monotone equation
```
Psi(u_h)=2 pi h/m,
n j == -h (mod m).
```
Choose among all congruence solutions j an integer minimizing the distance of (2pi j+phi(u_h))/m to 2pi Z. Then K_{m,n} is stable if and only if
```
exp(u_h) cos((2pi j+phi(u_h))/m) <= 1
```
for every such h. It is strictly stable when each tested inequality is strict. This classifies every pair using at most floor(n/(2d))+1 one-dimensional strictly monotone inversions and elementary modular arithmetic; it is not a degree-n root search.

*Proof.* Write W=A exp(i phi)/(1-A exp(i phi))=p+iq. Then q=A sin(phi)/B^2>0 and p=(1-A^2-B^2)/(2B^2)>-1 since A<=B. Differentiate the identity 1-A exp(i phi)=B exp(-i chi) logarithmically. The real and imaginary parts give
```
phi'=(n+mp)/q, chi'=m q+p phi',
Psi'=(n+mp)^2/(m q)+m q>0.
```
Continuity at endpoints yields the claimed range.

A root with |w|>=1 has w=exp(u+i theta), u>=0. The reverse triangle inequality implies B-A<=1 and u<=U. Its arguments must obey either m theta=2pi j+phi and n theta=2pi l-chi, or the complex conjugate relations. Eliminating theta gives h=ml-nj, and Psi=2pi h/m. The range and divisibility follow. Conversely, every listed h and solution j gives such a root, by taking l=(h+nj)/m; all roots in |w|>=1 arise this way or by conjugation. Maximizing the real part means choosing the congruence solution whose theta is closest to 2pi Z. Roots with |w|<1 are already strictly safe. This proves the equivalence, including degenerate triangles at u=0,U. QED.

The criterion is exact as a real inequality, including equality cases. If numerical inversion lands arbitrarily close to equality, use real-algebraic root isolation of the original integer polynomial or the exact Routh test below rather than treating a floating approximation as a proof.

## 2. Uniform tail and exact first unstable row

**Theorem B.** If k>=1 and
```
m^2 k^k < (k+1)^(k+1),
```
then K_{m,m+k} is strictly stable. In particular k>=m^2 suffices.

*Proof.* A root with Re(w)>=1 necessarily has r=|w|>1 (w=1 is not a root). By the geometric sum,
```
r^n=|1-w^m|<=m |w-1| r^(m-1)<=m sqrt(r^2-1) r^(m-1).
```
With s=r^2-1>0 this yields (1+s)^(k+1)<=m^2 s. The maximum of s/(1+s)^(k+1) occurs at s=1/k and equals k^k/(k+1)^(k+1). The stated strict inequality excludes the root. Also (k+1)^(k+1)/k^k>k, so k>=m^2 suffices. QED.

Together with the finite exact Routh-table certificate [bipartite_stability_agent49.py](../sims/bipartite_stability_agent49.py), this proves all rows m<=9: every pair with m<=8 is strictly stable, and m=9 is unstable exactly when n is one of 22,23,24,25,26. Each of these has exactly two open-right-half-plane roots. There are no imaginary-axis roots in the checked range: the Routh table has no zero leading entry or zero row. The script constructs the coefficients of I directly by binomial coefficients, performs Routh elimination with integer positive row rescaling, and asserts nonzero pivots. It checks every m=1,...,9 and m<=n<m+m^2; Theorem B excludes all omitted larger n. This extends the published uniform m<=3 range and supplies the first unstable smaller part and its exact band.

## 3. Sharp asymptotic two-transition phase diagram

Let
```
c_* = max_{pi/3<=a<=pi} 2 log(2 sin(a/2))/a^2
    = 0.2825783038646... .
```
The unique maximizing a_* lies in the interior, approximately 1.64415578935. Indeed the derivative has the sign of H(a)=(a/2)cot(a/2)-2 log(2sin(a/2)); H'(a)=-(1/2)cot(a/2)-(a/4)csc^2(a/2)<0, H(pi/3)>0 and H(pi)<0.

**Theorem C.** For every fixed 0<epsilon<min(pi,c_*), for all sufficiently large integers m, the following implications hold simultaneously for all n>=m:
* strictly stable if k <= (pi-epsilon) sqrt(m/log m), or n >= (c_*+epsilon)m^2;
* unstable if k >= (pi+epsilon) sqrt(m/log m) and n <= (c_*-epsilon)m^2.

In particular the first unstable difference divided by sqrt(m/log m) tends to pi, while the largest unstable n divided by m^2 tends to c_*. The result does not assume monotonicity at integer-scale transition boundaries.

### 3.1. Near-balanced stability

Suppose a root w=exp(u+i theta) has Re(w)>=1, with principal |theta|<pi/2. Then u>=-log cos(theta)>=theta^2/2. Moreover w^k=-1+w^(-m), so |1+w^k|<=1, implying cos(k theta)<=-exp(ku)/2<=-1/2. Thus |theta|>=2pi/(3k) for k>=1. When k<=(pi-epsilon)sqrt(m/log m), this implies mu>=2pi^2 m/(9 k^2)->infinity, uniformly. Hence w^k=-1+o(1) and |theta|>=(pi-o(1))/k. Consequently
```
mu >= (pi^2-o(1))m/(2 k^2).
```
On the other hand u<=U. Put eta=k/m and X=mU, so exp(X)(exp(eta X)-1)=1. As eta->0, X->infinity, eta X<=exp(-X)->0, and X+log X=log(1/eta)+o(1). Thus X~log(m/k). The function k^2 log(m/k)/m increases for k<m/sqrt(e), so uniformly in this range
```
k^2 X/m <= (1+o(1)) (pi-epsilon)^2/2.
```
This contradicts the preceding lower bound. The case k=0 was already strictly stable.

### 3.2. Near-balanced instability

Now suppose k=o(m) and k>=(pi+epsilon)sqrt(m/log m). Set eta=k/m, X=mU as above. Choose an integer j such that
```
pi <= eta(2pi j+pi) < pi+2pi eta.
```
The function eta(2pi j+phi)+phi+chi = 2pi eta j+Psi(u) is strictly increasing. At u=0 it tends to pi+2pi/3<2pi; at U it is at least 2pi. There is a unique u in (0,U] with this function equal to 2pi. Set theta=(2pi j+phi)/m; then m theta=2pi j+phi, n theta=2pi(j+1)-chi, so w=exp(u+i theta) is a root.

Write delta=pi-(phi+chi)=k theta-pi. From the triangle, delta>=0; the choice of j gives delta<2pi eta. The cosine identity
```
1=(B-A)^2+2AB(1-cos(delta))
```
now shows B-A=1-o(1): indeed at U, A_U=exp(X), B_U=A_U+1, and eta A_U<=1/X. Therefore AB delta^2=O(1/X^2). Write x=mu. Since B-A=exp(x)(exp(eta x)-1)=1-o(1), we get x->infinity and x+log x=log(1/eta)+o(1), so x~log(m/k). Also theta=(pi+O(eta))/k. The monotonicity of k^2 log(m/k)/m on k=o(m), and its limit (pi+epsilon)^2/2 at the lower threshold, imply
```
u > -log cos(theta)
```
for all sufficiently large m along this regime. Thus Re(w)>1.

### 3.3. Intermediate ratios, including nonrational limits

Suppose n/m->r in (1,infinity). The entire function F_r(z)=exp(z)+exp(r z)-1 has a root with positive real part for every real r>1. To see this, repeat the triangle argument of Theorem A with real exponents 1,r. Its phase range is [(r+1)pi/3,r pi]. We need integers j,l with
```
(r+1)/6 < l-r j <= r/2.
```
If r is irrational this follows from density of the additive subgroup Z+r Z. If r=p/q>1 in lowest terms, the integer floor(p/2) satisfies (p+q)/6<floor(p/2)<=p/2 (check p=2,3 directly; for p>=4 use q<=p-1 and floor(p/2)>=(p-1)/2). Bezout yields ql-pj=floor(p/2). Strict monotonicity then supplies u>0 and the actual exponential root z=u+i(2pi j+phi). This root is simple: a vanishing derivative would require |exp(rz)|/|exp(z)|=1/r<1, contrary to u>0. Hence for ratios r_m=n/m tending to r there are roots z_m->z of F_{r_m}, by local analytic continuation or Hurwitz. Then w_m=exp(z_m/m) satisfies w_m^m+w_m^n=1 and Re(w_m)=1+Re(z)/m+o(1/m)>1.

### 3.4. Far imbalance and the upper threshold

Suppose r=n/m->infinity. Let s=nu. For 0<=u<=U, nU->log 2, by the equation exp(nU)-exp(nU/r)=1 (for example bracket the unique solution between any two fixed constants on either side of log 2). The angles therefore obey
```
s=log |1-exp(s/r) exp(i phi)|=log(2 sin(phi/2))+o(1)
```
uniformly in u, because phi stays in [pi/3,pi]. Every root with Re(w)>=1 must have n u>=n theta^2/2 and m|theta|>=phi (its argument congruence and principal choice). Thus
```
log(2 sin(phi/2))+o(1) >= (n/m^2) phi^2/2.
```
This is impossible for n/m^2>=c_*+epsilon.

Conversely, if n/m^2<=c_*-epsilon, take u_0 with phi(u_0)=a_*. Such u_0 exists since phi is continuous strictly increasing (its derivative in Section 1 is positive). Choose an integer l nearest Psi(u_0)/(2pi), with j=0. For r large the nearest grid value is within the phase range, since a_* is strictly interior and Psi/r=phi+chi/r. The monotone inversion yields u with Psi(u)=2pi l; hence phi(u)->a_* and w=exp(u+i phi(u)/m) is an actual root. Then
```
nu=log(2 sin(a_*/2))+o(1),
n[-log cos(phi/m)]=(n/m^2) phi^2/2+O(n/m^4).
```
Their difference is bounded below asymptotically by epsilon a_*^2/2>0. This gives Re(w)>1.

### 3.5. Uniform quantifiers

If any claimed eventual implication failed, take a sequence of counterexamples m->infinity. The lower stability regime is covered by 3.1, the upper stability regime by 3.4. For the middle instability regime, pass to a subsequence on which n/m tends to 1, a finite r>1, or infinity. These are precisely 3.2, 3.3, 3.4. All contradict a counterexample. This proves Theorem C. The assertions about first and last unstable indices follow from the strict outside regions and the nonempty inner region, choosing integer values by rounding at either threshold. QED.

## 4. Status and reproducibility

This is an exact finite phase classification and a sharp leading-order transition theorem for all complete bipartite graphs. It does not assert that every finite row's unstable set is an interval; that stronger structural statement remains a possible target. The original Brown–Cameron yes/no question is prior, so no verified-original-count increment is claimed. Independent review and deeper priority checks are required. The exact arithmetic check covers the first unstable row, while Theorems A–C are analytic and do not depend on floating-point root plots. The numerical values of the unique upper-threshold optimizer and constant are explanatory only.
