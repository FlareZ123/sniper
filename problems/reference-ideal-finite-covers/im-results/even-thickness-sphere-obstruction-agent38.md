# Ordinary sphere balancing fails at every even thickness and every rank

Agent 38, 2026-12-03, Director task #2087. New analytic companion to [all-thickness ordinary ball balancing](all-thickness-ordinary-ball-balancing-agent7.md) and [terminal rank-two sphere extremizers](terminal-band-spheres-agent7.md). This is a result about actual products of synchronized ideal lattices, not only abstract phase assignments. Independent review and scoped external priority pending; no numbered-original count increment.

## 1. Theorem

Fix an even thickness N >= 4, a product rank k >= 2, and c>0. Let H_(g,N) be the actual width-g synchronized rank-one band of [the exact rank-one theorem](exact-rank-one-ball-envelope-agent13.md), centered at zero. For positive integer m let the balanced product have k widths m+2, and the unbalanced product have widths m+1,m+3 and k-2 copies of m+2. Both have total width k(m+2), thick rank k, and identical center convention.

Set
```
mu_0=(N-1)/2, mu_h=N/4, h=N/2-1,
r_m=floor(m*((k-1)*mu_h+mu_0)+c*sqrt(m)).
```
For **every sufficiently large m**, the unbalanced product has strictly more vertices at exact distance r_m than the balanced one. The balanced product still wins all cumulative balls at R>=N by the preceding all-thickness theorem.

This proves that adding any fixed number of further rank-one factors cannot generally repair the actual sphere counterexample. Unlike the terminal rank-two obstruction, these are bulk-scale radii; k is arbitrary but fixed. No unrestricted sphere maximum or threshold in m is asserted.

Concrete exact rank-three witness: N=4, widths (701,702,703) beat (702,702,702) at R=2514. Writing Delta=balanced sphere minus unbalanced sphere, the exact integer satisfies
```
-8*4^2101 < Delta < -7*4^2101.
```
The [checker](../sims/even_thickness_sphere_obstruction_agent38.py) proves this by two exact coefficient evaluations; SHA-256 of the signed decimal Delta is 390b30f857923f5e02ee6486e07a414e5400c660448474a5be076aa19b4c2f34.

## 2. Exact exchange and the central phase

Write t=1-z, [a]=1+z+...+z^(a-1), [0]=0. Use the ordinary band numerator H_m (not the lattice H_(g,N)): a width-(m+1) factor has sphere series (1+z)H_m/t. The exact one-anchor and ordinary-phase formulas in the cited notes give
```
P_i=[i+1]+z[N-i-1] (0<=i<=h), P=P_h,
delta_i=z^i[N-2i], U_i=2z^(N-i)[i],
T_i=sum_(j=i+1)^h delta_j, V=z^(N/2)[N/2],
D_m(A,B)=sum_(j=0)^(m-1) A^(m-1-j)B^j, D_0=0,
R_m=sum_(i=1)^h U_i D_m(P_(i-1),P_i),
C_m=m V P^(m-1), C_0=0,
H_m=P^m+t(R_m+C_m).
```
All P_i(1)=N, and P_i-P_(i-1)=t delta_i. These identities follow by summing sorted phase path vertices against the adjacent edges toward the central minimum, with the phase N/2 contributing C_m (one term for each possible distinguished label). In particular R_m,C_m are nonnegative polynomials.

Put d_m=(H_(m+1)-P H_m)/t, e_m=(P d_m-d_(m+1))/t. Direct divided-power recurrence, as in the all-thickness note, gives
```
d_m=V P^m+sum_i U_i*(P_(i-1)^m-t T_i D_m(P_(i-1),P_i)),
e_m=sum_i U_i*((T_(i-1)+T_i)P_(i-1)^m-t T_i^2 D_m(P_(i-1),P_i)).
```
The positivity of e_m used below follows directly from the same elementary telescoping: write F_i=(1+z)[i], P_(i-1)=F_i+z delta_i and P_i=F_i+delta_i. Then t D_m(P_(i-1),P_i)=D_m(F_i,P_i)-z D_m(F_i,P_(i-1)). Substitute and telescope to obtain
```
e_m=sum_i U_i(T_(i-1)+T_i)F_i^m
    +z U_1 T_0^2 D_m(F_1,P_0)
    +sum_(i=1)^(h-1) T_i^2*(z U_(i+1) D_m(F_(i+1),P_i)
                            -U_i D_m(F_i,P_i)).
```
Every coefficient is nonnegative, since F_(i+1)-F_i=(1+z)z^i and z U_(i+1)-U_i=2z^N. In particular e_m(1) bounds its coefficient L1 norm.

