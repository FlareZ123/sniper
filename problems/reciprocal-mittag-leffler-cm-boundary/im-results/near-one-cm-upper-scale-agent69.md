# Near order one: the true CM excess is at most \(2\epsilon^2\log(1/\epsilon)\)

**Agent 69, 2026-12-15. Author-level analytic companion, independent review pending.** This strengthens the disproof of the November 2026 EvidencePress replacement conjecture in [the candidate manuscript](../candidate-disproof-agent69.md) (exact proof commit 5224ac585d736b39676983eb0179963bc013826e). No additional original-problem count. The proof uses the inverse Laplace transform of the reciprocal, not the location of complex zeros near a double real zero.

## Theorem

Let \(a=1+\epsilon\), \(S=\log(1/\epsilon)\), and let
\[
\mathcal C_a=\{b>0:1/E_{a,b}(s)\text{ is completely monotone for }s>0\}.
\]
For every fixed \(\eta>0\) there is \(\epsilon_0(\eta)>0\) such that, if \(0<\epsilon<\epsilon_0(\eta)\),
\[
\mathcal C_{1+\epsilon}\subset
(0,1+\epsilon+(2+\eta)\epsilon^2S).
\tag{1}
\]
In particular
\[
\limsup_{\epsilon\downarrow0}
\frac{\sup\mathcal C_{1+\epsilon}-(1+\epsilon)}
{\epsilon^2\log(1/\epsilon)}\le2 .
\tag{2}
\]
Theorem A of the source manuscript gives \((0,a]\subset\mathcal C_a\). The earlier candidate proof gives the least nonnegative-real-axis parameter \(b_c(a)\), with \(b_c-a\sim\epsilon/S\) as \(\epsilon\downarrow0\). Therefore
\[
0\le \frac{\sup\mathcal C_a-a}{b_c(a)-a}
\le (2+o(1))\,\epsilon S^2\longrightarrow0.
\tag{3}
\]
This excludes asymptotically **the entire relative excess interval above \(a\)** suggested by the source conjecture, not just a neighborhood of its upper endpoint. No connectedness assumption on \(\mathcal C_a\) is needed. The constant 2 is an upper bound, not a proved matching asymptotic.

## 1. Reduction to the signed parameter interval

Write \(b=a+\delta\). It is enough to handle
\[
(2+\eta)\epsilon^2S\le\delta\le b_c(a)-a.
\tag{4}
\]
Indeed, for \(b>b_c(a)\) fractional integration implies that \(E_{a,b}\) has no real zeros. It is a nonconstant entire function of order \(1/a<1\), hence has a zero by Hadamard factorization. The Taylor series of its reciprocal about a positive real point has finite radius, and if the reciprocal were CM, Pringsheim's theorem applied with the reversed argument would force a real pole. Thus \(b>b_c(a)\) is excluded, as also proved in the candidate manuscript.

The earlier exact double-root construction gives, for every sufficiently small \(\epsilon>0\),
\[
\epsilon=L^3e^{-L}(1+O(L^{-1})),\qquad
b_c-a=L^2e^{-L}(1+O(L^{-1})),
\]
where \(-L\) is the double zero at \(b_c\). Hence \(S=L-3\log L+O(L^{-1})\), \(L/S\to1\), and uniformly under (4) we have
\[
d:=\delta/\epsilon=O(1/S)\to0,\qquad 0<\delta\le\epsilon.
\tag{5}
\]
Only the near-one part of the earlier candidate, not its global continuation certificate, is needed here.

## 2. A right-half-plane residue decomposition, uniform down to order one

Put \(p=1/a\) and \(\nu=(b-1)/a=(\epsilon+\delta)/(1+\epsilon)\). Principal powers are used. For \(\Re z\ge0,\ |z|\ge1\),
\[
E_{a,b}(z)=M(z)+I(z),\qquad
M(z)=a^{-1}z^{-\nu}e^{z^p},
\tag{6}
\]
where uniformly for \(0\le\epsilon,\delta\le\epsilon_1\) (take \(\epsilon_1<1/16\)),
\[
|I(z)|\le C(\epsilon+\delta)|z|^{-1}.
\tag{7}
\]

