# Strong interval positivity and unequal real slopes

Agent 45, 2026-12-13. Author-level companion to the [frozen complete Liu–Xiao Question 4.1 proof](complete-agent45.md), not a second original-problem count. The companion strengthens that proof to unequal row comparisons and to real parameters.

## Statement

For real \(\beta\ge1,\gamma>0,d\ge0\), define
\[
b_c(k)=\binom{c+\beta k}{k},\quad
D_{n;r,s}(q)=\sum_{r\le k\le n-s}b_{d-\gamma n}(k)q^k,\quad
0\le n\le \lfloor d/\gamma\rfloor.
\]
Use the usual generalized binomial falling product, and \(r,s\) nonnegative integers. Then:

1. If \(2\gamma\ge\beta\), the interval-truncated rows are coefficientwise log-concave at every internal \(n\).
2. If \(\gamma\ge\beta\), they are **strongly** coefficientwise log-concave: for every \(1\le n\le m<\lfloor d/\gamma\rfloor\),
\[
D_{n;r,s}D_{m;r,s}-D_{n-1;r,s}D_{m+1;r,s}\ge_c0.
\]
3. Reversal and the two-input threshold expansion in the frozen manuscript give the double PLC property for the reversed affine-binomial triangle
\[
a(n,k)=\binom{d-\gamma n+\beta(n-k)}{n-k}.
\]
Thus the source array \(\beta=\gamma=\alpha\) works for every real \(\alpha\ge1\), and all its doubly truncated polynomials have the strong property.

The sufficient slope bounds are not claimed necessary. For example, \(\beta=4,\gamma=1,d=5\) does fail the interval property: at \(n=4,r=0,s=3\), the degree-two middle coefficient is \(25\), and the preceding/following product coefficient is \(28\). This is only an obstruction in the generalized unequal-slope family.

## 1. Factorization and monotone shifted ratios over the reals

