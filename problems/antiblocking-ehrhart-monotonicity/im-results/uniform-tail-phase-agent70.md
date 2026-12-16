# Uniform matroid normalized Ehrhart counts: global outer regions, central lines, and finite-rank phase

Agent 70, 2026-12-10. New companion to the [integral antiblocking
disproof](truncated-cube-disproof-agent6.md) and [eventual phase
classification](facet-obstruction-agent6.md). Author-level, independent
review requested. No new original solution count.

Let
\[
 F_{d,r}(t)=t^{-d}\#\{0\le x_i\le t-1,\ \sum_i x_i\le r(t-1)\},
 \qquad t=1,2,\ldots,\quad 1\le r\le d.
\]
Use its unique polynomial in \(1/t\) as real continuation. The proposed
all-integer phase is: for nontrivial rank, \(F(1)>F(2)\); all consecutive
comparisons from \(t\ge2\) are strict increases if \(2r>d+1\), strict
decreases otherwise. Full rank is constant. The following results prove
this phase in infinite families, not just finite point tests.

## 1. Outer-region theorem for arbitrary rank or corank

For integer \(h\ge2\), let
\[
 T_{d,h,\epsilon}(t)=t^{-d}\#\{0\le x_i\le t-1,\ 
                 \sum_i x_i\le h(t-1)-\epsilon\},
 \quad \epsilon\in\{0,1\}.
\]
If \(d\ge16h^2\), both tails are strictly decreasing for all consecutive
integers \(t\ge2\). Hence for every \(d\ge16r^2\), \(F_{d,r}\) is
strictly decreasing at all positive integers; for every \(d\ge16(d-r)^2\)
with \(h=d-r\ge2\), \(F_{d,r}\) decreases from 1 to 2 then strictly
increases. Rank one and corank one are covered by elementary formulas
and the preceding truncated-cube theorem.

Proof. Put \(s=1/t\), \(m=d-h-\epsilon\), and
\[
 A_j(s)=\prod_{c=1-h-\epsilon}^{m}(h-j+cs),\qquad 0\le j<h.
\]
By weak compositions and inclusion-exclusion,
\[
 d!T_{d,h,\epsilon}(t)=\sum_{j=0}^{h-1}(-1)^j\binom dj A_j(s). \tag{1}
\]
Indeed the unrestricted count after j specified coordinates violate the
upper bound is \(\binom{(h-j)t+d-h-\epsilon}{d}\). If the available
sum is negative, the binomial polynomial still gives zero at integral
t (top argument is nonnegative), and j>=h are impossible. Thus (1)
is exact, including at the endpoints. The strict tail represents
\(1-F_{d,d-h}\) by complementing all coordinates.

