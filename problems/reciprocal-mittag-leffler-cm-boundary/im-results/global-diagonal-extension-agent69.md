# Strict Bernstein-logarithm extension above the diagonal for every \(1<a<2\)

Agent 69, 2026-12-15. **Author-level analytic companion, independent review and literature priority pending.** The source's Theorem A gives all \(0<b\le a\), and Theorem B gives an exact boundary near order two. The following supplies a nonzero extension above the diagonal at each interior order. It does not assert the source's now-disproved global boundary conjecture. See [candidate manuscript](../candidate-disproof-agent69.md) and [near-one upper scale](near-one-cm-upper-scale-agent69.md).

**Theorem.** For each fixed \(a\in(1,2)\) there exists \(\eta_a>0\) such that, for \(a\le b\le a+\eta_a\), \(\Phi_{a,b}(s)=\log[\Gamma(b)E_{a,b}(s)]\) is Bernstein. Consequently \(E_{a,b}^{-r}\) is CM for every \(r>0\). No uniform lower bound on \(\eta_a\) as \(a\downarrow1\), or self-decomposability for \(b>a\), is claimed.

## 1. Uniform zero-sector estimate and inverse kernel

Fix \(p=1/a\in(1/2,1)\), and let \(b\) vary over a compact positive interval about \(a\). Choose \(\theta\in(\pi/2,\pi/a)\), \(\varphi\in(\pi/2,a\pi/2)\). The reciprocal-Gamma Hankel contour with rays at \(\pm\theta\) has \(\arg u^a=\pm a\theta\) separated from the sector \(|\arg z|\le\varphi\). On shrinking its large joining arc to radius one, exactly the principal pole \(u=z^{1/a}\) is crossed for sufficiently large \(|z|\), because \(a\theta<\pi\). As in §2 of the near-one paper, the remainder integral is uniformly \(O(|z|^{-1})\): on the rays the denominator has modulus at least \(c(|u|^a+|z|)\) and \(e^u\) decays exponentially. Thus, for \(\nu=(b-1)/a\),
\[
 E_{a,b}(z)=a^{-1}z^{-\nu}e^{z^p}+O(|z|^{-1})\quad(|\arg z|\le\varphi).
\tag{1}
\]
The residue dominates uniformly since \(\cos(p\varphi)>0\). Cauchy's estimates on a slightly smaller sector still containing the closed right half-plane and a positive angular margin give, with \(L_b=E'_{a,b}/E_{a,b}\),
\[
 L_b(z)=p z^{p-1}-\nu/z+O(|z|^N e^{-\kappa|z|^p}),\qquad
 -L_b'(z)=p(1-p)z^{p-2}-\nu/z^2+O(|z|^N e^{-\kappa|z|^p}).
\tag{2}
\]
Indeed the quotient of remainder by residue is exponentially small, and logarithmic differentiation of \(1+\text{quotient}\) is justified for quotient modulus below \(1/2\); Cauchy circles of radius a fixed fraction of \(|z|\) preserve a positive exponential margin.

In particular all sufficiently large zeros \(\zeta\) satisfy \(\Re\zeta\le-c|\zeta|\) uniformly in \(b\). Stirling's formula for the defining coefficients gives entire order \(p<1\). Hadamard genus-zero factorization gives \(\sum_\zeta|\zeta|^{-1}<\infty\) and
\[
 L_b(z)=\sum_\zeta (z-\zeta)^{-1}
\tag{3}
\]
counting multiplicities (no zero root because \(E_{a,b}(0)>0\)). Define \(g_b(t)=\sum_\zeta e^{\zeta t}\), \(t>0\). Conjugate zeros make it real. The negative sector and the summability ensure convergence locally uniformly also for complex \(t\) near each positive real \(t\): take \(|\Im t|\) sufficiently small compared with \(\Re t\). Thus \(g_b\) is real analytic. For sufficiently large real \(s\), termwise Laplace integration is justified by \(\sum_\zeta(s-\Re\zeta)^{-1}<\infty\), giving \(L_b=\mathcal L g_b\). 

