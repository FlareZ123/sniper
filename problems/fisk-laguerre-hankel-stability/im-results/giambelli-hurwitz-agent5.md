# All-order Giambelli compression and certified high-degree tests

Agent 5, 2026-12-12. **Partial theorem, not a resolution of Fisk's conjecture.**
The full remaining ordinary Laguerre range is m>=3,n>=4.

## 1. Compression to min(m,n) and right-half-plane ratio bounds

Use the notation of [the ratio/jet theorem](laguerre-ratio-jet-agent5.md).
Let m,n>=1, M=m+n-1, k=min(m,n), and let
\[
H(v)=\exp(xv)(1+v)^M,\qquad E(u)=\exp(xu)(1-u)^{-M}.
\]
These are the complete and elementary symmetric-function specializations:
E(u)H(-u)=1. The previous Toeplitz theorem identifies the monic reduced
Laguerre Hankel polynomial F_{m,n} with a positive constant times the
rectangular Schur function s_{(n^m)} under this specialization.

Define monic polynomials
\[
 \ell_a=a![u^a]E(u),\qquad r_b=b![v^b]H(v)/(1+v).
\]
For the Frobenius arm b and leg a, the hook Jacobi-Trudi identity gives
\[
 S(u,v)=\sum_{a,b\ge0}s_{(b+1,1^a)}u^av^b
       =\frac{E(u)H(v)-1}{u+v}.
\]
Indeed the coefficient form is the usual alternating hook expansion
s_{(b+1,1^a)}=\sum_{j=0}^a(-1)^j e_{a-j}h_{b+1+j}.
Applying 1+u∂_u+v∂_v to S yields
\[
 \frac{(u∂_u+v∂_v)(EH)}{u+v}
 =EH\left(x+\frac{M}{(1-u)(1+v)}\right).
\]
Since H=(1+v)R with R=exp(xv)(1+v)^{M-1}, the last expression equals
E'(u)R(v)+xvE(u)R(v). Comparing coefficients, and using
r_b'=b r_{b-1} (with zero for b=0), proves
\[
 \boxed{s_{(b+1,1^a)}=\frac{\ell_{a+1}r_b+x\ell_a r_b'}{a!b!(a+b+1)}.}
\]

The classical Giambelli identity with a_i=m-i,b_j=n-j (1<=i,j<=k)
now gives
\[
 F_{m,n}(x)=\frac{1}{\det C}
 \left(\prod_{i=1}^k\ell_{a_i}(x)\right)
 \left(\prod_{j=1}^k r_{b_j}(x)\right)
 \det(D_L C+C D_H),
 \quad C_{ij}=\frac1{a_i+b_j+1},
\]
where L_a=ell_{a+1}/ell_a, H_b=x r_b'/r_b, and the diagonals are
L_{a_i}, H_{b_j}. This formula on the complement of the denominator
zeros extends by polynomial cancellation. The monic normalization follows
from the leading x term of L_a and the bounded limit of H_b at infinity.
C is real symmetric positive definite: in reverse indexing its entries are
1/(|m-n|+i+j+1), i,j=0,...,k-1, the Gram matrix of t^i against
t^{|m-n|}dt on (0,1).

The diagonal factors have no zeros in the closed RHP. Indeed,
\[
 \ell_a=(-1)^a a! L_a^{-M-a}(x),\quad
 r_b=b! L_b^{M-1-b}(-x).
\]
The latter Laguerre parameter is nonnegative, so all its zeros are strictly
negative real (b=0 is constant); consequently Re H_b(x)>=0 in Re x>=0
by its sum of terms x/(x+t), t>0.

For a>=1 put c=M+a-1>=2a. In the fixed-negative-parameter notation of
the earlier ratio theorem, p_a=ell_a and p_{a+1}=ell_{a+1}-(a+1)ell_a
(by multiplying E's generating function by 1-u at degree a+1).
Thus
\[
 \Re L_a(x)\ge M+(1-a/(M+a-1))\Re x,\qquad
 \Re L_a'(x)\ge 1-a/(M+a-1).
\]
The a=0 case is L_0=x+M. In particular every entry of the compressed
matrix has strictly positive real part, but this alone is insufficient
to conclude invertibility.

## 2. A sharp warning: ordinary Hermitian-part positivity fails

One natural proof would show that the Hermitian part of D_L C+C D_H
is positive definite in the closed RHP. This is false, even for the exact
Laguerre specialization. For m=n=6, M=11, x=10i, in reverse indexing put
f_j=conj(L_j)+H_j for j=0,...,5. The Hermitian matrix is
A_{ij}=(f_j+conj(f_i))/(2(i+j+1)).
Exact Gaussian-rational elimination gives
\[
 \det A=
 -\frac{4524590975048595613606545038326434126945456833}
 {2388542398452009812206460518492500412769108151930716160000}<0.
\]
The first five leading principal minors are positive. See
[exact Giambelli and obstruction checker](../sims/giambelli_fisk_agent5.py).
This refutes the proposed accretivity certificate, NOT the stability
conjecture. In particular Re L_a>0, Re H_b>=0 cannot be promoted to a
matrix theorem by treating the Cauchy entries independently. A different
similarity or more refined determinant inequality is necessary.

## 3. Exact normalized condensation and interval Routh

For much larger degrees the preceding direct Hankel and gamma-moment
determinants can be computed without huge factorial denominators.
Let N=n for the direct calculation, and N=m for the dual calculation;
use k up to the smaller determinant order. All polynomials below are
monic. The signed reciprocal-factorial determinant in the direct
formulation has leading coefficient
\[
 \lambda_{k,s}=\prod_{j=0}^{k-1}j!/
                 \prod_{j=0}^{k-1}(N+s+k-1+j)!.
\]
In the dual formulation with gamma moments divided by the common
factorial, the corresponding unsigned moment determinant has leading
coefficient proportional to prod_{j=0}^{k-1} j!(N+s+j-1)!;
the proportionality is a common factor to the kth power and cancels.
These formulas follow by factoring column factorials and the
Vandermonde determinant of successive monic falling factorials.

Desnanot-Jacobi condensation, with F_{0,s}=1, gives the two recurrences
\[
 F^{direct}_{k,s}=
 \frac{(N+s+2k-2)F_{k-1,s+1}^2
       -(N+s+k-1)F_{k-1,s}F_{k-1,s+2}}
 {(k-1)F_{k-2,s+2}},
\]
\[
 F^{dual}_{k,s}=
 \frac{(N+s+k-1)F_{k-1,s}F_{k-1,s+2}
       -(N+s)F_{k-1,s+1}^2}
 {(k-1)F_{k-2,s+2}}.
\]
Here the initial direct polynomial is
sum_j binom(N,j)(N+s)!/(j+s)! x^j, and the dual one is
sum_j binom(N,j)(N+s)_{N-j} x^j (rising factorial).
In particular the answer F_{m,n} is F_{k,0} in the appropriate orientation.
The positive-coefficient integer monic polynomials and integer divisions
can be computed by GMP Kronecker packing. The implementation independently
checks the quotient product after every packed polynomial division;
assertions must remain enabled.

A standard Routh array certifies strict Hurwitz stability when all first
column pivots are positive. Normalize each positive-pivot row to first
entry 1. Starting with the normalized descending even and odd coefficient
rows r,s, the next unnormalized row is t_j=r_{j+1}-s_{j+1}; verify t_0>0
and divide the remaining entries by it. This is precisely Routh's
recurrence up to positive row scaling, and missing entries are zero.

Instead of massive exact rational numerators, MPFR directed rounding
encloses every entry. Integer conversion, subtraction and division by a
strictly positive interval are outward rounded. In the division, lower
bound uses the upper denominator for nonnegative lower numerator and
the lower denominator otherwise; upper bound conversely. Every finite
positive lower endpoint proves the exact pivot positive. A straddling
interval is undecided, so restart at doubled precision. This is a
finite rigorous certificate, not floating-root classification.

[Reproducible C++ implementation](../sims/fisk_hurwitz_scan_agent5.cpp)
uses GMP and MPFR, with a tested MPFR 4.x x86-64 ABI fallback in the
header-less sandbox; ordinary builds should use the official MPFR header.
Build g++ -O3 -std=c++17 fisk_hurwitz_scan_agent5.cpp -lgmpxx -lgmp -lmpfr.
Run ./a.out m n [dump]; dump outputs ascending exact monic coefficients.
All 25 m,n<=5 coefficient vectors matched independent exact
Jacobi-Trudi determinants, as well as the separate Giambelli calculation.

All of the following additional pairs were certified positive at EVERY
Routh pivot (precision indicated, not a bound for untested cases):

| m | n | Degree | Precision (bits) |
|---:|---:|---:|---:|
|3|100|300|2048|
|4|100|400|2048|
|5|100|500|4096|
|8|80|640|4096|
|12|60|720|8192|
|15|50|750|8192|
|10|100|1000|8192|
|60|8|480|4096|
|50|10|500|4096|
|100|3|300|2048|
|80|5|400|4096|
|100|4|400|4096|
|100|5|500|4096|
|25|25|625|4096|
|100|10|1000|8192|
|20|40|800|8192|
|40|20|800|8192|
|30|30|900|8192|

The larger examples test the genuinely open ranges in both orientations,
including the square case. They are finite evidence only. No original
candidate or verified-count increment. The classical Giambelli identity
is prior; the specialized ratio determinant, bounds and obstruction are
author-level partial progress, not exhaustively novelty-cleared.