For \(0\le s\le1/2\), \(A_0>0\). Its logarithmic derivative
\[
 L=\frac{A_0'}{A_0}=\sum_c\frac{c}{h+cs}
\]
is at least \(d-5h\): there are at most h negative indices, each summand
at least -2, while at least \(d-3h\) positive indices satisfy \(c\ge2h\)
and contribute at least 1. Thus \(L\ge d/2>0\) under \(d\ge16h^2\).
Also \(\sum_c |c|/(h+cs)\le L+4h\le2L\).

For small integral \(2\le t<h\), the union bound gives
\[
 A_0(1/t)-dA_1(1/t)\le d!T(t)\le A_0(1/t).
\]
Here \(A_1\) has nonnegative factors for \(0\le s\le1/2\), as h>=2.
The factor ratios \( (h-1+cs)/(h+cs) \) are at most 1 for c<=0,
and at most \((2h-2+c)/(2h+c)\) for positive c. Their product telescopes:
\[
 \frac{A_1}{A_0}\le
 \frac{(2h-1)2h}{(m+2h-1)(m+2h)}
 \le \frac{4h^2}{d^2}.
\]
Therefore \(dA_1/A_0\le1/4\). On the other hand
\[
 \log \frac{A_0(1/t)}{A_0(1/(t+1))}
 \ge\frac{d}{2t(t+1)}\ge\frac{d}{2h^2}\ge8.
\]
In particular \(A_0(1/(t+1))<3A_0(1/t)/4\), using
\(e^8\ge9\). The union bound now proves strict decrease for these t.

For \(t\ge h\), use \(0\le s\le1/h\), on which every factor of
each \(A_j\) is nonnegative. Let \(a=(h-j)/h\) and define upper
bounds on the individual ratios by
\[
 R_c=\begin{cases}a,&c\le0,\\
 (h(h-j)+c)/(h^2+c),&c>0.\end{cases}
\]
They follow by monotonicity in s, and all \(R_c\ge a>0\).
Direct differentiation of the product (without division by \(A_j\))
gives
\[
 |A_j'|\le A_0(L+4h)\,a^{-1}\prod_c R_c .
\]
This holds at zero factors too. There are at least h nonpositive
indices, so \(a^{-1}\prod_c R_c\) is at most the positive-index product.
Writing \(q=h(h-j),p=h^2\) gives the exact telescoping identity
\[
 \prod_{c=1}^{m}\frac{q+c}{p+c}
 =\prod_{\ell=q+1}^p\frac{\ell}{m+\ell}
 \le(h^2/d)^{hj},
\]
because \(m+q+1\ge d\). It follows that
\[
 \frac{\sum_{j=1}^{h-1}\binom dj |A_j'|}{A_0'}
 \le 2\sum_{j=1}^{h-1} x^j,\quad
 x=d(h^2/d)^h\le h^2/16^{h-1}\le1/4.
\]
The last bound is equality at h=2 and propagates because
\((h+1)^2\le4h^2\). The geometric sum is at most 2/3.
Thus the derivative of (1) with respect to s is at least \(A_0'/3>0\)
on this whole interval. This proves strict decrease in t>=h,
and together with the small integer comparisons proves the theorem.
The comparison \(F(1)>F(2)\) for every nontrivial rank is immediate
from the all-ones vector at t=2. QED.

## 2. Corank two, every dimension, with real derivative control

For \(h=2,\epsilon=1\), the strict tail is
\[
 d!T=A-dB,\quad
 A=\prod_{c=-2}^{d-3}(2+cs),\quad B=\prod_{c=-2}^{d-3}(1+cs).
\]
For \(0<s<1/2\) both products are positive and
\(B'/B\le2A'/A\), termwise:
\(c/(1+cs)-2c/(2+cs)=-c^2s/((1+cs)(2+cs))\le0\).
Moreover
\[
 B/A\le \frac18\prod_{c=1}^{d-3}(c+2)/(c+4)
      =3/[2d(d+1)].
\]
Whenever \(A'>0\), this proves
\((A-dB)'\ge A'(1-3/(d+1))>0\).
The logarithmic derivative \(A'/A\) decreases with s. For d=7 at
s=1/2 it is \(9/35>0\), and adding more positive factors only
increases it. Thus d>=7 has strict tail decrease for every real t>=2.
For d=6 at s=1/3 it is \(11/140>0\), so real tail decrease holds
for t>=3. The first integer comparison is
\(T(2)=7/64>26/243=T(3)\) (cross-product difference 111).
For d=4,5 the derivative of \(A-dB\) is respectively
\(-4(3s^2+2)\) and \(-6s(8s^2+5)\), negative for s>0.
Dimension three is rank one. This proves the complete predicted
integer phase for corank two, including the boundary dimension five.
The real derivative condition cannot simply be strengthened to t>=2
for d=6: there \(d!T'(s)|_{s=1/2}=-27/2\).

## 3. Central-rank lines: a separate all-order real theorem

For all m>=1, let \(N_{2m}(t)\) be the number of central digit sums
\[
 \#\{(x_i)_{i=1}^{2m}\in\{0,\ldots,t-1\}^{2m}:
                  \sum_i x_i=m(t-1)\}.
\]
Set \(R_m(s)=t^{-(2m-1)}N_{2m}(t)\), \(s=1/t\). Inclusion-exclusion
and the symmetric factorization of the central binomial polynomial give
\[
 R_m(s)=\frac{1}{(2m-1)!}
  \sum_{j=0}^{m-1}(-1)^j\binom{2m}{j}
  (m-j)\prod_{k=1}^{m-1}((m-j)^2-k^2s^2).
 \tag{2}
\]
This is a polynomial in \(s^2\); **every one of its m coefficients is
strictly positive**.

To prove the sign, denote by \(f_{2m}(x)\) the density of the sum
of 2m independent uniforms on [-1/2,1/2]. The elementary
inclusion-exclusion formula for the density gives, for \(0\le i<m\),
\[
 f_{2m}^{(2i)}(0)=\frac{1}{(2m-1-2i)!}
 \sum_{j=0}^{m-1}(-1)^j\binom{2m}{j}(m-j)^{2m-1-2i}.
\]
The density formula follows by differentiating the clipped-simplex
volume; it is \(C^{2m-2}\) since each summand is a positive-part
power of degree \(2m-1\). Its characteristic function is
\(\phi(\xi)=(\sin(\xi/2)/(\xi/2))^{2m}\ge0\). For all i above,
\(\xi^{2i}\phi(\xi)\) is integrable (decay at infinity at least
\(|\xi|^{-2}\)); Fourier inversion and differentiation under the
integral give
\[
 (-1)^i f_{2m}^{(2i)}(0)
   =\frac{1}{2\pi}\int_{\mathbb R}\xi^{2i}\phi(\xi)d\xi>0.
\]
Strictness follows from positivity on an open interval. The
coefficient of \(s^{2i}\) in (2) is this alternating finite sum
times \((-1)^i e_i(1^2,\ldots,(m-1)^2)/(2m-1)!\).
Consequently it is positive.

For d=2m and r=m, symmetry of the sum implies
\(F_{2m,m}(t)=(1+sR_m(s))/2\). For d=2m-1 and r=m, complementing
coordinates shows
\[
 2F_{2m-1,m}(t)-1
 =\Pr((m-1)(t-1)\le\sum_{i=1}^{2m-1}x_i\le m(t-1))
 =R_m(s).
\]
The last identity adds one digit to make the central sum of 2m digits,
with a unique extra digit for each permitted vector. These formulas,
proved for integers, hold as polynomial continuations. All positive
nonconstant coefficients show strict decrease for all real t>=1 on
both central lines, except d=r=1 which is constant. This settles
the entire previously eventual-only odd-dimensional boundary
\(2r=d+1\), and also the even-dimensional central rank \(2r=d\).

## 4. Finite-rank theorem: rigorous reduction to finite dimensions

The outer-region proof also gives a small exact finite certificate
for any fixed h. Set M=h+1. For d>5h, \(A_0'/A_0\ge d-5h\).
For \(s\in[0,1/M]\) the differentiated-product bound from section 1
improves to
\[
 \frac{\sum_{j=1}^{h-1}\binom dj |A_j'|}{A_0'}
 \le\frac{d-h}{d-5h}
   \sum_{j=1}^{h-1}\binom dj
    \left(\frac{h-j}{h}\right)^{h+\epsilon-1}
    \prod_{\ell=M(h-j)+1}^{Mh}\frac{\ell}{m+\ell}. \tag{3}
\]
This is exact rational arithmetic; the h+epsilon nonpositive
indices contribute the indicated power after omitting one factor.
If the right side is below 1 at d=D, it stays below 1 for every
d>=D: the leading prefactor decreases, and on increasing d by
one each binomial-times-product summand is multiplied by
\[
 \frac{d+1}{d+1-j}\frac{M(h-j)+m+1}{Mh+m+1}\le1.
\]
The inequality is equivalent to
\(M(d+1)\ge Mh+m+1\), or
\((M-1)(d-h+1)+\epsilon\ge0\).
So (3) certifies real tail decrease for t>=M in all d>=D.

For each of the finitely many small integers \(2\le t<M\), check
at d=D the exact union-bound inequality
\[
 A_0(1/(t+1))/A_0(1/t) + d A_1(1/t)/A_0(1/t)<1. \tag{4}
\]
Each summand on the left decreases with d: the first gains one
positive-factor ratio less than 1; the second gains the factor
\((d+1)/d\,(t(h-1)+m+1)/(th+m+1)\le1\) by the same calculation
with M=t and j=1. Hence (4) proves strict decrease at all these
integer t for every d>=D. Existence of a finite D follows already
from section 1, or directly from the products in (3) and (4).

Only d<D remains. For rank \(r\le d/2\), take h=r and epsilon=0.
For \(r>d/2\), take h=d-r and epsilon=1. In the first branch
d>=2h and desired tail sign is decrease. In the second d>=2h+1;
desired tail sign is increase at d=2h+1, decrease at d>=2h+2.
Define sigma=−1 for the strict boundary d=2h+1, +1 otherwise.
If \(e_i\) is the elementary symmetric polynomial of the d integers
\(c=1-h-\epsilon,\ldots,m\), the coefficient of \(s^{i-1}\) in
the signed derivative of (1) is
\[
 p_{i-1}=\sigma i e_i \sum_{j=0}^{h-1}(-1)^j
                     \binom dj (h-j)^{d-i}.
\]
These integers are computed exactly, without interpolation.
Factor out the leading vanishing powers of s, trim trailing zeros,
and call the remaining polynomial p of degree K. The sign of
p on \(0<s\le1/M\) is certified by nonnegative coefficients of
\[
 M^K(1+z)^K p\left(\frac{z}{M(1+z)}\right),\quad z\ge0,
\]
with its constant coefficient positive. These are explicit integer
binomial sums; equivalently, a Bernstein basis sign certificate.
A cheaper sufficient test is that the constant term of
\(M^Kp(s/M)\) exceeds the sum of absolute values of its negative
nonconstant coefficients. Either proves strict sign on the interior;
a zero at the endpoint does not affect strict integer comparisons.
If needed, double M and verify further small integer steps exactly.
This is a complete finite algorithm: it covers every small dimension
and all real t>=M, plus every integer 2<=t<M. It is not a finite
sampling claim.

## 5. Formal verification

[UniformTail70.lean](../sims/UniformTail70.lean), Lean 4.36.0-rc2,
checks eleven named declarations: the exponential square bound,
dimension and small-tail-ratio estimates, homogeneous geometric error
bound, the telescoping rising-product identity at all lengths and
upper/lower product bounds, and the exact exceptional corank-two
endpoint signs. All pass kernel checking with only standard axioms
or none. The analytic derivative and Fourier inversion arguments are
proved above, not fully formalized in this standard-library file.

The [exact finite-rank certificate](../sims/uniform_tail70.py) implements
section 4. It uses arbitrary-precision integers and rational products,
not floats. Output and achieved range are recorded separately.