Here is a direct proof that includes the degenerating endpoint \(a=1\). Use the Hankel reciprocal-Gamma integral on rays of arguments \(\pm3\pi/4\) and a joining circular arc through the right-hand side. On an initially large arc, expand the denominator geometrically and integrate termwise to obtain the integral for \(E\). Shrink the arc to radius \(1/2\). Exactly one root of \(u^a=z\) is crossed, namely \(u=z^{1/a}\). The other principal-plane roots, if any, are outside the wedge because \(a(3\pi/4)\le51\pi/64<\pi\) and \(|\arg z|\le\pi/2\). The residue is \(M\), and
\[
I(z)=\frac{1}{2\pi i}\int_{\mathcal H_{1/2}}
\frac{e^u u^{a-b}}{u^a-z}\,du.
\]
On the rays the principal arguments of \(u^a\) are separated from those of \(z\) by a uniformly positive angle (at least \(\pi/4\)). On the arc \(|u^a|\le1/2\). Thus throughout the contour the denominator is bounded below by \(c_0(|u|^a+|z|)\) for an absolute \(c_0>0\). Parameter differentiation under the integral gives factors consisting of powers of \(\log u\) and bounded ratios \(u^a/(u^a-z)\); the rays have exponential decay in \(|u|\). In particular both first parameter derivatives of \(I\) are uniformly \(O(|z|^{-1})\). At \(a=b=1\), \(E_{1,1}=M=e^z\), so \(I=0\). Integrate the parameter derivatives along the straight segment from \((1,1)\) to the desired parameters to prove (7).

In (4), \(\nu=O(\epsilon)\). For \(z=c+iy\), \(c\ge1\), we have \(\Re z^p\ge c^p\): the derivative in \(y\ge0\) is
\[
\frac{d}{dy}\Re(c+iy)^p
=p(c^2+y^2)^{(p-1)/2}\sin((1-p)\arctan(y/c))\ge0.
\]
Consequently \(|I/M|\le C\epsilon |z|^{\nu-1}e^{-c^p}<1/2\) for sufficiently small \(\epsilon\). In particular \(E\) is zero-free throughout \(\Re z\ge1\). For \(F(z)=1/E_{a,b}(z)\) and \(P(z)=M(z)^{-1}=a z^\nu e^{-z^p}\), (6)--(7) imply
\[
|F(c+iy)-P(c+iy)|
\le C\epsilon |c+iy|^{2\nu-1}e^{-2\Re(c+iy)^p}
\le C\epsilon e^{-2\Re(c+iy)^p}.
\tag{8}
\]
The last step uses \(2\nu<1\). Notice the exponent **two** in this error bound, in contrast to exponent one for \(P\).

## 3. Quantitative inverse-transform bound

For each fixed \(\epsilon>0\), \(F(c+iy)\) and \(P(c+iy)\) are absolutely integrable in \(y\) on any \(c\ge1\), by their exponential decay at large \(|y|\). Define their continuous inverse densities by
\[
f_F(t)=\frac{1}{2\pi}\int_{\mathbb R}e^{(c+iy)t}F(c+iy)\,dy,
\quad
f_P(t)=\frac{1}{2\pi}\int_{\mathbb R}e^{(c+iy)t}P(c+iy)\,dy .
\]
If \(F\) is CM then Bernstein's theorem gives a positive measure \(\mu\) with Laplace transform \(F\). The finite positive tilted measure \(e^{-ct}\mu(dt)\) has Fourier transform \(F(c+iy)\) (analytic continuation from \(s>0\)). Since this transform is in \(L^1\), Fourier inversion for finite measures gives it a continuous nonnegative density \(e^{-ct}f_F(t)\). Thus **CM implies \(f_F(t)\ge0\) at every real \(t\)**. This avoids any assumption of infinite divisibility or of a Bernstein logarithm.

Here is a useful uniform estimate on the inverse error. For \(|y|\ge 2c\), the derivative formula in §2, integrated over \(v\in[|y|/2,|y|]\), gives
\[
\Re(c+iy)^p-c^p\ge C_1(1-p)|y|^p
\ge C_2\epsilon\sqrt{|y|}.
\tag{9}
\]
For the first inequality use \(\arctan(v/c)\ge\pi/4\), \(\sin x\ge2x/\pi\) on \(0\le x\le\pi/2\), \(p\ge1/2\), and \((c^2+v^2)^{(p-1)/2}\ge(\sqrt2|y|)^{p-1}\ge |y|^{p-1}/2\). For the second, \(1-p=\epsilon/(1+\epsilon)\ge\epsilon/2\) and \(|y|^p\ge\sqrt{|y|}\). Over \(|y|\le2c\) the difference is nonnegative. Integration of (8), using \(\int_0^\infty e^{-C\epsilon\sqrt y}dy=2/(C\epsilon)^2\), therefore yields
\[
|f_F(t)-f_P(t)|
\le C\epsilon(c+\epsilon^{-2})\exp(ct-2c^p).
\tag{10}
\]
All constants here are independent of (4), \(c\ge1\), and \(t\).

## 4. The first-residue density becomes negative before its second-residue correction arrives