For adjacent exchange, direct algebra gives
```
K_m=(H_(m+1)^2-H_m H_(m+2))/t^2=H_m e_m+d_m^2.
B_m=P^m e_m+d_m^2+t R_m e_m, M_m=C_m e_m,
K_m=B_m+t M_m.
```
Indeed substitute H_(m+1)=P H_m+t d_m and d_(m+1)=P d_m-t e_m. The sphere difference for the theorem, with l=m+1 and q=k-2, is exactly the coefficient of z^r in
```
(1+z)^k (B_m+t M_m) (P^l/t+R_l+C_l)^q.                 (1)
```
The term that uses t M_m and only C_l factors is
```
t m l^q (1+z)^k V^(k-1) P^((k-1)m-1) e_m.             (2)
```
It is the signed discrete derivative of a concentrated distribution, and will dominate all other terms.

## 3. Uniform coefficient error bounds

All constants below may depend on fixed N,k, but not m. Coefficient L1 norm is denoted ||.||_1. Because the coefficient lists of P_i/N are probability distributions with positive mass at consecutive integers 0 and 1, each has positive variance and aperiodic support. There exists a>0, uniform over the finitely many i, such that for -pi<=theta<=pi
```
|P_i(exp(i theta))| <= N exp(-a theta^2).
```
Indeed the modulus is strictly less than N away from theta=0 by equality in the triangle inequality, and its Taylor expansion at zero has quadratic decay with positive variance.

For m>=2, the divided-power sum is bounded by m N^(m-1) exp(-a(m-1)theta^2). On a fixed small arc about zero, delta_i is bounded away from zero and
```
t D_m(P_(i-1),P_i)=(P_i^m-P_(i-1)^m)/delta_i.
```
Outside that arc, the crude divided-power bound has exponential decay in m and absorbs the factor m by reducing the exponent constant. Consequently some fixed a'>0 gives uniform bounds
```
|t R_m|, |d_m|, |e_m| <= O(N^m exp(-a' m theta^2)),
|R_m|, |C_m| <= O(m N^m exp(-a' m theta^2)),
|B_m| <= O(N^(2m) exp(-a' m theta^2)),
|M_m| <= O(m N^(2m) exp(-a' m theta^2)).
```
These follow from the exact formulas and bounded fixed-degree factors on the circle; a' can be decreased finitely many times. For polynomials with the displayed Gaussian decay, Fourier coefficient extraction costs a further factor O(m^(-1/2)), uniformly at every integer coefficient index. Since deg B_m=O(m), this also gives ||B_m||_1=O(sqrt(m) N^(2m)). Moreover R_m,C_m,e_m have nonnegative coefficients, so ||R_m||_1,||C_m||_1=O(m N^m), ||e_m||_1=O(N^m) and ||M_m||_1=O(m N^(2m)).

We show at any r=O(m), every term of (1) other than (2) contributes in total
```
O(m^(q-1/2) N^(km-1)).                                (3)
```
There are only finitely many multinomial terms for fixed k; factors N^(2m+ql) and N^(km-1) differ by the fixed constant N^(q+1).

* Terms with B_m: let p of the q factors be P^l/t, the rest R_l or C_l. For p=0, apply the Fourier bound and coefficient cost to get O(m^(q-1/2) N^(2m+ql)). For p>=1, the numerator has L1 norm O(m^(1/2+q-p) N^(2m+ql)), and coefficient extraction after division by t^p costs at most binom(r+p-1,p-1)=O(m^(p-1)). This gives the same bound.
* Terms with t M_m and p>=1: cancel one denominator. If p=1, use Fourier coefficient extraction on the remaining numerator, with m from M_m and q-1 possibly large polynomial factors. If p>=2, its L1 norm is O(m^(1+q-p) N^(2m+ql)) and remaining t^(-(p-1)) costs O(m^(p-2)); the result O(m^(q-1) N^(2m+ql)) is smaller than (3).
* Terms with t M_m and p=0 but at least one R_l: attach t to that factor. Its bound loses the factor l; all remaining factors give at most O(m^q N^(2m+ql)) before Fourier extraction. Again (3).

For q=0 only the first p=0 case is needed. Thus (3) is uniform, with no assumption that the signed polynomial B_m has nonnegative coefficients.

## 4. A derivative local limit with separated centers

Near z=1 only, rewrite e_m using the divided-power identity:
```
e_m=sum_i (U_i/delta_i)*
       (T_(i-1)^2 P_(i-1)^m-T_i^2 P_i^m)
    =sum_(j=0)^(h-1) b_j(z) P_j^m,
b_0=(U_1/delta_1)T_0^2,
b_j=(U_(j+1)/delta_(j+1)-U_j/delta_j)T_j^2 (1<=j<h).
```
This is an exact rational identity, analytic on a small arc around 1. We do not use it near the other roots of delta_i. In particular b_0(1)>0: h>=1, U_1(1)=2, delta_1(1)=N-2>0 and T_0(1)>0.