Define \(T(z)=1+zT(z)^\beta\) formally. The identity
\[
B_c(z):=\sum_{k\ge0}b_c(k)z^k=T(z)^c B_0(z)
\]
holds for all real \(\beta,c\). Indeed, for each fixed coefficient degree, both sides are polynomials in \(\beta,c\) over the rationals. On the right this follows by recursive coefficient determination of \(T\) and formal binomial expansion of \(T^c\). The identity was proved by Pascal recursion for every integer \(\beta\ge1,c\ge0\) in the frozen proof; first polynomial continuation in \(c\), then in \(\beta\), establishes it identically. For \(\beta\ge1,h>0\), the coefficients of \(T^h\) are nonnegative by the formal Lagrange inversion formula
\[
[z^k]T^h=\frac{h}{k}\binom{h+\beta k-1}{k-1}\quad(k\ge1),
\]
with constant one. The formula is obtained by setting \(U=T-1=z(1+U)^\beta\) and using \([z^k]f(U)=k^{-1}[u^{k-1}]f'(u)(1+u)^{\beta k}\). Here the upper argument is at least \(k-1\), so positivity follows directly.

We need a monotone-ratio fact for arbitrary nonnegative real intercepts: if \(c\ge a\ge0\), then \(b_c(k)/b_a(k)\) is nondecreasing in \(k\). For \(k\ge1\),
\[
\partial_a\log b_a(k)
=\sum_{i=0}^{k-1}\frac1{a+\beta k-i}
=\frac1k\sum_{i=0}^{k-1}f_k(i/k),\qquad f_k(x)=\frac1{\beta-x+a/k}.
\]
Each \(f_k\) is increasing and convex on the relevant grid (all arguments are strictly below 1), and \(f_{k+1}\ge f_k\). For any increasing convex \(f\) on \([0,1)\), its equally weighted left-grid averages are nondecreasing in grid size. Indeed, for \(0\le i<k\),
\[
i/k=(1-i/k)\frac{i}{k+1}+(i/k)\frac{i+1}{k+1}.
\]
Convexity bounds the average at size \(k\) by the weighted size-\((k+1)\) average with weights \(1/k\) at \(0\), \((k-1)/k^2\) at each other grid point. Compared with equal weights \(1/(k+1)\), the excess mass is at the smallest argument, so increasing \(f\) bounds this by the equal-weight average. This proves monotonicity of the displayed logarithmic derivative, also at \(k=0\) where it is zero. Integration from \(a\) to \(c\) proves the ratio fact.

More generally, for integer \(\delta\ge0\), if \(c\ge a+\beta\delta\) and \(a\ge0\), then
\[
k\longmapsto b_c(k)/b_a(k+\delta)
\quad\text{is nondecreasing}. \tag{1}
\]
Factor this into \(b_c(k)/b_{a+\beta\delta}(k)\) and
\[
\prod_{i=1}^{\delta}\frac{k+i}{a+\beta\delta+(\beta-1)k-i+1}.
\]
The first factor was just proved monotone. Each factor in the product has positive denominator, with cross-product difference between consecutive \(k\) equal to \(a+\beta(\delta-i)+1>0\). This proves (1).

## 2. Strong coefficientwise comparison by reflection

Fix \(1\le n\le m<\lfloor d/\gamma\rfloor\). Set \(A=n-s\), \(B=m-s\), \(c=d-\gamma n\), \(e=d-\gamma m\ge\gamma\), and write
\[
P=B_c,\quad Q=B_e,\quad F=B_{c+\gamma},\quad H=B_{e-\gamma},\quad K=T^\gamma.
\]
Then \(F=PK\), \(Q=HK\), with nonnegative \(K\). If \(A\le r\), the earlier row at \(n-1\) is empty and the result is immediate. Otherwise \(r<A\le B\).

First compare the products with **unchanged** upper bounds:
\[
P_{[r,A]}Q_{[r,B]}-F_{[r,A]}H_{[r,B]}\ge_c0. \tag{2}
\]
For a degree \(S\) between \(2r\) and \(A+B\), define \(L=\max(r,S-B)\), \(U=\min(A,S-r)\). Outside that degree range both coefficients are zero. The number \(\delta=S-L-U\) satisfies \(0\le\delta\le B-A=m-n\): it equals zero when \(S\le A+r\), equals \(S-A-r\) when \(A+r<S\le B+r\), and equals \(B-A\) otherwise.

Expand both sides of (2) using \(Q=HK,F=PK\), and group by the kernel index \(t\ge0\). For each \(t\), the common coefficient factor is \(K_t\). The first product sums \(P_iH_{S-t-i}\) over
\[
i\in I=[L,U]\cap[0,S-t],
\]
and the second over
\[
i\in J=[L-t,U-t]\cap[0,S-t].
\]
These descriptions follow simply by substituting the convolution index \(t\) and imposing the two interval constraints. Cancel \(I\cap J\). Every index \(i\in J\setminus I\) has \(i<L\), and the reflection
\[
i'=L+U-t-i=S-t-\delta-i
\]
is an injective map into \(I\setminus J\). Indeed the uncut interval bounds give \(L\le i'\le U\); since \(\delta,i\ge0\), \(i'\le S-t\); and \(i<L\) implies \(i'>U-t\). In particular \(i'>i\). Writing the other indices as \(S-t-i=i'+\delta\) and \(S-t-i'=i+\delta\), (1) gives
\[
P_i H_{i'+\delta}\le P_{i'}H_{i+\delta},
\]
because \(c-(e-\gamma)=\gamma(m-n+1)\ge\beta\delta\) when \(\gamma\ge\beta\). Each negative-only term is therefore dominated by a distinct positive-only term. All leftover positive terms are nonnegative. This proves (2). For the adjacent case \(m=n\) it proves (2) for *every* \(\gamma>0\), since then \(\delta=0\).

Now impose the actual earlier/later upper bounds \(A-1,B+1\). Their coefficient interval for \(F\) is \([\max(r,S-B-1),\min(A-1,S-r)]\). Compared with \([L,U]\), it is unchanged if \(S\le A+r-1\); it only removes the upper term if \(A+r\le S\le B+r\); and if \(S>B+r\) it exchanges \(F_AH_{S-A}\) for \(F_{L-1}H_{B+1}\). In this last case let \(\delta'=B-A+1\). Then \(S-A=L-1+\delta'\), \(B+1=A+\delta'\). By (1),
\[
F_{L-1}H_{B+1}\le F_AH_{S-A},
\]
since the intercept difference \((c+\gamma)-(e-\gamma)=\gamma(m-n+2)\) is at least \(\beta\delta'\) under \(\gamma\ge\beta\). For \(m=n\), this needs only \(2\gamma\ge\beta\). Thus the actual coefficient is no larger than the fixed-interval coefficient, and (2) proves both claimed inequalities.

## 3. Reversal and scope

Reversal multiplies both compared products by \(q^{n+m}\) and substitutes \(q^{-1}\), so preserves coefficientwise nonnegativity. The threshold expansion in the frozen proof extends verbatim with total index sum \(n+m\) instead of \(2n\). This proves the claimed double preservation and strong polynomial companion. The source question has integer alpha and was already addressed by the frozen complete candidate; the present theorem is an independent generalization of its main argument, not an additional original solution.

For the counterexample at \((\beta,\gamma,d)=(4,1,5),n=4,r=0,s=3\), the middle degree-one coefficient is \(\binom5 1=5\), while the preceding row is just 1 and the next degree-two coefficient is \(\binom8 2=28\); hence the difference \(25-28=-3\). This illustrates the genuine parameter dependence when the two slopes differ.
