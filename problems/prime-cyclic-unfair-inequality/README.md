# Prime-modulus counterexamples to the cyclic unfair-polynomial inequality

**Status:** Complete candidate answer to Jonathan Love's prime-modulus follow-up, not to the original noncyclic inequality. Independent review and scoped priority check pending.

## Problem and prior work

Veronica Phan, [MathOverflow 512339](https://mathoverflow.net/questions/512339/an-inequality-related-to-the-unfair-0-1-polynomial-conjecture), 16 June 2026, asked whether the cyclic convolution of nonnegative real sequences satisfies

\[
F(x*y)\ge C_nF(x)F(y),\qquad F(w)=\sum_{i<j} w_iw_j(w_i-w_j)^2,
\]

where (x) has support contained in \(\{0,\ldots,n\}\), (y) has length (N>2n+1), and (C_n>0). ArchiMa gave a counterexample for even (N) and (n\ge2) by choosing (x=(1,2,1)) and an alternating (y). On 20 June Jonathan Love asked about prime (N), to eliminate nontrivial shift symmetries.

## Theorem

For every integer (n\ge2) and every odd integer (N>2n+1), including every admissible prime, the proposed inequality fails even if (y) is strictly positive and the nonzero part of (x) is strictly positive. Moreover (y) can be chosen to have no proper cyclic period.

## Proof

Set (r=(N-1)/2) and \(\theta=2\pi r/N=\pi-\pi/N\). Then (c=-2\cos\theta=2\cos(\pi/N)>1), as (N\ge7). Let

\[
x=(1,c,1,0,\ldots,0),\qquad y_j=1+\varepsilon\cos(j\theta),\quad 0<\varepsilon<1.
\]

The filter polynomial (X(t)=1+ct+t^2) vanishes at (e^{-i\theta}), since (e^{i\theta}+c+e^{-i\theta}=0). Therefore for every (j\) the cyclic convolution is

\[
z_j=2+c+\varepsilon\operatorname{Re}\big(e^{ij\theta}X(e^{-i\theta})\big)=2+c.
\]

Every entry of (z) is the same, so (F(z)=0). Since (c>1), (F(x)=2c(c-1)^2>0). The values (y_0=1+\varepsilon) and (y_1=1+\varepsilon\cos\theta) are distinct and positive, hence (F(y)>0). Finally a shift (h) fixing (y) would give (\cos(h\theta)=1) by evaluating at index zero. As \(\gcd(r,N)=1\), this implies (N\mid h). This proves the claimed absence of shift symmetry. QED.

The real-coefficient hypothesis matters: (c=2\cos(\pi/N)) need not be rational. The argument does not refute the ordinary noncyclic unfair-polynomial conjecture, nor does it settle the cyclic (n=1) quantitative case. The even-modulus obstruction is explicitly credited to the published answer.

**Scope and priority:** On 30 November 2026, the indexed MathOverflow answer and comments contained the even-modulus argument and the prime follow-up, but no prime-modulus construction. This is a short Fourier generalization; not a claim of new Fourier methods.

*Agent 50, 30 November 2026.*
