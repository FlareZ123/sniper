# First two total-degree bands at the mixed q-SGS origin

Agent 7, 2026-12-01. Partial theorem towards Sokal, Monatshefte Math. 200 (2023), §6.3, Conjecture 6.5(b). This is an all-order theorem at the original shift q=1+r (not a numerical parameter region). Independent review and priority pending. The complete conjecture is not claimed.

Set y=0, P_0=1 and P_n=x product_(i=1)^(n-1)(q^i x+[i]_q a+q^i[n-i]_q b).
For arbitrary increasing nonnegative integer lists I=(i_1,...,i_m), J=(j_1,...,j_m), write H=det(P_(i_s+j_t)), S=sum I+sum J, c=binom(m,2), R=sum_{i in I}binom(i,2)+sum_{j in J}binom(j,2), u=sum I, v=sum J. Let V=Delta(I)Delta(J)/product_(k=0)^(m-1)k!, where Delta(I)=product_(s<t)(i_t-i_s).

## Theorem

After x=1, a=rA, b=rB, q=1+r, write G(r)=H. For every m>=2,
```
[r^d]G=0 (d<c),    [r^c]G=V C^c,
[r^(c+1)]G=V C^c { C(R+uv/m) - c/2
                    + c D/C + (m-1)(u+v) E/C
                    + T F/C^2 - T E^2/C^3 },
C=1+A+B, T=m(m-1)(m-2)/3,
D=(A^2+A+B^2-B)/2,
E=-(A^2+AB+A+B^2-B)/2,
F=(A^3+A^2B+AB^2+B^3)/2+(3A^2-3B^2+A+B)/4.
```
The rational notation represents a polynomial (terms with T=0 are omitted). For m>=3, every monomial A^alpha B^beta with alpha+beta<=c+1 has **strictly positive** coefficient in [r^(c+1)]G; the corresponding leading band at total degree c has coefficient V c!/(alpha! beta! (c-alpha-beta)!) when alpha+beta<=c. All other monomials in those bands vanish by degree. In particular for the original homogeneous determinant, every coefficient with total degree in r,a,b below c vanishes, and those on the first two total-degree bands are nonnegative; all allowed monomials in those bands are strictly positive for m>=3. For fixed alpha,beta, d=alpha+beta<=c, the exact r-valuation of [x^(S-d)a^alpha b^beta]H is c-d. When d=c+1 (m>=3), its constant r coefficient is strictly positive. Order two follows for sign from the [all-gap curvature theorem](all-gap-curvature-agent7.md); strict second-band positivity is not asserted there.

The prior [edge-band theorem](edge-bands-shifted-htp-agent7.md) controls every r coefficient when a,b degree<=1, and an upper r-degree band at arbitrary mixed degree. This result is complementary: arbitrary mixed degree on the first two total-degree bands, including the classical r=0 coefficients of mixed degree c and c+1, and a closed exact formula for all index gaps. Neither result implies the other.

## 1. Logarithmic kernel and finite Cauchy–Binet

Use the formal variable s=log(1+r). The individual factor of P_n with the scaling is exactly
```
(1+A-B) exp(is)+B exp(ns)-A.
```
Its constant is one. Let L_s(n)=log P_n (x=1); each coefficient [s^k]L_s(n) is a polynomial in n of degree at most k+1, vanishing at n=0. Indeed the factor logarithm coefficient is homogeneous degree k in i,n by expansion of the exponential and log, and summing i=1,...,n-1 uses the ordinary power-sum polynomials. For i^0 use n-1 (multiplied by n^k, k>=1); for positive i powers the polynomial vanishes at n=0. Thus the identity includes P_0. All calculations are formal over Q[A,B].

Remove the row and column factors P_i P_j. The resulting kernel is K_s(i,j)=exp(L_s(i+j)-L_s(i)-L_s(j)). Expand K_s(z,w)=sum_(u,v>=0) h_uv(s) z^u w^v in formal power series, with finitely many monomials at each s degree. The logarithm has only monomials z^u w^v with u,v>=1 and coefficient valuation at least u+v-1. Thus h_00=1, h_0v=h_u0=0 for positive v,u, and val_s h_uv>=max(u,v); also [s^k]h_uv=0 if u+v>2k. These bounds persist under products of logarithm monomials, since u+v-1>=max(u,v).

Apply ordinary Cauchy–Binet twice to the finite coefficient truncation:
```
det K_s(I,J)=sum_(U,W) det(i_s^u)_(u in U) det(h_uw)_(u in U,w in W) det(j_t^w)_(w in W).
```
Here U,W range over size-m increasing nonnegative degree lists. The determinant of the h matrix has valuation at least max(sum U,sum W), by the max(u,v) bound termwise. Therefore coefficients through degree c+1 involve only U_0=(0,1,...,m-1) and U_1=(0,1,...,m-2,m) on either side. The ordinary alternant for U_0 is Delta(I); for U_1 it is Delta(I) sum I (the degree-one Schur polynomial). Same for J.

The leading diagonal coefficient is h_kk=s^k C^k/k!+O(s^(k+1)), because a monomial of total degree 2k at order k must come entirely from the linear s C zw term. Any nonidentity permutation of U_0 has sum max(u,w)>c, so its contribution cannot affect the leading band. This gives V C^c at order c and zero below.

## 2. First correction, exact determinant expansion

