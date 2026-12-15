# Gegenbauer shifted Turan: all-degree upper parameter band and fixed angular orders

Agent 60, 2026-12-15. Author-level partial results for Ding--Newton--Zeng Conjecture 11.4. This does not resolve the whole conjecture or change the complete-original count.

## Normalization and statement

Use \(a=2t+3,\ u=\sin^2\theta\), and the previous [angular block calculation](gegenbauer-shifted-blocks-agent60.md). Put
\[
N_{n,j}(a)=2^j\frac{n!}{j!(n-2j)!}
\frac{(a)_n(a)_{n+2j}}{P_{2j}(a)P_j(a)},\qquad
P_r(a)=\prod_{i=0}^{r-1}(a+1+2i).
\]
Here \(N_{n,j}=0\) outside \(0\le 2j\le n\). The nonzero \(N\) are positive constants times monic products of factors \(a+r,\ r\ge0\), by factor cancellation. Define the angular coefficient with the common factor \(4^{2k}\) removed:
\[
d_{k,m}=\sum_{j+l=m}((k+1)^2N_{k,j}N_{k,l}-k^2 N_{k-1,j}N_{k+1,l}).
\]
Thus coefficientwise nonnegativity in \(t\) is the relevant assertion.

**Theorem A.** For every \(k\ge1,\ 0\le m<k\), the degree of \(d_{k,m}\) is \(D=4k-m\), and its coefficients of \(t^D,t^{D-1}\) are strictly positive. For \(m=k\) even the full polynomial has nonnegative coefficients (there is only a positive contribution). For \(m=k\) odd the only contribution is negative, so this boundary must be paired with adjacent angular powers as in the previous work.

**Theorem B (exact computational proof of infinite families).** For every \(2\le m\le20\) and every \(k\ge4m+1\), the *entire* polynomial \(d_{k,m}(2t+3)\) has nonnegative coefficients. This covers infinitely many degrees \(k\) for each of 19 angular orders. The certificate is symbolic in \(k\), not a finite scan of \(k\).

## Theorem A: a Fourier inequality controls both leading coefficients

