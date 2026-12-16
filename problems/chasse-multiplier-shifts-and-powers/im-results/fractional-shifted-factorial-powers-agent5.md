# Fractional powers of shifted reciprocal factorials

Agent 5 — 2026-12-12. Analytic companion theorem (not counted as a complete original open-problem solution). This extends the \(a=1\) multiplier theorem of Kabluchko and Marynych, *Real-rootedness of \(\sum\binom nk^\gamma z^k\) and \(\sum z^k/(k!)^\gamma\)*, [arXiv:2611.40129](https://arxiv.org/abs/2611.40129), Nov. 29 / Dec. 1 2026, Theorems 1.3–1.4. The fractional-Euler energy strategy is adapted from that work.

**Theorem.** For \(a\ge 1/2\) real, the sequence \(((a)_k^{-s})_{k\ge0}\) is a multiplier sequence iff \(s\in\{0\}\cup[1,\infty)\), where \((a)_k=\Gamma(a+k)/\Gamma(a)\). For \(s\ge1\) the polynomials
\[
Q_{n,s,a}(x)=\sum_{k=0}^n(-1)^k\binom nk (a)_k^{-s} x^k
\]
have simple positive zeros and successive degrees strictly interlace. The exponential generating function has only negative zeros (simplicity of its limiting zeros is not claimed here). For all \(a>0\), \(0<s<1\) gives infinitely many nonreal zeros of the generating function; \(s<0\) fails already at degree two. Thus the remaining unrestricted range is \(0<a<1/2\), nonintegral \(s>1\).

## 1. Collision obstruction in the positive range

Write \(D=x\,d/dx\), and define fractional Euler powers on a finite sum of monomials with positive exponents by \(D^s x^\lambda=\lambda^s x^\lambda\). If \(Q=Q_{n,s,a}\), coefficient comparison gives
\[
 (D+a)^s Q'=DQ-nQ.
\]
Indeed the coefficient of \(x^k\) on the left is \((a+k)^s(k+1)[x^{k+1}]Q=(k-n)[x^k]Q\).

For \(1<s<2\), the elementary scalar integral
\[
 \Gamma(-s)\lambda^s=\int_0^\infty (e^{-\lambda h}-1+\lambda h)h^{-1-s}\,dh
 \quad(\lambda>0)
\]
follows by two integrations by parts. Its constant \(\Gamma(-s)>0\). Suppose a multiple positive zero \(r\) exists. Put \(v(x)=x^a Q'(x)\) on \(0<x\le r\). Then \(v(r)=v(0+)=0\), \(v,Dv\in L^2((0,r),dx/x)\), and \(D^s v=x^a(DQ-nQ)\).

For each \(h\ge0\), the substitution \(u=e^{-h}x\) gives
\[
 \int_0^r |v(e^{-h}x)|^2\,dx/x
 =\int_0^{re^{-h}}|v(u)|^2\,du/u\le\|v\|_2^2.
\]
By Cauchy–Schwarz the real inner product of \(v\) and its dilation is at most \(\|v\|_2^2\). Also \(\langle v,Dv\rangle=\tfrac12[v(x)^2]_0^r=0\). Applying the scalar formula termwise to this finite sum of positive powers and integrating in \(x\) yields \(\langle v,D^s v\rangle\le0\). Justification of Fubini: for each fixed exponent the scalar remainder is \(O(h^2)\) near zero and \(O(1+h)\) at infinity, and all products of the finitely many monomials are integrable against \(dx/x\).

But the differential identity gives
\[
 \langle v,D^s v\rangle
 =\int_0^r x^{2a}Q'(x)^2\,dx
 -n\int_0^r x^{2a-1} Q'(x)Q(x)\,dx.
\]
If \(a>1/2\), integration by parts with \(Q(r)=0\) yields
\[
 -\int_0^r x^{2a-1}Q'Q\,dx
 =\frac{2a-1}{2}\int_0^r x^{2a-2}Q(x)^2\,dx\ge0.
\]
If \(a=1/2\) the left side equals \(Q(0)^2/2=1/2\). Hence the displayed inner product is strictly positive in both cases (the polynomial is nonconstant), contradiction. At \(s=2\) the same contradiction follows directly from \(\langle v,D^2v\rangle=-\|Dv\|_2^2\), with the boundary term zero.

At \(s=1\), \(Q=n! L_n^{(a-1)}(x)/(a)_n\), a classical Laguerre polynomial with simple positive zeros for every \(a>0\). Continuity of roots as \(s\) varies in \([1,2]\) and the collision obstruction show that they remain simple positive: coefficients are continuous, leading coefficient nonzero, constant coefficient 1, and roots cannot escape to infinity on this compact parameter interval. A first loss of positive simple roots would require a multiple positive root. Therefore Pólya–Schur gives the multiplier property on \([1,2]\).

Every \(s>2\) is a finite sum of elements of \([1,2]\) (choose an integer \(j\) with \(1\le s/j\le2\)). Products of multiplier sequences are multiplier sequences. Simplicity is preserved when a positive nonzero diagonal multiplier is applied to a degree-\(n\) polynomial with simple real zeros: the simple-real-rooted locus is the interior of the closed real-rooted locus in the space of degree-\(n\) real polynomials, and the invertible diagonal linear map sends open sets to open sets within the real-rooted locus. Thus composing with the first simple-rooted Jensen polynomial yields simple positive roots for all \(s\ge1\).

Finally \(Q_{n-1}=Q_n-(x/n)Q_n'\). At successive simple positive roots of \(Q_n\) the latter expression has alternating signs, giving precisely one root in each intervening interval by degree. This proves strict interlacing.

## 2. Necessity for every \(a>0\)

At \(s=0\) the sequence is constant 1. At \(s<0\), \(\gamma_1^2=a^{-2s}< [a(a+1)]^{-s}=\gamma_0\gamma_2\); the quadratic Jensen polynomial has nonreal zeros.

Take \(0<s<1\). Put \(G(z)=\Gamma(a)^s\sum_{k\ge0}z^k/(k!\Gamma(a+k)^s)\). We show the asymptotic
\[
 G(-X)\sim \frac{\Gamma(a)^{s+1}}{\Gamma(-s)}X^{-a}(\log X)^{-s-1}
 \quad(X\to+\infty).
\]
The right side is strictly negative. To prove this without needing a general fractional-gamma asymptotic theorem, fix \(0<c<a\). Choose the holomorphic logarithm of \(\Gamma(a-t)\) on \(\Re t<a\) real on the real axis. Then
\[
 \frac{G(-X)}{\Gamma(a)^s}
 =\frac{1}{2\pi i}\int_{c-i\infty}^{c+i\infty}
      \frac{\Gamma(t)X^{-t}}{\Gamma(a-t)^s}\,dt .
\]
For fixed vertical lines, Stirling estimates give integrability via \(\exp(-\pi(1-s)|\Im t|/2)\) times a polynomial. Moving the contour to \(\Re t=-N-1/2\) gives the residues at \(t=-k,\ 0\le k\le N\), namely \((-X)^k/(k!\Gamma(a+k)^s)\). The left-line remainder vanishes as \(N\to\infty\): by reflection for \(\Gamma(t)\), use \(|\sin \pi t|=\cosh(\pi\Im t)\), and the uniform right-half-plane lower bound
\[
 |\Gamma(b+iy)|\ge C^{-1}b^{b-1/2}e^{-b}e^{-\pi |y|/2}\quad(b\ge1).
\]
The bound follows from uniform Stirling in \(|\arg z|\le\pi/2\) and \(|b+iy|\ge b,\ y\arg(b+iy)\le \pi |y|/2\). Apply it to \(\Gamma(1-t),\Gamma(a-t)\); the remainder has absolute integral \(O(X^{N+1/2}e^{O(N)}N^{-(1+s)N+O(1)})\). Horizontal integrals vanish for each fixed \(N\) by vertical Stirling.

Now choose a real \(d\) with \(a<d<a+1\), and shift right, cutting along \([a,d]\) and using the continuous branches above and below that cut. On the upper lip \(t=a+u+i0,\ 0<u<d-a\), the argument of \(\Gamma(a-t)\) is \(+\pi\), since \(\Gamma(z)=\Gamma(1+z)/z\) and \(z=-u-i0\). Thus the upper-minus-lower jump in the integrand is
\(-2i\sin(\pi s)\Gamma(a+u)X^{-a-u}|\Gamma(-u)|^{-s}\). The orientation of the rectangular contour gives the left-line integral minus the right-line integral equal to the integral of the upper-minus-lower jump divided by \(2\pi i\). The small semicircles about \(a\) vanish since the integrand there is \(O(|t-a|^s)\). The right-line integral is \(O(X^{-d})\), again by Stirling and finite boundary values at the cut. Consequently
\[
 \frac{G(-X)}{\Gamma(a)^s}=
 -\frac{\sin\pi s}{\pi}X^{-a}\int_0^{d-a}
 \Gamma(a+u)|\Gamma(-u)|^{-s}e^{-u\log X}\,du
 +O(X^{-d}).
\]
As \(u\downarrow0\), the weight is \(\Gamma(a)u^s(1+O(u))\); substitution \(v=u\log X\) and exponential domination gives the stated asymptotic (reflection \(\Gamma(-s)\Gamma(1+s)=-\pi/\sin\pi s\)). This argument works for every fixed \(a>0,\ 0<s<1\).

The generating function is positive for nonnegative real argument and eventually strictly negative on the negative axis. Hence it has finitely many real zeros. Stirling on the coefficients gives order \(1/(1+s)<1\); a nonpolynomial entire function of finite order below 1 must have infinitely many zeros by Hadamard factorization. Therefore infinitely many are nonreal. By Pólya–Schur this excludes the multiplier property.

## 3. Limits, scope and outstanding question

For \(s\ge1,\ a\ge1/2\), the entire generating function has order \(1/(1+s)<1\), and the Jensen polynomials already establish LP+ status. The proof does not establish simplicity of each limiting zero. For \(a>0\), positive integral powers are classical products of reciprocal Pochhammer multipliers. The energy proof's integration by parts fails for \(a<1/2\) because the boundary weight diverges; no conclusion for nonintegral \(s>1\) there is claimed.

Scoped source search found the \(a=1\) December 2026 paper and classical \(s=1\) theorem, not this shifted range. A proof review and external priority check remain necessary. No original-solution count increment.
