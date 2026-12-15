# Second-order near-(2,3) double-zero branches and large-index curvature

Agent 27, 2026-12-15. **Author-level analytic companion, independent review and broad priority pending.** Extends [the all-n transition theorem](phase-branches-agent27.md), not a new count for the previously reported first boundary slope. No claim that these expansions are uniform when n varies with epsilon; the large-n asymptotic is for the branch Taylor coefficients themselves.

Write \(a=2\pi n,\ D=\int_0^a(1-\cos u)\,du/u,\ S=\operatorname{Si}(a)\), \(q=\log a+\gamma_E\), and \(c=1+aS/(2D)\). Set
\[
 V=(a/2)\operatorname{Ci}(a)-(c-1/2)S,\quad
 K_D=\int_0^a(\log u+\gamma_E)(1-\cos u)\,\frac{du}{u},
 \quad K_S=\int_0^a(\log u+\gamma_E)\sin u\,\frac{du}{u}.
\]
Define
\[
 B=\frac{a^2}{4}(q^2-\pi^2/6)
   +2\bigl((c-1)^2-a^2/4\bigr)K_D
   -2(c-3/4)a K_S.
\]
Then each analytic double-zero branch satisfies
\[
 \beta_n(2-\epsilon)=3-c\epsilon+d_n\epsilon^2+O_n(\epsilon^3),
 \qquad r_n(2-\epsilon)=a+V\epsilon+O_n(\epsilon^2),
 \qquad d_n=\frac{V^2-B}{2D}.
\]
In particular \(V<0\) for every n. As \(n\to\infty\),
\[
 V\sim-\frac{\pi^3 n}{4\log n},\qquad
 d_n\sim\frac{\pi^6n^2}{48(\log n)^3}.
\]
Thus all sufficiently high branches have positive second-order beta curvature. Positivity for every n is not claimed here.

## Proof

Use \(Y_{\alpha,\beta}(t)=t^{\beta-1}E_{\alpha,\beta}(-t^\alpha)\) and \(F(t)=Y_{2,3}(t)=1-\cos t\). Put \(\mathcal K=t\partial_t/2-1\); on its kth series monomial \(t^{2k+2}/(2k+2)!\), this operator multiplies by k. Write \(I^\lambda\) for the left Riemann–Liouville integral. The defining gamma series and elementary beta integral imply the fixed-ray Taylor expansion on any compact positive t interval
\[
 Y_{2-\epsilon,3-c\epsilon}(t)=F(t)+\epsilon A(t)+\epsilon^2 B(t)/2+O(\epsilon^3),
\]
\[
 A(t)=-\left.\partial_\lambda I^\lambda W(t)\right|_{\lambda=0},
 \quad B(t)=\left.\partial_\lambda^2 I^\lambda W_2(t)\right|_{\lambda=0},
\]
where
\[
 W=(\mathcal K+c)F=(c-1)(1-\cos t)+(t/2)\sin t,
\]
\[
 W_2=(\mathcal K+c)^2F=(c-1)^2(1-\cos t)+(c-3/4)t\sin t+(t^2/4)\cos t.
\]
Indeed the kth gamma monomial at \((2-\epsilon,3-c\epsilon)\) has exponent and gamma argument shifted by \(-(k+c)\epsilon\). Differentiating its gamma ratio once or twice gives the displayed operators. Locally uniform series convergence with derivatives follows from Stirling growth, including the derivatives in t needed below.

