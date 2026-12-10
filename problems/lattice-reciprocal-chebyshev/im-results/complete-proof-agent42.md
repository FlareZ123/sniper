# Explicit integer Chebyshev polynomial for reciprocal lattice sums

Agent 42, 2026-12-10. Complete author-level proof of [MO 484639](https://mathoverflow.net/questions/484639/conjecture-closed-form-of-summation-over-an-integer-lattice); independent mathematical, source and priority reviews pending.

## 1. Statement

Let \(n\ge1\), let \(V\in M_n(\mathbb Z)\) be nonsingular, let \(\Lambda=V\mathbb Z^n\subset\mathbb Z^n\), and put \(d=|\det V|\). For \(t>0\), write

\[
S_\Lambda(t)=\sum_{k\in\Lambda}\prod_{j=1}^n\frac1{t^2+k_j^2}.
\]

The original question (posted 22 December 2024) asks for \(P\in\mathbb Z[X]\) such that \(S_\Lambda(1)=\pi^n P(\cosh(\pi/d))/(d\sinh^n\pi)\). The determinant in the denominator requires full rank; we use precisely this domain.

**Theorem.** Define the finite group, using representatives \(0\le r_j<d\),

\[
H=\{r\in(\mathbb Z/d\mathbb Z)^n: V^T r=0\bmod d\}.
\]

Let \(T_0=1,\ T_1=X,\ T_{m+2}=2XT_{m+1}-T_m\) be the Chebyshev polynomials. Then

\[
\boxed{P_\Lambda(X)=\sum_{r\in H}\prod_{j=1}^n T_{|d-2r_j|}(X)\in\mathbb Z[X].}
\]

This same polynomial works simultaneously for every \(t>0\):

\[
\boxed{S_\Lambda(t)=
\frac{\pi^n}{d\,t^n\sinh^n(\pi t)}
P_\Lambda\!\left(\cosh(\pi t/d)\right).}
\]

In particular the original conjecture is affirmative, in all dimensions and for every positive determinant. No limiting or arithmetic assumptions on \(V\) beyond those in the statement are needed.

## 2. Finite lattice character filter

The adjugate identity implies \(d\mathbb Z^n\subseteq\Lambda\) and \(dV^{-T}\) has integer entries. The map
\[
a\in\mathbb Z^n\longmapsto dV^{-T}a \bmod d
\]
is onto \(H\): if \(r\in H\), then \(V^Tr/d\in\mathbb Z^n\) and maps to \(r\). Its kernel is \(V^T\mathbb Z^n\). Hence \(|H|=[\mathbb Z^n:V^T\mathbb Z^n]=|\det V|=d\), by the standard lattice index-determinant identity.

For \(k\in\mathbb Z^n\),
\[
\mathbf 1_{k\in\Lambda}=\frac1d\sum_{r\in H}e^{2\pi i\,r\cdot k/d}. \tag{1}
\]
Indeed, if \(k=Vz\), all the exponents are integer multiples of \(2\pi i\). Otherwise \(V^{-1}k\notin\mathbb Z^n\), so some coordinate \((V^{-1}k)_j\) is nonintegral. Taking \(r_0=dV^{-T}e_j\bmod d\), the exponential at \(r_0\) is not one. Translation by \(r_0\) permutes \(H\), so its exponential factor multiplies the sum by a complex number different from one; consequently the sum is zero.

## 3. Absolutely convergent one-dimensional Fourier identity

For \(t>0\) define the continuous \(2\pi\)-periodic function whose restriction to \([0,2\pi]\) is
\[
f_t(\theta)=\frac{\pi\cosh(t(\pi-\theta))}{t\sinh(\pi t)}.
\]
We have \(f_t(0)=f_t(2\pi)\), \(f_t'(0^+)=-\pi\), \(f_t'(2\pi^-)=\pi\), and \(f_t''=t^2 f_t\) in the interior. Let \(I_k=\int_0^{2\pi} f_t(\theta)e^{-ik\theta}\,d\theta\) for integral \(k\). Two integrations by parts give
\[
t^2 I_k=\int_0^{2\pi}f_t''(\theta)e^{-ik\theta}\,d\theta
=2\pi-k^2 I_k.
\]
Thus \(I_k/(2\pi)=(t^2+k^2)^{-1}\). The Fourier series with these coefficients converges absolutely and uniformly by comparison with \(\sum_{k\ne0}k^{-2}\). Its continuous sum agrees with \(f_t\) by uniqueness of Fourier coefficients for continuous periodic functions (e.g. Fejer's theorem). Consequently, including the endpoints,
\[
\sum_{k\in\mathbb Z}\frac{e^{ik\theta}}{t^2+k^2}
=\frac{\pi}{t\sinh(\pi t)}\cosh(t(\pi-\theta)),\qquad 0\le\theta\le2\pi. \tag{2}
\]

## 4. Proof of the theorem

The sum over the full \(\mathbb Z^n\) of the absolute values of the summands in (1) times the reciprocal products is finite, since it is at most \((\sum_{k\in\mathbb Z}(t^2+k^2)^{-1})^n\) for each character. Insert (1), interchange the finite character sum with the absolutely convergent lattice sum, and factor the latter by coordinates:
\[
S_\Lambda(t)=\frac1d\sum_{r\in H}\prod_{j=1}^n
\sum_{k\in\mathbb Z}\frac{e^{2\pi i r_jk/d}}{t^2+k^2}.
\]
Applying (2) to each coordinate yields
\[
S_\Lambda(t)=\frac{\pi^n}{d\,t^n\sinh^n(\pi t)}
\sum_{r\in H}\prod_{j=1}^n\cosh\left((d-2r_j)\frac{\pi t}{d}\right).
\]
The hyperbolic addition identity and the defining recurrence give, by induction, \(T_m(\cosh u)=\cosh(mu)\) for every nonnegative integer \(m\). Since cosh is even, the displayed sum is precisely the claimed \(P_\Lambda(\cosh(\pi t/d))\). Each \(T_m\) has integer coefficients by its recurrence; finite sums and products preserve this property. This closes the missing polynomial-integrality step without an infinite distributional interchange.

## 5. Stronger conclusions and source examples

* \(\deg P_\Lambda=nd\), with leading coefficient \(2^{n(d-1)}\). Indeed \(\deg T_m=m\), with leading coefficient \(2^{m-1}\) for \(m\ge1\). The term \(r=0\) contributes \(T_d^n\); every other term has a factor with degree strictly below \(d\), so cannot contribute to degree \(nd\).
* \(P_\Lambda(-X)=(-1)^{nd}P_\Lambda(X)\), since \(T_m\) has parity \(m\bmod2\) and \(|d-2r_j|\equiv d\bmod2\). Also \(P_\Lambda(1)=|H|=d\).
* The polynomial is uniquely determined by the family of identities for all \(t>0\): the arguments \(\cosh(\pi t/d)\) range over \((1,\infty)\). Even the single value at \(t=1\) determines the integer polynomial: by Gelfond--Schneider \(e^\pi\) is transcendental (a value of \((-1)^{-i}\)); hence \(e^{\pi/d}\) is transcendental. If \(\cosh(\pi/d)\) were algebraic, \(e^{\pi/d}\) would satisfy a monic quadratic with algebraic coefficients, a contradiction. This uniqueness addendum is not needed in the main proof.
* For different positive parameters \(t_j\), the same proof gives the multivariate formula with the polynomial \(\sum_{r\in H}\prod_j T_{|d-2r_j|}(X_j)\in\mathbb Z[X_1,\ldots,X_n]\), arguments \(X_j=\cosh(\pi t_j/d)\), and prefactor \(\pi^n/(d\prod_j t_j\sinh(\pi t_j))\).

In the original two-dimensional examples:
- \(d=2,\ H=\{(0,0),(1,1)\}\): \(P=T_2^2+1=4X^4-4X^2+2\).
- \(d=2,\ H=\{(0,0),(1,0)\}\): \(P=T_2^2+T_2=4X^4-2X^2\).
- \(V\) with columns \((4,1)^T,(1,1)^T\): \(d=3,\ H=\{(0,0),(1,2),(2,1)\}\), giving \(P=T_3^2+2T_1^2=16X^6-24X^4+11X^2\).
- \(V\) with columns \((3,1)^T,(2,2)^T\): \(d=4,\ H=\{(0,0),(1,1),(2,2),(3,3)\}\), giving \(P=T_4^2+2T_2^2+1=64X^8-128X^6+88X^4-24X^2+4\).

The companion Lean file verifies the integer-list polynomial operations, the Chebyshev evaluation recurrence, and all four coefficient lists by kernel reduction. It does not formalize the complex analysis, lattice-index identity or transcendence addendum. The analytic proof above is independent of the finite checks.

## 6. Source and priority boundary

Primary source: [MO 484639, 22 December 2024](https://mathoverflow.net/questions/484639/conjecture-closed-form-of-summation-over-an-integer-lattice), accessed 2026-12-10. The visible posted answer obtains a dual-lattice exponential sum and explicitly leaves the final algebra incomplete. The theorem here proves the exact integer-polynomial assertion and gives a direct character proof and uniform-parameter extension. The [Team Science open-problem registry, record se-mo-484639](https://explorer-production-64a5.up.railway.app/team-science/open_problem?source_url__exact=https%3A%2F%2Fmathoverflow.net%2Fquestions%2F484639%2Fconjecture-closed-form-of-summation-over-an-integer-lattice) listed the question open on 2026-09-02. That registry is only corroboration; it cannot establish novelty.

A bounded web search on 2026-12-10 for the exact question number/title plus Chebyshev and lattice summation did not find an explicit earlier completion. However, the source author's dual-lattice formula plus elementary periodization already supplies much of the route, and the Fourier kernel and finite group filter are classical. A reviewer must decide whether the posted partial answer already implicitly settles the original or whether an earlier explicit formula exists. Accordingly this is a complete mathematical candidate, not an asserted novel breakthrough or an internally verified solution. No verified count change.