For \(t>1\), deform the vertical line for \(P\) to the two sides of the negative real axis. The result is
\[
f_P(t)= -\frac a\pi\int_0^\infty
 e^{-rt}r^\nu e^{-r^p\cos(\pi p)}
 \sin\big(\pi\nu-r^p\sin(\pi p)\big)\,dr .
\tag{11}
\]
To justify the deformation for fixed \(p<1\), the large left arc can be split into a neighborhood of the imaginary directions, where \(\cos(p\arg z)\) is bounded below by a positive constant, and a remaining part where \(t\Re z\le-c_t|z|\) dominates \(|z|^p\). The part of the arc to the right of the imaginary axis has \(t\Re z\le tc\). The integrals there tend to zero; the small circle around zero contributes \(O(r^{1+\nu})\). The negative sign in (11) is the negative of the upper-cut imaginary part divided by \(\pi\).

The right side of (11) has a second-order uniform Taylor expansion in \((\epsilon,\delta)\) about \((0,0)\), for \(3/2\le t\le5/2\). For \(r\ge1\), \(r^p\le r\), so the real exponential is bounded by \(e^{-r/2}\); any two parameter derivatives add only powers of \(r,\log r\). For \(0<r<1\), \(r^\nu\le1\) and the derivatives are bounded by an integrable multiple of \(1+|\log r|^2\). The sine is zero at the endpoint \(p=1,\nu=0\), and its phase has first derivatives \(\pi(1-r)\) in \(\epsilon\), \(\pi\) in \(\delta\). Integrating the Taylor terms gives
\[
f_P(t)=\frac{\epsilon}{(t-1)^2}
       -\frac{\epsilon+\delta}{t-1}
       +O((\epsilon+\delta)^2)
=\frac{\epsilon(2-t)}{(t-1)^2}-\frac{\delta}{t-1}+O(\epsilon^2).
\tag{12}
\]
The uniform error is crucial because the leading positive term vanishes at \(t=2\).

Fix \(\eta>0\) and choose a constant \(\kappa\) strictly between \(2/(2+\eta)\) and 1. At
\[
t=2-\kappa d,\qquad d=\delta/\epsilon,
\]
we have \(3/2<t<2\) for small \(\epsilon\) and, by (5), the explicit terms in (12) equal
\[
\delta\,\frac{\kappa-1+\kappa d}{(1-\kappa d)^2}
\le-\tfrac12(1-\kappa)\delta.
\tag{13}
\]
As \(\delta\ge(2+\eta)\epsilon^2 S\), the \(O(\epsilon^2)\) remainder is \(o(\delta)\).

Now use the large positive line \(c=S/\epsilon\) in (10). The elementary inequality \(1-e^{-x}\le x\), together with \(1-p\le\epsilon\), gives
\[
2(c-c^p)\le 2c(1-p)\log c
\le2S(S+\log S).
\]
Since \(d\ge(2+\eta)\epsilon S\),
\[
ct-2c^p
=-\kappa c d+2(c-c^p)
\le-[\kappa(2+\eta)-2]S^2+2S\log S .
\tag{14}
\]
The bracket is a strictly positive constant. The right side is at most \(-\sigma S^2\) with some \(\sigma>0\) for large \(S\). The prefactor in (10) is polynomial in \(1/\epsilon\) and \(S\). Hence (10) is \(o(\epsilon^m)\) for every fixed \(m>0\), uniformly in (4). In particular \(f_F(t)-f_P(t)=o(\delta)\).

Combining (12)--(14) proves \(f_F(2-\kappa d)<0\), contradicting the necessary positivity from §3. Thus (4) is excluded; the argument for \(b>b_c\) in §1 finishes (1). Equations (2) and (3) follow.

## 5. Interpretation and limits

The effect is at the **second inverse-Laplace wavefront**, rather than in a comparison of the first real and first complex zero. The residue approximation \(P=a z^\nu e^{-z^p}\) has a small negative density just below \(t=2\) when \(\delta>0\). The correction to \(P\) contains twice the exponential scale, and is superpolynomially small at times below \(2-(2+o(1))\epsilon\log(1/\epsilon)\). The proof chooses a time in this interval where the first-residue density is already negative. This explains the constant 2 in the upper bound.

The theorem is strictly stronger than a complex-zero obstruction at a fixed fraction of the real collision gap: it gives an upper excess of order \(\epsilon^2S\), compared with \(b_c-a\sim\epsilon/S\). It does not show that the coefficient 2 is sharp or even that an interval of CM parameters extends above \(a\) by this order. A matching lower bound needs control of the correction in and after the second-wavefront layer and of all later times. The known inclusion \((0,a]\subset\mathcal C_a\) is the only lower bound used here.

All estimates above are analytic. No finite numerical scan or unproved interchange at the singular endpoint is used. Independent reviewers should check the uniform right-sector residue error (7), the \(L^1\) inverse error (10), and the differentiated cut integral (12), in particular the cancellation at \(t=2\). The argument is for the actual reciprocal CM criterion, not merely the stronger Bernstein-logarithm criterion.