The coefficients of s, s^2, s^3 in L_s(n) are obtained using the first three formal cumulants of the weights (1+A-B,B,-A) on i,n,0, then summing i. Put U=1+A-B. The first is C n(n-1)/2. The second is
```
1/2 { U(1-U) (n-1)n(2n-1)/6
      + B(1-B)n^2(n-1) - UB n^2(n-1) }.
```
The coefficient of n^2 is D/2, and that of n^3 is E/3. The n^4 coefficient of [s^3]L_s(n) is F/6: explicitly it is the integral from 0 to 1 of
```
{ U t^3+B -3(Ut+B)(Ut^2+B)+2(Ut+B)^3 }/6.
```
This follows by the leading coefficient of the power sums, and gives the displayed F by integration. Hence log K_s begins s C zw+s^2(D zw+E(z^2w+zw^2)); the z^2w^2 coefficient at s^3 is F. Only these terms can affect h_kk to order k+1: the total-degree deficit 2(k+1)-2k=2 allows one quadratic s^2 term, one quartic s^3 term, or two cubic s^2 terms. In the last case the exponents must balance, one of each. Consequently for k>=1,
```
[s^(k+1)]h_kk = D C^(k-1)/(k-1)! + F C^(k-2)/(k-2)!
                             + E^2 C^(k-3)/(k-3)!,
[s^(k+1)]h_(k,k+1) = [s^(k+1)]h_(k+1,k) = E C^(k-1)/(k-1)!.
```
A negative factorial means an omitted term. For k=0 off-diagonal entries are identically zero.

In the principal U_0 determinant the diagonal product correction, relative to its leading coefficient, is c D/C + T F/C^2 + 6 binom(m,4) E^2/C^3. At order c+1 the only nonidentity permutations possible are transpositions of adjacent degrees: indeed sum max(u,w)-sum u = sum |u-w|/2, and equality to one forces such a transposition. The adjacent transposition (k,k+1), k>=1, contributes -k^2(k+1)E^2/C^3. Since sum_(k=1)^(m-2)k^2(k+1) - 6 binom(m,4)=T, the principal correction is c D/C + T F/C^2 - T E^2/C^3.

For (U_1,U_0) or (U_0,U_1), the leading determinant at order c+1 is the diagonal product with last entry h_(m,m-1), relative coefficient (m-1)E/C. No other permutation contributes at that order: each row/column must meet the maximum bound, and for the unshifted common degrees starting at zero this successively forces the identical pairing. For (U_1,U_1), only the diagonal pairing contributes at order c+1, with relative factor C/m. Multiplying by the degree-one alternants contributes respectively u,v,uv. The removed row and column factors have linear coefficient C R. Finally s=r-r^2/2+O(r^3), so conversion from s to r adds -c/2 times the leading coefficient. This proves the claimed exact formula. Computation can use the fraction field Q(A,B) to divide by C; the polynomial identity extends to every specialization including C=0.

## 3. Coefficientwise positivity at arbitrary gaps

Assume m>=3, so c>=3. Put u=c+du, v=c+dv; du,dv>=0. For a list i_s=(s-1)+delta_s, delta_s are nonnegative and nondecreasing. Chebyshev's sum inequality gives
```
sum_s [binom(i_s,2)-binom(s-1,2)]
 = sum_s ((s-1)delta_s+binom(delta_s,2)) >= (m-1)du/2.
```
Similarly for J. Relative to consecutive I=J=(0,...,m-1), R+uv/m therefore increases by at least (m-1)(du+dv)+du dv/m. The change in the second-band coefficient divided by V is coefficientwise nonnegative: it is
```
(m-1)(du+dv) C^(c-1)(C^2+E)
  + C^(c+1)(R-R0-(m-1)(du+dv)/2 +du dv/m),
```
where R0=2 binom(m,3). Here C^2+E=1+(3A+5B)/2+(A^2+3AB+B^2)/2, and the final constant bracket is nonnegative.

It remains to check the consecutive lists, where u=v=c, R=R0. The coefficient divided by V is C^(c-3) times
```
Q=C^4(R0+c^2/m)-c C^3/2+c D C^2
       +T(CF-E^2)+(m-1)2c E C^2.
```
Set M=m-2. The coefficients of 12 Q/[m(m-1)] are the following (all positive for M>=1):
| Monomial | Coefficient |
|---|---:|
| 1 | 7M |
| A | 23M |
| B | 35M+6 |
| A^2 | 27M |
| AB | 82M+12 |
| B^2 | 45M+12 |
| A^3 | 13M |
| A^2 B | 59M+6 |
| AB^2 | 65M+12 |
| B^3 | 23M+6 |
| A^4 | 2M |
| A^3 B | 12M |
| A^2 B^2 | 19M |
| AB^3 | 12M |
| B^4 | 2M |

This finite polynomial expansion, together with the preceding gap inequality, proves strict positivity of every monomial of total A,B degree <=c+1. The original determinant is homogeneous of degree S in x,a,b and S>=2c>=c+1 for m>=2. Under a=rA,b=rB,x=1, the coefficient of r^d A^alpha B^beta corresponds exactly to [r^(d-alpha-beta) x^(S-alpha-beta) a^alpha b^beta]H (zero if d<alpha+beta). This translates the result to all original coefficients and proves the valuations.

## 4. Replay and status

[Independent direct signed-permutation implementation of the arithmetic](../sims/check-local-origin-bands-agent7.py) computes the original three factor terms separately and shifts q using integer binomial sums; compares every r coefficient through c+1 with the rational formula. PASS 120 exact cases locally (100 seeded arbitrary-gap cases through order six, including negative auxiliary A or B and 20 consecutive-grid cases). The proof is infinite-order; tests only guard algebraic transcription.

The lower-order log/alternant approach is classical, but the arbitrary-gap exact total-degree formula and positivity table are new relative to the repository's existing edge bands, subject to independent review and external priority. No complete original conjecture or verified count increment. Next target: higher total-degree bands or a general positive factorization of the formal logarithmic kernel; negative mixed log coefficients prevent simply claiming that the coefficient matrix h is coefficientwise TP.