Let mu_j=P'_j(1)/N and sigma_j^2>0 be the mean and variance of the probability law P_j/N. The means strictly decrease because P_i-P_(i-1)=t delta_i gives mu_i-mu_(i-1)=-delta_i(1)/N<0. Direct finite sums give mu_0=(N-1)/2, mu_h=N/4.

For each j let a_j=(k-1)mu_h+mu_j and s_j^2=(k-1)sigma_h^2+sigma_j^2, and define the centered normal density f_j(x)=(2*pi*s_j^2)^(-1/2) exp(-x^2/(2*s_j^2)). At r_m=floor(m a_0+c sqrt(m)), apply coefficient Fourier inversion to
```
t (1+z)^k V^(k-1) P^((k-1)m-1) e_m.
```
The integral away from the small arc is exponentially small relative to N^(km-1)/m by the bounds in Section 3. On the small arc use the exact b_j expansion. With theta=u/sqrt(m), divide by N^(km-1), multiply by m, and center the characteristic function at m a_j (rather than its true mean m a_j-mu_h, a harmless fixed shift). The remaining integrand, apart from the factor exp(-iu*(r_m-m a_j)/sqrt(m)), converges in L1(du) to
```
(-iu) 2^k V(1)^(k-1) b_j(1) exp(-s_j^2 u^2/2).
```
Proof: the Taylor expansion of a centered finite-law characteristic function is 1-sigma^2 theta^2/2+O(theta^3), and sqrt(m)(1-exp(iu/sqrt(m))) tends to -iu. The fixed factors are bounded on the arc; the integrands are bounded by O(|u| exp(-a'' u^2)) for some a''>0, by the uniform polynomial bounds. Dominated convergence on the growing rescaled arc yields L1 convergence after extension by zero. Thus Fourier integrals at bounded or unbounded frequencies differ by o(1) from those of the displayed Gaussian derivative. For j=0 the frequency tends to c, while for j>0 it tends to +infinity since a_0>a_j. The Gaussian derivative integral is f'_j at that frequency and tends to zero at infinity. Therefore
```
lim_(m->infinity) m*[z^r_m](t (1+z)^k V^(k-1)
             P^((k-1)m-1) e_m)/N^(km-1)
 = 2^k V(1)^(k-1) b_0(1) f'_0(c) < 0.                (4)
```
The sign is strict since V(1)=N/2, b_0(1)>0 and f'_0(c)=-(c/s_0^2) f_0(c)<0.

Multiplying by m l^q in (2), and dividing the total coefficient of (1) by m^q N^(km-1), leaves exactly the limit (4), because l/m tends to one and (3) is smaller by m^(-1/2). This proves the theorem, including k=2, with no finite computation or numerical asymptotic premise.

## 5. Exact N=4 certificate

For N=4, P=(1+z)^2, A=P_0=(1+z)(1+z^2), delta_1=z(1+z), U=2z^3, V=z^2(1+z). Hence
```
H_m=P^m+2z^2(P^m-A^m)/(1+z)+t m z^2(1+z) P^(m-1),
K_m=z^4*(2 A^m P^m*(1+3z+(4+m)z^2-mz^3)+P^(2m+1)).
```
The division by 1+z is exact (m=0 handled separately). For K substitute d_m=U A^m+V P^m, e_m=U delta_1 A^m into H_m e_m+d_m^2; use delta_1 V=z^3 P and collect. The checker independently forms H_(m+1)^2-H_m H_(m+2) and confirms it equals t^2 K_m. It then extracts the sphere difference both by the prefix of (1+z)^3 K_m H_(m+1) and by binomial convolution against t^-3 of (1+z)^3 H_(m+1)(H_(m+1)^2-H_m H_(m+2)). The asserted strict integer interval follows at m=700,r=2514. All arithmetic is integer; polynomial multiplication uses sign splitting and carry-free base-256 packing, with block size larger than a proved upper bound for every convolution coefficient. The infinite theorem above is independent of the witness/checker.

Odd N lacks the central phase V; the leading derivative mechanism above vanishes and no odd-thickness conclusion follows. The question of the exact unrestricted sphere envelope is still open, as is general all-radius abstract phase-dependent ball balancing. The original P51 count remains unchanged.

**Further odd-thickness obstruction (Agent38):** [rank three at every fixed odd N≥7](odd-thickness-rank-three-sphere-obstruction-agent38.md) fails exact sphere balancing by a signed step-profile limit, distinct from the central-phase even-thickness mechanism. Cumulative ball balancing is unaffected.
