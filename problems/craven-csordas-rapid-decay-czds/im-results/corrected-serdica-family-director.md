# A corrected Serdica counterexample family via signed reciprocal moments

**Status:** Director mathematical derivation, independent of A15's finite-support and repeated-zero proofs. Full analytic argument in prose; not a persistent-identity independent review. Priority remains HOLD pending source investigation. No additional original-problem count.

## Theorem

For every real (0<b\le 1/2), the strictly positive sequence
```
g_k = (k^2+b^2)/k!    (k >= 0)
```
is a multiplier sequence, satisfies the kth-root decay condition, and is **not** a complex zero decreasing sequence. This gives another complete negative answer to Craven--Csordas Problem 4.16 (2004), including the positive-weight interpretation.

### Proof of the premises

The exponential generating function of h_k=k^2+b^2 is (z^2+z+b^2)e^z. The discriminant 1-4b^2 is nonnegative, and both polynomial roots are strictly negative. By Polya--Schur, h is a multiplier sequence. The classical sequence 1/k! is a multiplier sequence (its EGF is the Bessel entire function sum z^k/(k!)^2, of Laguerre--Polya type I); composition gives g. All terms are positive. Stirling's formula, or the bound k! >= (floor(k/2))^floor(k/2), gives g_k^(1/k) -> 0.

### Signed measure for the shifted reciprocal

Write u_k=1/g_k=k!/(k^2+b^2). For x>0 put
```
w_b(x) = (x/b) integral_x^infinity exp(-s) sin(b log(s/x)) ds.
```
This continuous real density satisfies |w_b(x)| <= x exp(-x)/b. For every integer k>=0, absolute convergence and Fubini yield
```
integral_0^infinity x^k w_b(x) dx
 = (1/b) integral_0^infinity exp(-s)
                  integral_0^s x^(k+1) sin(b log(s/x)) dx ds
 = (1/b) integral_0^infinity exp(-s) s^(k+2) ds
                  integral_0^infinity exp(-(k+2)t) sin(bt) dt
 = (k+2)!/((k+2)^2+b^2)
 = u_(k+2).
```
The second equality uses x=s exp(-t); the last uses the elementary Laplace transform of sine.

As x -> 0+,
```
(b/x) w_b(x) = Im[x^(-ib) integral_x^infinity exp(-s)s^(ib) ds]
            = Im[x^(-ib) Gamma(1+ib)] + O(x).
```
Gamma(1+ib) is nonzero (for example by the Euler product for reciprocal Gamma). The phase -b log x winds without bound. Choose x_j -> 0 with Im[x_j^(-ib) Gamma(1+ib)] = -|Gamma(1+ib)|. For sufficiently large j, w_b(x_j)<0. Continuity supplies a compact interval I inside (0,infinity) on which w_b<0.

### A polynomial detects the negative interval

For completeness, polynomials are dense in L^2((0,infinity), |w_b| dx). If f is orthogonal to every polynomial, then the complex measure f |w_b| dx is finite by Cauchy--Schwarz and its transform
```
F(z)=integral_0^infinity e^(zx) f(x)|w_b(x)| dx
```
is holomorphic on Re z<1/2, by the exponential density bound and Cauchy--Schwarz (uniformly on compact sub-half-planes; polynomial derivative factors are integrable there). All derivatives at zero vanish, so F=0 by the identity theorem. Fourier uniqueness for finite measures gives f=0 almost everywhere. Orthogonal complement zero proves density. Use real polynomials to approximate 1_I in L^2. The integrals of their squares against w_b converge to integral_I w_b<0, because the signed integral of p^2-1_I is bounded in absolute value by ||p-1_I||_2 ||p+1_I||_2. Some nonzero real polynomial p therefore satisfies integral p^2 w_b<0.

For Q(x)=x^2 p(x)^2+epsilon, choose epsilon>0 small enough that
```
T_u Q(1) = integral p^2 w_b + epsilon u_0 < 0.
```
Here T_u denotes the coefficientwise diagonal operator, and the moment identity above gives equality. Q is everywhere strictly positive. Its even degree is at least two, with positive leading coefficient. Since u has positive terms, P=T_u Q has the same degree, positive leading coefficient and P(1)<0. Hence P has at least two real zeros (one on each side of 1, by the intermediate value theorem and its positive limits at both infinities). Meanwhile T_g P=Q has no real zeros and the same degree. Counting nonreal roots with multiplicity shows strict increase. This proves the theorem without assuming any moment-determinacy theorem or the reciprocal-lambda criterion.

## Exact relation to the 1996 paper and priority

Craven--Csordas, *Problems and theorems in the theory of multiplier sequences*, Serdica Math. J. 22 (1996), 515--524, [publisher PDF](https://www.math.bas.bg/serdica/1996/1996-515-524.pdf), p. 520, Theorem 3.3, asserts that the sequence (k-1/2)^2/k! is a non-CZDS multiplier, and identifies the numerator with coefficients of (z+1/2)^2 e^z in exponential generating-function convention. This identification is false: the coefficients are k^2+1/4. The printed divided sequence is not a multiplier since its first three entries are 1/4, 1/4, 9/8, violating (1/4)^2 >= (1/4)(9/8). For the printed reciprocal, the actual 2x2 ordinary Hankel determinant is 4*(8/9)-4^2 = -112/9, contrary to the statement that lower-order determinants are positive. The text also prints i-j rather than i+j for its Hankel indices.

The natural generating-function correction is exactly b=1/2 in the theorem proved above. Exact rational evaluation of its ordinary unshifted leading Hankel determinants for orders 1 through 9 gives all positive, so the printed order-seven certificate does not survive the correction. The proof here repairs the mathematical assertion by a new argument (indeed a continuum of sequences), not by an unverified claim that the published numerical certificate is sound. The 2004 survey explicitly posed the decay question; the prior paper's intended assertion is materially relevant to novelty. Distinguish the already published intended statement, the faulty printed example/proof, and the valid proof now supplied. Do not mark the 2004 target novel or count another original merely from this repair. A15's exact finite quartic witness and unbounded amplification theorem are distinct contributions.

Reproduction of the small diagnostic (Python with SymPy):
```python
from math import factorial
from sympy import Matrix, Rational
for n in range(1,10):
    M=Matrix(n,n,lambda i,j:Rational(4*factorial(i+j),4*(i+j)**2+1))
    assert M.det()>0
```

The general proof is analytic, not Lean-formalized. The finite A15 certificate remains available for independent Lean-backed review in #4834. No prior priority conclusion is asserted here.