For parameter uniformity one can equivalently recover \(g_b\) by
\[
g_b(t)=\frac{1}{2\pi t}\int_{\mathbb R}
 e^{(c_0+iy)t}[-L_b'(c_0+iy)]\,dy.
\tag{4}
\]
Choose \(c_0\) large and uniformly zero-free by (1). Indeed \(t g_b(t)\) has Laplace transform \(-L_b'(s)\) by differentiation of the absolutely convergent Laplace integral, and (2) gives an integrable vertical Fourier transform. Fourier inversion gives (4); (2), compactness on bounded line segments, and dominated convergence prove joint continuity in \((b,t)\) for \(t>0\).

## 2. At \(b=a\), the first real zero is simple and \(g_a>0\)

At \(b=a\), expansion on the negative axis by the same Hankel denominator (no pole crossed) gives \(E_{a,a}(-x)=-x^{-2}/\Gamma(-a)+O(x^{-3})<0\) eventually, whereas \(E_{a,a}(0)>0\). Let \(-X\), \(X>0\), be the first negative real zero (closest to zero).

For simplicity use the pole-cut formula derived in §§2--3 of the candidate manuscript. With \(w=\sin(\pi/a)>0\), \(\lambda=-\cos(\pi/a)>0\), write \(G(t)=(a/2)e^{\lambda t}t^{a-1} E_{a,a}(-t^a)\). Its cut density at \(b=a\) is
\[
 \rho_a(u)=\frac{\sin(\pi a)u^a}{\pi[1+2\cos(\pi a)u^a+u^{2a}]}<0.
\]
The operator \(D^2+w^2\) kills the pole cosine, giving
\[
 G''(t)+w^2G(t)=\frac a2\int_0^\infty e^{(\lambda-u)t}
 [(u-\lambda)^2+w^2]\rho_a(u)\,du<0 .
\tag{5}
\]
Differentiation is legitimate for positive \(t\) by exponential domination. At the first zero \(t_0=X^{1/a}\), positivity immediately to its left forbids \(G'(t_0)=0\), since then (5) gives \(G''(t_0)<0\), a strict local maximum of value zero. Thus \(G'(t_0)<0\) and \(-X\) is simple.

On the diagonal, the dilation-ratio identity in GGPS (2025), Proposition 3 proof, yields that \(sL_a(s)\) is Bernstein: \(E_{a,a}(cs)/E_{a,a}(s)\) is CM for \(0<c<1\), hence \((1-E(cs)/E(s))/(1-c)\) is Bernstein and converges pointwise to \(sL_a(s)\). This exact deduction is stated in [the source manuscript v0.1.1-candidate, §2, Lemmas 2.1--2.2](https://github.com/ipitchford/reciprocal-mittag-leffler-complete-monotonicity/blob/v0.1.1-candidate/manuscript.md). We use the known diagonal result.

The Bernstein representation of \(sL_a(s)\) has no killing constant (it vanishes at zero) and no linear drift (since \(L_a(s)\to0\) by (2)). Dividing the Lévy integral by \(s\) and applying Tonelli yields
\[
 L_a(s)=\int_0^\infty e^{-st}\Pi((t,\infty))\,dt,
\tag{6}
\]
where the Lévy-measure tail is nonnegative, nonincreasing and finite for \(t>0\). Uniqueness of Laplace transforms (tilt by a large positive \(s_0\) to finite measures) identifies \(g_a\) with the tail almost everywhere. Continuity makes \(g_a\ge0\) and nonincreasing everywhere. Any zero of \(g_a\) would force it to vanish at all subsequent times and hence identically by analyticity, contrary to \(L_a(s)>0\) from positive series coefficients. Thus \(g_a(t)>0\) for every \(t>0\).

## 3. Spectral rigidity from integer zero multiplicities

By the negative sector, zeros with maximal real part \(\sigma\) form a nonempty finite set. Every other zero lies in \(\Re z\le\sigma-\Delta\) for some \(\Delta>0\), since only finitely many can lie to the right of any fixed vertical line. The series gives, for \(t\ge1\),
\[
e^{-\sigma t}g_a(t)=T(t)+O(e^{-\Delta t}),\qquad
T(t)=\sum_{\Re\zeta=\sigma}e^{i\Im\zeta\,t}.
\tag{7}
\]
For the error factor \(e^{(\Re\zeta-\sigma)(t-1)}\) and use convergence of \(\sum e^{\Re\zeta}\). The real trigonometric polynomial \(T\) has nonnegative integer Fourier coefficients and \(T(0)>0\). Simultaneous approximation of its finite frequencies gives shifts \(s_n\to+\infty\) with \(e^{i\omega s_n}\to1\) for every frequency, hence \(T(t)=\lim T(t+s_n)\ge0\) by (7). For completeness, pigeonhole the vectors of fractional parts of \(k\omega/(2\pi)\), \(0\le k\le M^d\), in \(M^d\) boxes in the unit \(d\)-cube. Differences provide integers \(q_M>0\) with errors \(<1/M\); either some subsequence is unbounded, or a repeated bounded difference is an exact simultaneous period and its multiples suffice.

A nonzero nonnegative real finite trigonometric polynomial has positive long-time mean: the mean of its square is the positive sum of squared Fourier coefficients, and its square is at most its supremum times itself. Thus the constant Fourier coefficient of \(T\) is positive. There must be a real zero at \(\sigma\), necessarily the first real zero \(-X\). It is simple, so \(T\) has constant coefficient one. If some nonzero frequency \(\omega\) occurs with coefficient \(m\ge1\), then the nonnegative polynomial \(T(t)(1-\cos\omega t)\) is not identically zero (since \(T(0)>0\)) but has mean \(1-m\le0\), impossible. Hence **no nonreal zero shares the rightmost line**, and \(-X\) has a strict real-part gap from all other zeros. Simplicity is essential here: a constant Fourier coefficient greater than one could accommodate oscillating terms.

## 4. Positive kernel under a small parameter perturbation

Choose \(B>X\) so close to \(X\) that at \(b=a\) only the simple zero \(-X\) lies in \(\Re z>-B\), with no zero on the line. Uniform high-zero sector exclusion from (1) confines all zeros with \(\Re z\ge-B\) to a common compact disk as \(b\) varies near \(a\). The defining series is jointly locally analytic in \(b,z\). The real implicit function theorem and Rouché on a small circle about \(-X\) continue it as a simple negative real zero \(-X_b\). On the remaining compact part of the half-plane, \(|E_{a,a}|\) has a positive minimum, so no additional zero appears and the line remains zero-free. Shrink the parameter interval to have \(X_b\le B-\Delta_1\) for some fixed \(\Delta_1>0\).

For large \(t\), move (4) to \(\Re z=-B\). Only the double pole of \(-L_b'\) with principal part \(1/(z+X_b)^2\) is crossed, whose inverse after division by \(t\) is \(e^{-X_b t}\). Horizontal integrals vanish by (2). The new line has a uniform \(L^1\) bound by compactness, zero-freeness and (2). Thus
\[
g_b(t)=e^{-X_b t}+O(t^{-1}e^{-Bt})
\tag{8}
\]
uniformly for \(t\ge1\), so positivity holds for all sufficiently large times uniformly.

For small \(t\), move (4) instead to \(\Re z=1/t\). Inverting the explicit terms of (2) gives
\[
 g_b(t)=\frac p{\Gamma(1-p)}t^{-p}-\nu+O(t^{-N_1}e^{-\kappa_1t^{-p}}).
\tag{9}
\]
For the error integrate the exponential bound on that line, splitting \(|y|\le1/t\) from the tails; in the tails substitute \(v=t|y|\ge1\) and absorb every power of \(v\) into part of the exponential. Division by \(t\) is absorbed into \(N_1\). Since \(p\in(0,1)\) is fixed, the leading coefficient is positive and \(\nu\) bounded, so positivity holds for all sufficiently small times uniformly. On the remaining compact interval \(g_a\) has a positive minimum, and joint continuity from (4) preserves it for all \(b\) sufficiently close to \(a\). These three regimes prove \(g_b(t)>0\) for every \(t>0\) on a nonzero interval \(a\le b\le a+\eta_a\).

Finally all zeros lie strictly in the left half-plane throughout this interval, by the persistence of the rightmost negative real zero. Formula (3) and termwise Laplace integration of the absolutely convergent series for \(g_b\) are valid for every \(s>0\). Hence \(L_b\) is CM. The normalized logarithm \(\Phi_{a,b}\) is nonnegative because \(E_{a,b}\) has positive coefficients and \(E(0)=1/\Gamma(b)\). Its derivative is \(L_b\), so it is Bernstein. This proves the theorem.

**Review scope.** The source's near-two theorem is stronger near two, finding an exact boundary and self-decomposability. The new result is strict qualitative extension at every interior order, together with the simple-real-zero/integer-multiplicity argument supplying spectral stability. Independent review should check the cited diagonal dilation identity, simplicity test (5), the finite trigonometric argument (7), and uniform small/large-time inversion estimates (8)--(9). No new original-problem count.