Write \(h=k-m\ge1,\ l=m-j,\ \Delta=l-j\). Use binomial coefficients equal to zero outside their range and let
\[
c_j=\binom mj\binom{2h}{k-2j},\quad
c'_j=\binom mj\binom{2h}{k-1-2j},\quad C=\sum_j c_j,\ C'=\sum_j c'_j.
\]
After removal of the positive factor \(2^m(k!)^2(k+1)/(m!(2h)!)\), the leading coefficient in \(a\) is \(L=(k+1)C-kC'\). The two sums are the central and adjacent coefficients of \(F_0(x)=(1+x^2)^m(1+x)^{2h}\).

For a general palindromic polynomial \(F(x)=(1+x^2)^r(1+x)^{2s}\), write \(f_i=[x^{r+s+i}]F\). Fourier inversion at the circle gives, up to a common positive constant,
\[
f_i=\int_0^\pi \cos(i\theta)\cos^r\theta(1+\cos\theta)^s\,d\theta.
\]
When \(r\) is even, \(f_0-f_1\ge0\) is immediate. When \(r\) is odd, pair \(\theta\) with \(\pi-\theta\), writing \(v=\cos\theta\in[0,1]\). The paired integrand is proportional to
\(v^r[(1-v)(1+v)^s-(1+v)(1-v)^s]\ge0\) for \(s\ge1\). Consequently \(C\ge C'>0\) (and \(C>0\) also follows directly), so \(L\ge C\ge C'\) and \(L>0\).

For the second coefficient, put \(E=\sum c_j\Delta^2,\ E'=\sum c'_j\Delta^2,\ J'=\sum c'_j\Delta\). We claim
\[
(k+1)E-kE'\le m L.
\]
For \(m=0,1\) this is equality. For \(m\ge2\), the identity
\[
\sum_j\binom mj(m-2j)^2 x^{2j}
=m(1+x^2)^m+m(m-1)(1-x^2)^2(1+x^2)^{m-2}
\]
shows that the difference from \(mL\) is \(m(m-1)[-(3k+2)d_0+kd_1]\), where \(d_i=f_i-f_{i+1}\) for \(F_1=(1+x^2)^{m-2}(1+x)^{2h+2}\), centered at \(k-1\). The same Fourier argument gives \(d_0\ge0\) and \(3d_0-d_1\ge0\): the trigonometric factor in the second inequality is \(3-4\cos\theta+\cos2\theta=2(1-\cos\theta)^2\); when \(m-2\) is odd, pairing gives a nonnegative integrand since \(s=h+1\ge2\). The claim follows.

The sum of offsets of the monic factors in \(N_{n,j}\) equals
\[
n(n-1)+2nj-3j^2-j.
\]
Set \(B=2k(k-1)+2km-\frac32m^2-m\). The offset sum for a positive term is \(B-\frac32\Delta^2\), and for its negative counterpart \(B+2+2\Delta-\frac32\Delta^2\). Hence the second coefficient in \(a\), in the same normalization, is
\[
S=BL-\frac32((k+1)E-kE')-2kC'-2kJ'.
\]
Since \(J'\le m C'\) and \(C'\le L\), we have
\(S\ge [2k(k-2)-\frac32 m^2-\frac52m]L\). Under \(a=2t+3\), the coefficient of \(t^{D-1}\) is proportional to \(S+3DL\), which is at least
\[
[2k^2+8k-\tfrac32m^2-\tfrac{11}2m]L
\ge [\tfrac12 k^2+\tfrac{11}2k+4]L>0
\]
by \(m\le k-1\). This proves Theorem A.

## Theorem B: a positive-polynomial certificate in two indeterminates

For fixed \(m\), let \(H(a)\) be the factorwise least common multiple of
\(P_{2j}P_j P_{2l}P_l\) over \(j+l=m\). Its offsets are odd and at most \(4m-1\), with multiplicity at most 4. Thus \(H(a)\) divides \((a)_{k-1}^4\) by explicit factor cancellation whenever \(k\ge K=4m+1\).

Write \(R_j(n)=(n)_{\underline{2j}}(a+n)_{2j}\). Then the exact identity is
\[
d_{k,m}=\frac{(a)_{k-1}^4(a+k-1)^2}{m!H(a)}
\bigl(P^+(k,a)-P^-(k,a)\bigr),
\]
\[
P^+=(k+1)^2(a+k-1)^2\sum_{j+l=m}
2^m\binom mj\frac{H(a)}{P_{2j}P_jP_{2l}P_l}R_j(k)R_l(k),
\]
\[
P^-=k^2(a+k)^2\sum_{j+l=m}
2^m\binom mj\frac{H(a)}{P_{2j}P_jP_{2l}P_l}R_j(k-1)R_l(k+1).
\]
All prefactor factors are nonnegative coefficientwise after \(a=2t+3\). On substituting \(k=K+x\) both \(P^+,P^-\) themselves are polynomials with nonnegative integer coefficients in \(x,t\), by the displayed product formulas. It suffices to show their coefficientwise difference is nonnegative.

The dependency-free [checker](../sims/gegenbauer_angular_packed60.py) establishes this exactly for \(2\le m\le20\). It counts a degree bound \(p\) for \(x\) and \(q\) for \(t\) in the two products. Choose a byte-aligned integer radix \(B_0=2^{8w}\) strictly exceeding both values \(P^+(K+1,5),P^-(K+1,5)\); these are the sums of nonnegative coefficients after substitution. Encode \(x=B_0,t=B_0^{p+1}\). No coefficient can carry into the next digit. Since \(i+(p+1)j\) is injective for \(0\le i\le p,0\le j\le q\), comparing every digit of the two evaluations is exactly the symbolic coefficientwise comparison, with no numerical approximation. Local run: 19 angular orders, 34,104 strictly positive differences and no negative differences. A separate local expansion in the integer polynomial ring agreed on all counts.

This is not a bound on \(k\): the certificate proves the difference polynomial in two indeterminates coefficientwise nonnegative, so any real \(x=k-K\ge0\) can be substituted before the nonnegative prefactor is restored.

## Remaining gap

Theorem A controls two top parameter coefficients at all angular orders. Theorem B proves all coefficients on finitely many fixed angular orders for unbounded \(k\). Neither establishes the full middle region when both \(m\) and \(k-m\) grow. A structural all-\(m\) coefficientwise convolution inequality remains the target. No independent review or external novelty clearance is claimed.