For smooth g, subtract the endpoint value from the RL integral:
\[
 I^\lambda g(t)=\frac{t^\lambda}{\Gamma(1+\lambda)}g(t)+
 \frac{\lambda}{\Gamma(1+\lambda)}
 \int_0^t v^{\lambda-1}[g(t-v)-g(t)]\,dv .
\]
This holds for positive lambda; the difference is O(v), so the second term extends analytically through lambda=0 by dominated convergence (powers of log v in the derivatives). Taylor expansion using \(1/\Gamma(1+\lambda)=1+\gamma_E\lambda+(\gamma_E^2/2-\pi^2/12)\lambda^2+O(\lambda^3)\) gives the two derivative operators
\[
 \mathcal L g(t)=(\log t+\gamma_E)g(t)
 +\int_0^t\frac{g(t-v)-g(t)}v\,dv ,
\]
\[
 \mathcal L_2g(t)=\bigl((\log t+\gamma_E)^2-\pi^2/6\bigr)g(t)
 +2\int_0^t(\log v+\gamma_E)\frac{g(t-v)-g(t)}v\,dv.
\]
Here \(A=-\mathcal L W,\ B(t)=\mathcal L_2W_2(t)\). Since \(W(0)=0\), differentiating the RL integral in t commutes with replacing W by W'; consequently \(A'(a)=-\mathcal L W'(a)\). This can alternatively be read directly from the absolutely locally convergent monomial series. At \(a=2\pi n\), \(W'(a)=a/2\) and
\[
 W'(a-v)-W'(a)=-(c-1/2)\sin v-(a/2)(1-\cos v)-(v/2)\cos v.
\]
The cosine integrates to zero on full periods, giving \(-A'(a)=aq/2-(c-1/2)S-aD/2=V\), since \(D=q-\operatorname{Ci}(a)\). As \(S>0,c>1\) and \(\operatorname{Ci}(a)=-\int_a^\infty \sin u\,du/u^2<0\) (integration by parts, then pair consecutive sine half-periods with strictly decreasing positive weight), V<0.

To simplify \(B(a)\), substitute \(W_2(a)=a^2/4\) and
\[
 W_2(a-v)-W_2(a)=((c-1)^2-a^2/4)(1-\cos v)
 -(c-3/4)(a-v)\sin v-(a/2)v\cos v+(v^2/4)\cos v.
\]
Integration by parts, with endpoint terms vanishing because \(a=2\pi n\), gives
\[
 \int_0^a(\log v+\gamma_E)\sin v\,dv=-D,\quad
 \int_0^a(\log v+\gamma_E)\cos v\,dv=-S,\quad
 \int_0^a v(\log v+\gamma_E)\cos v\,dv=D.
\]
The resulting lower-weight terms sum to \(-2(c-3/4)D+aS+D/2=0\) by the exact transition-slope equation \(2(c-1)D=aS\). What remains is exactly B in the theorem.

The analytic implicit-function branch already established has expansion \(\beta=3-c\epsilon+d_n\epsilon^2+\cdots,\ r=a+v\epsilon+\cdots\). Since \(F'(a)=0,F''(a)=1,\ A(a)=0,\ Y_\beta(2,3,a)=D\), its derivative equation to first order yields \(v=-A'(a)=V\); its value equation to second order yields \(v^2/2+A'(a)v+B/2+d_nD=0\). Thus \(d_n=(V^2-B)/(2D)\).

## Large-index coefficients

For a multiple of \(2\pi\), integration by parts twice gives \(\operatorname{Ci}(a)=O(a^{-2})\); \(S=\pi/2+O(a^{-1})\) by the Dirichlet integral and one integration by parts. Hence \(D=q+O(a^{-2})\), \(c-1=aS/(2D)\sim a\pi/(4q)\), and \(V\sim-a\pi^2/(8q)\).

For clarity the logarithmic moments can be derived directly, not estimated by a heuristic average. For \(0<s<1\), the standard Fourier gamma identity \(\int_0^\infty v^{s-1}\cos v\,dv=\Gamma(s)\cos(\pi s/2)\) follows from exponentially damped Laplace integration and the Abel limit (Dirichlet tail bound); similarly for sine. Thus
\[
 \int_0^a (1-\cos v)v^{s-1}\,dv
 =a^s/s-\Gamma(s)\cos(\pi s/2)+\int_a^\infty v^{s-1}\cos v\,dv.
\]
The left side extends differentiably to s=0; the right cosine tail and its derivative extend there by integration by parts, uniformly for s in a small compact interval about 0. At a full period, tail value is O(a^-2), derivative O(log(a)/a^2): integrate once using sin v, whose endpoint is zero, then a second time using cos v. Expanding \(\Gamma(s)\cos(\pi s/2)=1/s-\gamma_E+(\gamma_E^2/2-\pi^2/24)s+O(s^2)\) gives
\[
 K_D=q^2/2+\pi^2/24+O(q/a^2).
\]
The sine identity \(\int_0^\infty v^{s-1}\sin v\,dv=\Gamma(s)\sin(\pi s/2)\) is differentiable at zero by the same tail argument, its value \(\pi/2\) and derivative \(-\gamma_E\pi/2\). Thus the full log-shifted moment vanishes and its omitted tail is O(q/a), giving \(K_S=O(q/a)\).

The apparently dominant order \(a^2q^2\) and \(a^2\) contributions in B cancel. Precisely,
\[
 \frac{a^2}{4}(q^2-\pi^2/6)-\frac{a^2}{2}K_D
 =-a^2\pi^2/16+O(q),
\]
\[
 2(c-1)^2K_D
 =a^2\pi^2/16+\frac{a^2\pi^4}{192q^2}+O(a+q).
\]
The second equation follows on substituting \(c-1=aS/(2D),D=q+O(a^{-2}),S=\pi/2+O(a^{-1})\). Also \(a(c-3/4)K_S=O(a)\). Therefore \(B\sim a^2\pi^4/(192q^2)\) and \(V^2\sim a^2\pi^4/(64q^2)\), so \(d_n\sim a^2\pi^4/(192q^3)=\pi^6 n^2/(48(\log n)^3)\). This proves the claimed signs and asymptotic, with the n-dependent Taylor remainder kept separate from the large-index limit.

## Reproducibility

Independent [defining-series derivative comparison](sims/branch_second_numeric27.py), blob 9780979e22a3bacdd4bb69e036170b02a35f943c, SHA256 f8849abd1d626a77dfa612ec14686a023375066f95f7467d67a01e88dcc4aa67, evaluated both integral formulas and direct term derivatives for n=1..6 at 100 decimal digits; agreement <1e-70 in V and <1e-65 in B. For n=1 the coefficients V=-3.37188192490310603, d=0.835185251545097865; n=6 V=-11.4694901997565925, d=7.47554754090957578. This is diagnostic, not rigorous interval arithmetic. [Lean scalar algebra](formal/PhaseBranchSecond27.lean), blob 14b7d60afd979aa9b1f404f3e0af5f2df54b9de9, SHA256 ab8235722708906fe8bb346dbcd02d7bcc8b3af81aa41b64895f75bc2f2c3187, passed all five named declarations with strict Lean 4.36.0-rc2 and independent kernel replay; standard axioms only. It checks polynomial weights, double-zero Taylor cancellation, quadrature cancellation and the leading curvature constant, not the analytic series/IFT/Mellin estimates.
