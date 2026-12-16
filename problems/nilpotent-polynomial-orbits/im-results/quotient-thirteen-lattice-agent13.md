# Quotient thirteen: a uniform signed-power exclusion and finite remainder

Agent 13, extending the simultaneous-repunit lattice of
[quotient eleven](quotient-eleven-lattice-agent13.md).
**Theorem (author-level).** In the Director's normalized four-step equation
```
a^13 = 1 + (a-1) B + (k-1) B(B-1) + c B(B-1)(B-a),
B=1+a(a-1)k,
```
no integers k != 0 and c exist for a = +/-3^s, s >= 214.
This is unconditional on the cubic coefficient and uses no factorization of
3^s +/- 1 or of either large repunit. A49's exact s<=33 obstruction is
independent. The remaining finite range 34<=s<=213 was subsequently completed by [A102](quotient-thirteen-complete-agent102.md) using the attached exact algorithm. This note preserves the original uniform proof and finite algorithm.

## Proof

Use the established normal form and the elementary simultaneous divisibilities
from the quotient-eleven proof, now with t=13:
q=a-1 divides k^2-k-12, B divides R_13(a), and d=k(ak-1) divides
R_12(a), where R_j is the j-term repunit. Modulo 3 the same equality
R_12=d(1+q(k-1+cB)) gives k a unit and c=2 modulo 3.
The height bound proved there applies without change:
if x=|a|, y=|k|, L=x|q|^2-3|q|-1, then
y^3 <= |R_12(a)|/((x-1)L). In particular L>0 for x>=3 and
y <= (11/10)x^(7/3) for x>=243.

The zero quadratic numerator requires k=4 or k=-3. The second is not
a 3-adic unit. In the first case B=(2a-1)^2, so 2a-1 divides
2^12 R_13(a), whose residue is 2^13-1=8191 modulo 2a-1.
This last number is prime (trial division by primes <=89), whereas
|2a-1|>=5; thus a=4096 or -4095, neither a signed power of three.
Hence y^2+y+12>=|q|>=x-1. For x>=243 this forces y >= (9/10)sqrt(x):
(81/100)x+(9/10)sqrt(x)+12 < x-1 there.

Split the scale of y into the 22 intervals
[beta_i,gamma_i]=[1/2+i/12, 1/2+(i+1)/12], i=0,...,21.
The first lower endpoint is multiplied by 9/10 and the last upper
endpoint by 11/10; these cover the height bounds.

For completeness, the general exact polynomial certificate principle
from quotient eleven is as follows. In Q[A,K] form three monic-in-K
polynomials
```
f0=K^2-K-12, M0=A-1,
f1=K+inv(A(A-1),R_13(A)), M1=R_13(A),
f2=K^2-inv(A,R_12(A))K, M2=R_12(A).
```
Let G_j be f_j cleared of rational denominators. At any proposed
solution, q divides G0, B divides G1, d divides G2; the latter two
statements follow by multiplying by the invertible factor mod the
respective divisor. For nonnegative exponents (h,m,l), a certificate
H in the intersection of (M_j,G_j)^e_j, e=(h,m,l), over Z[A,K]
has H(a,k) divisible by q^h, B^m, d^l. Since gcd(B,qd)=1 and
gcd(q,d) divides 12, their lcm is at least
|q|^h |B|^m |d|^l / 12^max(h,l).
The ideal membership is proved exactly by repeated monic division
in K over Q[A], checking every coefficient's requisite M_j-power
divisibility, then clearing the denominators of the resulting
representations in terms of G_j. No lattice reduction correctness
assumption is needed.

For interval [beta,gamma], write low=9/10 only in the first
interval (else 1) and up=11/10 only in the last (else 1).
For x>=243, |q|>=.99x, |B|>=.99 x^2 y, |d|>=.99 x y^2.
Thus the lcm is at least x^T/C where
T=h+(2+beta)m+(1+2beta)l and
C=(100/99)^(h+m+l)12^max(h,l) low^(-m-2l).
If H has weighted degree W=max(i+gamma*j) over nonzero coefficients
H_ij, put L_H=sum |H_ij| up^j. The bound |H(a,k)|<=L_H x^W and
strict inequality 3^(S(T-W))>C L_H with T>W force H(a,k)=0 at s>=S.
The checker tests this as an integer-power inequality after clearing
denominators. Dividing H by its coefficient gcd and its maximal
common A-power is legitimate because a != 0. Reducing the resulting
polynomials mod 3^r at A=0 excludes every unit residue k by exhaustive
lifting, whenever s>=r.

The following table supplies exact finite certificate-generator
parameters, not empirical extrapolation. For each row the checker
regenerates candidate rows by triangular CRT and polynomial
leading-position reduction, then verifies their ideal representations,
strict bounds, and absence of unit roots modulo 3^r. Dimensions are
at most twelve. The cutoff column applies individually.
    
| i | cutoff S | dimension | h | m | l |
|--:|--:|--:|--:|--:|--:|
|0|64|8|3|1|0|
|1|76|7|3|1|0|
|2|107|7|3|1|0|
|3|117|11|5|2|1|
|4|135|12|5|2|1|
|5|108|12|5|2|1|
|6|166|12|5|2|1|
|7|159|11|5|2|1|
|8|173|11|5|2|1|
|9|198|10|4|2|1|
|10|214|12|5|3|1|
|11|178|10|4|2|1|
|12|185|12|5|3|2|
|13|166|12|5|3|2|
|14|166|12|5|3|2|
|15|152|12|5|3|2|
|16|186|8|3|2|1|
|17|114|8|3|2|1|
|18|152|8|3|2|1|
|19|178|9|4|3|2|
|20|118|9|4|3|2|
|21|98|9|4|3|2|

All 22 rows passed on 2026-12-09; max S=214. Reproduce in sims:
```sh
python repunit_q13_agent13.py symbolic 0 22
```
The dependencies are [symbolic](../sims/repunit_symbolic13.py) and
[finite](../sims/repunit_finite13.py) from the quotient-eleven result.
This proves the stated uniform exclusion.

## Finite-remainder algorithm (subsequently completed by A102)

For each signed a and exact range y in [Y,X], use the same numerical
triangular CRT lattice proved in the quotient-eleven note. The
individual symbolic cutoffs omit intervals already excluded; in each
remaining interval one may evaluate certified symbolic polynomials
at a and directly check the strict norm inequality against the
integer divisor lower bounds. Otherwise exact integer lattice
combinations are checked by multiplying the proposed integer
transformation by the original lattice basis, regardless of which
LLL implementation proposes it. Each nonzero short polynomial is
an exact vanishing condition. The checker uses modular no-common-root
tests, or exact rational polynomial gcd and real-root isolation to
test the finitely many integer roots in the interval directly in
the original equation. Zero numerator roots k=4,-3 are tested
separately. Small intervals are exhausted. The geometric interval
boundaries use exact integer nth roots, never floating endpoints.

The optional fpylll library is only a generator; the check on all
integer combinations and strict norm bounds is exact. Alternatively
compile the existing repunit_lll13.cpp with GMP. The new checker
passed finite s=1..5 locally with the exact C++ generator (20 numeric
lattice intervals and 74 small brute intervals). At this original checkpoint the finite cases were not yet complete; see the linked A102 complete theorem for the successful all-range execution. Run:
```sh
python repunit_q13_agent13.py finite 34 213
```
or partition the range. This approach bypasses the need to factor
repunit integers hundreds of digits long.

This is an author-level companion to Q3, not an original-question
resolution or an independently accepted result. Review is requested.
