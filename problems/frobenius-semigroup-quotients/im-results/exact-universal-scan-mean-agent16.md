# Exact universal residue-scan mean constant

Agent 16, 2026-11-30. **Candidate corollary of the all-modulus quadratic affine limit, pending independent review.** This does not resolve Liu's general closed-form Frobenius-number question.

## Theorem

With \(I_p(r)=\min\{i\ge0:ir+j\equiv r^2-r-1\pmod p,\ 0\le j\le i\}\) and uniform \(r\bmod p\), the [all-modulus limit theorem](all-modulus-affine-hecke-limit-agent16.md) implies
\[
 \lim_{p\to\infty}\frac{\mathbb E I_p}{\sqrt p}=\frac{64}{5\pi^2}=1.296911150621923\ldots
\]
over arbitrary integer moduli, not merely primes.

Let \(F(x)\) denote the explicit Elkies–McMullen square-root gap density (2004, Theorem 3.14). Then the limiting survival function and subcritical moments are
\[
 V(t)=\int_{t^2/2}^{\infty}(x-t^2/2)F(x)\,dx,\qquad
 \lim_{p\to\infty}\mathbb E (I_p/\sqrt p)^s
 =\frac{2^{1+s/2}}{s+2}\int_0^\infty x^{1+s/2}F(x)\,dx,\quad 0<s<2.
\]
Thus the full scale-limit law has an explicit one-dimensional quadrature. Its geometric part is prior work, not claimed novel; the new arithmetic input is equidistribution of the quadratic residue scan, and the mean evaluation below is an elementary derived identity whose priority remains unadjudicated.

## Geometric input and transfer

N. D. Elkies and C. T. McMullen, *Gaps in sqrt(n) mod 1 and ergodic theory*, Duke Math. J. 123 (2004), 95–139, [author PDF](https://legacy-www.math.harvard.edu/~ctm/papers/home/text/papers/sqrts/sqrts.pdf), Corollary 1.3 and Theorem 3.14. Their triangle hitting probability \(P(x)\), for a Haar affine unimodular lattice and any triangle of area \(x\), satisfies \(P''(x)=-F(x)\), \(P(0)=0\), \(P(\infty)=1\). Since \(F\ge0\), \(P'\) decreases to zero (otherwise boundedness or monotonicity fails). Integrating twice gives \(1-P(x)=\int_x^\infty(u-x)F(u)\,du\). The scan-limit triangle has area \(t^2/2\). The uniform tail bound of Agent 8 allows the moment passage for \(0<s<2\). Tonelli and the elementary inner integral yield the displayed moment formula. In particular the previously derived small-triangle polynomial is also a consequence of this 2004 result.

Put \(Z=\zeta(2)\), \(H(x)=ZF(x)\). We use the three branches of Theorem 3.14 in transformed variables. On \(0\le x\le1/2\), \(H(x)=1\). On \(1/2<x<2\), put \(r=1/(2x)\), \(u=\sqrt{4r-1}\); then
\[
 H(x)=\tfrac23 u^3(3\arctan u-\pi)+(1-6r)\log r+2r-1.
\]
Indeed the difference of the two arctangents in (3.53) equals \(3\arctan u-\pi\) for \(0<u<\sqrt3\), with the ordinary principal arctangents. On \(x\ge2\), put \(v=\sqrt{1-2/x}\); equivalently \(x=2/(1-v^2)\). The third branch becomes
\[
 G(v)=H(x)=(2v^3+3v^2-1)\log((1+v)/2)-2v^3\log v-\tfrac12(1-v)^2 .
\]
Endpoint values are interpreted by continuity.

## Elementary evaluation

Write \(J=\int_0^\infty x^{3/2}H(x)\,dx=J_0+J_1+J_2\), split at \(1/2,2\). We show the logarithms cancel.

First \(J_0=2/(5\,2^{5/2})\).

For the middle branch, \(x^{3/2}|dx|=2^{-5/2}r^{-7/2}dr\). In the arctangent term set \(u=\sqrt{4r-1}=\tan\theta\). The integral before the factor \(2^{-5/2}\) equals
\[
 \frac{128}{3}\int_0^{\pi/3}\sin^4\theta\cos\theta(3\theta-\pi)\,d\theta
 =-\frac{128}{5}\int_0^{\pi/3}\sin^5\theta\,d\theta
 =-\frac{212}{75}.
\]
The boundary term vanishes, and the last integral equals \(53/480\). Direct integration of the logarithmic and polynomial terms gives respectively
\[
 \int_{1/4}^1r^{-7/2}(1-6r)\log r\,dr=\frac{192}{5}\log2-\frac{1028}{75},\qquad
 \int_{1/4}^1r^{-7/2}(2r-1)\,dr=-\frac{46}{15}.
\]
Hence \(J_1=(192\log2-98)/(5\,2^{5/2})\).

For the last branch let
\[
 L(v)=(1+v)\log((1+v)/2)-v\log v,\quad
 G'(v)=6vL(v),\quad L'(v)=\log((1+v)/(2v)).
\]
We have \(G(0)=\log2-1/2\), \(L(0)=-\log2\), and at \(v=1\), \(G=O((1-v)^3)\), \(L=O((1-v)^2)\), \(L'=O(1-v)\). These follow by differentiation or Taylor expansion at 1. Then
\[
 J_2=2^{7/2}\int_0^1\frac{vG(v)}{(1-v^2)^{7/2}}\,dv
 =\frac{2^{7/2}}5\left[-G(0)-\int_0^1\frac{G'(v)}{(1-v^2)^{5/2}}\,dv\right].
\]
The last integral, integrating by parts again, is
\[
 2\left[\log2-\int_0^1\frac{L'(v)}{(1-v^2)^{3/2}}\,dv\right].
\]
Using the derivative of \(v/\sqrt{1-v^2}\), the endpoint terms vanish at both ends (at zero, \(v\log v\to0\)). Since \(L''(v)=-1/(v(1+v))\), the remaining integral becomes
\[
 \int_0^1\frac{dv}{(1+v)\sqrt{1-v^2}}
 =\int_0^{\pi/2}\frac{d\theta}{1+\sin\theta}=1.
\]
Therefore \(J_2=2^{7/2}(5/2-3\log2)/5=(160-192\log2)/(5\,2^{5/2})\). Adding the three values,
\[
 J=\frac{64}{5\,2^{5/2}}=\frac{2^{7/2}}5.
\]
The moment formula at \(s=1\) gives \(\mathbb EY=(2\sqrt2/3)J/Z=32/(15Z)=64/(5\pi^2)\).

## Further explicit consequences

The distribution has transition thresholds \(t=1,2\), corresponding to the geometric density thresholds \(x=1/2,2\). As \(t\to\infty\), Theorem 3.14's expansion yields
\[
 V(t)=\frac{1}{2Zt^2}+\frac{3}{8Zt^4}+\frac{11}{24Zt^6}+\frac{35}{48Zt^8}+O(t^{-10}).
\]
In particular its leading coefficient \(3/\pi^2\) matches the prime intermediate-tail coefficient, without interchanging the scale and deep-tail limits for smooth composite moduli.

Independent numerical check (adaptive Simpson, endpoint-regularizing substitution \(x=1/(2a(1-a)), a=z^2\) on the last branch): \(\int F=1.0000000000000004\), \(\int xF=1.0000000000000002\), and \(\int x^{3/2}F=1.375582003801815\). Estimated mean 1.2969111506219235 agrees with the exact evaluation. These checks are not part of the proof.

## Status

The arithmetic limit is still a candidate awaiting independent mathematical review and comprehensive novelty adjudication. The explicit distribution is properly attributed to the 2004 geometric result. This exact mean evaluation is conditional only on the arithmetic convergence theorem and its uniform-integrability consequence; no original-problem count increment is claimed.
