# Complete unshifted unit-gap real-slope theorem (Agent 51)

**Author-level theorem, 2026-12-12.** Independent mathematical review and scoped external priority pending. This is a solved slice of Craven–Csordas Problem 3.10 / Chasse 54, not the full four-parameter problem and not a new original-problem count. The source is (3.7) in T. Craven and G. Csordas, J. Math. Anal. Appl. 314 (2006), 109–125, DOI 10.1016/j.jmaa.2005.03.058.

## Theorem

For every real \(a,b\ge0\), \(c=a+b+1\), the sequence
\[
  \gamma_k=\frac{\Gamma(ak+1)\Gamma(bk+1)}{\Gamma(ck+1)}
\]
is a multiplier sequence. Its exponential generating function \(f(z)=\sum_{k\ge0}\gamma_k z^k/k!\) has exclusively simple negative zeros. Consequently for every **positive integer gap** \(L\) and every \(a,b\ge0\), the unshifted quotient with \(c=a+b+L\) is a multiplier sequence (no simplicity claim for the subsequence extension).

Earlier arguments cover \(0<a,b\le1\) ([two-layer rational Bessel theorem](two-layer-bessel-agent51.md), exact blob 1984a1e15758b55500bba563fba12928f1eef879) and \(a\ge1,b\ge1/5\) and swaps ([mixed-slope theorem](mixed-slope-agent51.md), exact blob 161731437b2680898ad6c37ec6d7f2685a15d00c). The one-numerator boundary is [A118's all-real theorem](one-numerator-all-real-agent118.md), exact blob a916d153491790c6b18b86a19038da5a212033a6, together with A5's one-numerator proof; the both-zero case is the classical Bessel function. Thus it remains exactly to prove \(a\ge1,\ 0<b\le1/5\). The new proof below covers this entire range uniformly, including arbitrarily small positive \(b\).

## 1. Shifted square-root normalization

Let \(D=a^a b^b/c^c\), \(F(z)=f(-z^2/(4D))\). Then
\[
 F(z)=\sum_{k\ge0}(-1)^k W(k)\frac{z^{2k}}{(2k)!},\qquad
 W(s)=D^{-s}\frac{\Gamma(as+1)\Gamma(bs+1)\Gamma(s+1/2)}
 {\sqrt\pi\,\Gamma(cs+1)}.
\]
We have \(W(0)=1\) and, by Stirling, \(W(s)\sim A\sqrt{s}\), \(A=2\sqrt{\pi ab/c}\), on the positive axis. Set \(h=1/(6b)\ge5/6\).

For \(t,u>0\) put \(g_t(u)=(e^{u/t}-1)^{-1}\), \(g_0=0\). Its derivative in \(t\) is
\[
  \frac1u\left(\frac{u/(2t)}{\sinh(u/(2t))}\right)^2,
\]
strictly increasing in \(t\) and bounded above by \(1/u\). In particular \(g_t\) is convex and increasing. Trigamma's Laplace integral gives
\[
 (\log W)''(s)=-\int_0^\infty u e^{-su}K(u)\,du,\quad
 K=g_c-g_a-g_b-g_2+g_1 .
\]
Here \(g_2-g_1=e^{-u/2}/(1-e^{-u})\). Decompose
\[
 R=g_{a+1}-g_a-g_2+g_1\ge0,\quad Q=g_c-g_{a+1}-g_b,\quad
 K=R+Q.
\]
The inequality for \(R\) uses \(a\ge1\) and equal-length increments of the convex function. The one-numerator cosine quotient
\[
 ((a^a/(a+1)^{a+1}))^{-s}
 \frac{\Gamma(as+1)\Gamma(s+1/2)}{\sqrt\pi\,\Gamma((a+1)s+1)}
\]
has value 1 at zero and limit \(\sqrt{2a/(a+1)}\) at infinity. Its logarithmic second derivative is \(-\int u e^{-su}R(u)\,du\); integrating and using these two limits yields
\[
 \int_0^\infty R(u)\,du/u=\tfrac12\log(2a/(a+1))<\tfrac12\log2.
\]
For clarity, whenever using this log-curvature argument the candidate Laplace representation has the same second derivative as the log quotient and both tend to the same constant at infinity, so their affine difference is identically zero.

Define \(k(t)=1/t-1/(e^t-1)\) and
\[
 \Delta(u)=k(u/b)-Q(u)=b/u-g_c(u)+g_{a+1}(u)\ge0.
\]
The derivative bound for \(g\) proves the inequality. Write \(r(t)=g_1(t)-1/t+1/2\). Then \(\Delta=r(u/(a+1))-r(u/c)\), \(r(0+)=0,\ r(\infty)=1/2\). Changing variables in truncated integrals and letting the endpoints tend to zero/infinity gives the Frullani identity
\[
 \int_0^\infty \Delta(u)\,du/u=\tfrac12\log(c/(a+1))
 \le \tfrac12\log(11/10).
\]
In particular the signed absolutely continuous measure
\[
 d\lambda(u)=\left(\tfrac12 e^{-hu}-K(u)\right)\frac{du}{u}
\]
is finite: the numerator is \(O(u)\) at zero, and each summand decays exponentially at infinity. Its absolute mass is bounded by
\[
 \|\lambda\|_{\rm TV}\le \tfrac12\log(11/5)+I,\qquad
 I=\int_0^\infty\left|k(t)-\tfrac12 e^{-t/6}\right|\frac{dt}{t}.
\]
Second derivatives and the Stirling limit prove the exact formula
\[
 W(s)=A\sqrt{s+h}\exp(\widehat\lambda(s)),\qquad
 \widehat\lambda(s)=\int e^{-su}\,d\lambda(u),\quad s\ge0.
\]

## 2. Certified absolute-mass bound

We prove \(I<11/100\) using an exact rational upper sum, with both omitted endpoint ranges treated analytically.

The signed integral has the closed value
\[
 J=\int_0^\infty(k(t)-\tfrac12 e^{-t/6})\,dt/t
 =\tfrac12\log(\pi/3)<1/42 .
\]
Indeed \(P(s)=\Gamma(s+1)e^s s^{-s}\) tends to 1 at \(s=0+\) and is asymptotic to \(\sqrt{2\pi s}\) as \(s\to+\infty\). Its log second derivative is \(-\int t e^{-st}k(t)\,dt\). Comparing with \(\sqrt{2\pi(s+1/6)}\) gives the signed identity by the affine-difference argument above; then use \(\pi<22/7\) and \(\log x<x-1\) for \(x>1\).

Write \(N=\int_0^\infty(\tfrac12e^{-t/6}-k(t))_+\,dt/t\), so \(I=J+2N\). For \(0<t\le1\), the partial-fraction expansion of coth gives \(k(t)\ge1/2-t/12\) (use \(\sum_{n\ge1}n^{-2}=\pi^2/6\)). The quadratic Taylor upper bound on the exponential gives \(\tfrac12 e^{-t/6}\le1/2-t/12+t^2/144\). Thus the contribution is at most \(1/288\).

For \(t\ge10\), the function \(t/(e^t-1)\) decreases, and \(t e^{-t/6}\) decreases there as well. Since \(e^{10}>1001\) and \(e^{5/3}>26/5\) (positive Taylor sums through degrees five and six respectively suffice), \(tk(t)>99/100\) while \(\tfrac12t e^{-t/6}\le 5e^{-5/3}<25/26\). Hence the positive part is zero on this tail.

On \([1,10]\) use the 360 intervals \([j/40,(j+1)/40]\) for \(40\le j<400\). The function \(k\) decreases because \(k'(t)=-1/t^2+1/(4\sinh^2(t/2))<0\). Let \(T_m(j,n)=\sum_{i=0}^m j^i n^{m-i} m!/i!\) and \(D_m(n)=n^m m!\), so \(T_m/D_m\le e^{j/n}\). Put \(t_1=T_8(j,240),d_1=D_8(240),t_2=T_{20}(j+1,40),d_2=D_{20}(40),B=t_2-d_2>0\). Monotonicity and the lower Taylor bounds give an upper bound for the whole interval's contribution:
\[
 U_j=\frac1j\left(\frac{d_1}{2t_1}+\frac{d_2}{B}-\frac{40}{j+1}\right)_+.
\]
Equivalently its numerator is the positive part of \(d_1B(j+1)+2t_1d_2(j+1)-80t_1B\) and its denominator is \(2t_1B(j+1)j\). Rounding each term upwards to the nearest \(10^{-9}\) gives the exact sum
\[
 \sum_{j=40}^{399}\lceil10^9 U_j\rceil=38059684.
\]
This finite integer calculation is checked by kernel reduction in [ExtremeMixed51.lean](../sims/ExtremeMixed51.lean), exact blob 454424ceec5f96c818f704dc9e5ac52e9f63f52b; it checks the outward-rounded sum itself, not sampled estimates for the integral. In particular
\[
 N\le1/288+38059684/10^9<42/1000,\qquad
 I<1/42+84/1000<11/100.
\]
Finally \(e^{11/50}\le1+11/50+(11/50)^2/(2(1-11/150))\) by the Taylor series geometric tail, and multiplying this bound by \(11/5\) gives \(190531/69500<25/9\). Therefore
\[
 \|\lambda\|_{\rm TV}<\log(5/3).
\]
The signed convolution exponential \(\eta=\sum_{n\ge1}\lambda^{*n}/n!\) is finite absolutely continuous and has \(\|\eta\|_{\rm TV}<2/3\), by the standard convolution variation inequality.

## 3. Uniform fractional-cosine endpoint comparison

Define the entire even reference
\[
 G_h(z)=\sum_{k\ge0}(-1)^k\sqrt{k+h}\,\frac{z^{2k}}{(2k)!}
 =\sqrt h\cos z+\frac1{2\sqrt\pi}\int_0^\infty
 e^{-hu}(\cos z-\cos(e^{-u/2}z))\,u^{-3/2}\,du.
\]
The integral formula follows by integrating the Laplace representation of \(\sqrt{k+h}-\sqrt h\), with locally uniform convergence (near zero the difference is \(O_z(u)\)); it also follows term by term. Coefficient matching gives
\[
 F(z)/A=G_h(z)+\int_0^\infty G_h(e^{-u/2}z)\,d\eta(u).
\]
For real \(y\), write \(G_h(y)=\Re(e^{iy}Z_h(y))\), where
\[
 Z_h(y)=\sqrt h+\int_0^1(1-e^{-iyv})\rho_h(v)\,dv,\qquad
 \rho_h(v)=\frac{(1-v)^{2h-1}}{2\sqrt{2\pi}[-\log(1-v)]^{3/2}}.
\]
Compare with
\[
 \sqrt{h+iy/2}=\sqrt h+\int_0^\infty(1-e^{-iyv})\rho^L_h(v)\,dv,\qquad
 \rho^L_h(v)=\frac{e^{-2hv}}{2\sqrt{2\pi}v^{3/2}}.
\]
The density difference \(E_h=\rho_h{\bf1}_{(0,1)}-\rho^L_h\) is integrable (the leading \(v^{-3/2}\) terms cancel at zero), and its integral is zero: substitution \(u=-2\log(1-v)\) in the first truncated integral and \(u=2v\) in the second shows that the difference with common lower cutoff \(\varepsilon\) is
\[
 -\frac1{2\sqrt\pi}\int_{2\varepsilon}^{-2\log(1-\varepsilon)} e^{-hu}u^{-3/2}\,du\longrightarrow0 .
\]
Consequently \(|Z_h(y)-\sqrt{h+iy/2}|\le\|E_h\|_1=2\int(E_h)_+\).

We bound this independently of \(y\) and uniformly for \(h\ge5/6\). Let \(w=-\log(1-v)\). For \(0<v<1\) use \(w\ge v+v^2/2\), and \(w\ge v/(1-v/2)\) by the inequality \(\log((1+x)/(1-x))\ge2x\) with \(x=v/(2-v)\). Thus \(\log(v/w)\le\log(1-v/2)\le-v/2-v^2/8\). The log ratio of densities satisfies
\[
 \ell=(1-2h)w+2hv+\tfrac32\log(v/w)
 \le v/4-25v^2/48.
\]
If positive, it has \(v<12/25\) and \(\ell\le3/100\), so \(e^\ell-1\le(100/97)\ell\). Discarding the decaying exponential in the positive-part upper bound and integrating gives
\[
 \|E_h\|_1\le \frac{100/97}{\sqrt{2\pi}}
 \int_0^{12/25}v^{-3/2}(v/4-25v^2/48)\,dv
 = \frac{100/97}{3\sqrt{2\pi}}\sqrt{12/25}<\tfrac18\sqrt h .
\]
The last strict inequality follows from \(\pi>3,\ h\ge5/6\), by squaring (the rational bound is \(800/84681<5/384\)).

For \(x=j\pi,\ j\ge0\), let \(U=\Re\sqrt{h+ix/2}/\sqrt h\ge1\). The principal square root has squared real part minus squared imaginary part equal to \(h\). Its modulus at any \(0\le y\le x\) is therefore at most \(\sqrt h\sqrt{2U^2-1}\), by monotonicity in \(y\). It follows that
\[
 (-1)^jG_h(x)>\sqrt h(U-1/8)>0,\qquad
 \sup_{0\le y\le x}|G_h(y)|\le\sqrt h(\sqrt{2U^2-1}+1/8)
 <\tfrac32|G_h(x)|.
\]
For the last inequality use \(3U/2-5/16>0\) and the exact identity
\[
 (3U/2-5/16)^2-(2U^2-1)=\tfrac14(U-15/8)^2+7/32.
\]
Since \(\|\eta\|_{\rm TV}<2/3\), the correction to \(G_h\) at each such \(x\) is strictly smaller than \(|G_h(x)|\). Thus \((-1)^j F(j\pi)>0\) for all integers \(j\ge0\). These strict signs hold for every parameter in the extreme mixed range, without a lower bound on \(b\).

## 4. Global zero count (not just alternating real signs)

For each fixed admissible pair \(a,b\) and its fixed \(h>0\), let \(S_n\) denote the boundary of the square \(|\Re z|,|\Im z|\le n\pi\). On its vertical sides \(x=\pm n\pi\), with \(t=1-v\), we have
\[
 \Re\frac{\cos(tz)}{\cos z}
 =\cos(vx)\frac{\cosh(ty)}{\cosh y}\le1 .
\]
On the horizontal sides \(|y|\ge |x|\), the function \(|\cos(tz)|^2\) is nondecreasing for \(0\le t\le1\), since its derivative \(y\sinh(2ty)-x\sin(2tx)\) is at least \(2t(y^2-x^2)\). Thus also there \(\Re(\cos(tz)/\cos z)\le1\). As \(\rho_h\ge0\), the integral formula for \(G_h\) implies \(\Re(G_h/\cos)\ge\sqrt h>0\) on the boundary. The argument principle applied to the straight-line homotopy between \(G_h\) and \(\cos\) gives exactly \(2n\) zeros of \(G_h\) inside the square, with multiplicity.

In fact for all sufficiently large \(n\),
\[
 |G_h(z)|\gg_h \sqrt{|z|}\cosh y\quad(z\in S_n).
\]
Indeed for small \(v>0\), \(\rho_h(v)\ge C_h v^{-3/2}\). On the vertical sides \(1-r\cos(vx)\ge(1-\cos(vx))/2\) for \(0\le r\le1\); integrating over \(0<v<1/|x|\) bounds the real part of \(G_h/\cos\) below by \(C'_h\sqrt{|x|}\). On the horizontal sides for \(v\ge2/|y|\),
\[
 |\cos((1-v)z)/\cos z|\le
 2e^{-v|y|}/(1-e^{-2|y|})<1/2
\]
for large \(n\). Integrate over \(2/|y|<v<4/|y|\). The lower bound follows because \(|\cos z|=\cosh y\) on vertical sides and \(|\cos z|\ge\sinh|y|\) on horizontal sides, and \(|z|\le\sqrt2 n\pi\).

We now show that the signed-measure correction is \(o(\sqrt{|z|}\cosh y)\) on these squares, in the same manner as the unshifted fractional-cosine argument of A44 ([manuscript](charalambides-fractional-cosine-agent44.md)). For all complex \(z=x+iy\), bounding the difference of cosines by \(\min(2,|z|u/2)\cosh y\) in the \(u\)-integral yields
\[
 |G_h(z)|\le(\sqrt h+2\sqrt{|z|}/\sqrt\pi)\cosh y.
\]
If \(|y|\to\infty\) along a sequence on the squares, the correction divided by \(\sqrt{|z|}\cosh y\) tends to zero by dominated convergence: \(e^{-u/2}<1\) for \(u>0\), \(\cosh(e^{-u/2}y)/\cosh y\to0\), and \(\eta\) is finite and has no atom at \(u=0\).

For \(|y|\le Y\) and \(x\to+\infty\), the uniform asymptotic is
\[
 G_h(x+iy)=\frac{\sqrt{x}}2[\cos(x+iy)-\sin(x+iy)]+O_{h,Y}(1).
\]
To see this directly, replace \(\rho_h\) on \((0,1)\) by \(C_0 v^{-3/2}\), \(C_0=1/(2\sqrt{2\pi})\); their difference is integrable near zero and one and contributes \(O_{h,Y}(1)\). Replace \(\cos((1-v)z)\) by \(\cos(z-vx)\), incurring an error \(O_Y(v)\) before integration. Extend this model integral to infinity with another \(O_Y(1)\) error. The two classical convergent integrals \(\int_0^\infty(1-\cos s)s^{-3/2}\,ds=\int_0^\infty\sin s\,s^{-3/2}\,ds=\sqrt{2\pi}\) (integration by parts and the Fresnel integral) give the asserted asymptotic. The constant term \(\sqrt h\cos z\) is bounded in this strip.

Push \(\eta\) forward by \(t=e^{-u/2}\) to an absolutely continuous finite measure on \((0,1)\). On \(t\ge\varepsilon>0\) use the strip asymptotic for \(G_h(tz)\) and the Riemann–Lebesgue lemma on the sine/cosine terms: the weighted densities \(\sqrt t e^{\pm ty}\,d\eta(t)/dt\) restricted to \([\varepsilon,1]\) form a compact family in \(L^1\) for \(|y|\le Y\) by continuity in \(y\). Thus their Fourier transforms tend to zero uniformly in that strip (finite \(\epsilon\)-net). On \(t<\varepsilon\) use the global bound, divided by \(\sqrt{|z|}\cosh y\), to give \(O_h(\sqrt\varepsilon+|z|^{-1/2})\|\eta\|_{\rm TV}\); then let \(\varepsilon\downarrow0\). Evenness treats negative \(x\). This proves the claimed little-o for bounded imaginary parts. For arbitrary sequences, take either a bounded imaginary-part subsequence or one tending to infinity, so the estimate is uniform on the squares.

For large \(n\), Rouché applied to \(F/A\) and \(G_h\) therefore gives exactly \(2n\) zeros inside the square. The real signs already give one zero in every \((j\pi,(j+1)\pi)\), \(0\le j<n\), and their negatives. These \(2n\) distinct zeros exhaust the count, so they are simple and no other zero exists as \(n\to\infty\). Returning to \(f\), every zero is negative and simple. Stirling gives its order \(1/2\); the genus-zero Hadamard product with positive constant is LP+ and Pólya–Schur proves the multiplier property.

Together with the two earlier ranges and the boundary results this proves the full unshifted unit-gap theorem for nonnegative real slopes. For positive integer gap \(L\) apply the unit-gap theorem to \(a/L,b/L\), then take the subsequence at indices \(Lk\) (multiplier-sequence subsequence theorem, Craven–Csordas Thm. 3.15). No claim of simplicity is made for this extension.

## Arithmetic and dependencies

The companion Lean file has eight strict reports in Lean 4.36.0-rc2: seven axiom-free, and the rational polynomial identity uses only propext, Classical.choice, Quot.sound. No sorry or native_decide. The analytic proof (Gamma/Laplace, coth, Bessel dependencies, fractional-cosine integral and complex argument principle) is prose, not formalized. The new small-\(b\) mechanism is distinct from the earlier Bessel lobe and rational-divisor arguments; it exploits the scale \(h=1/(6b)\), a uniformly bounded absolute Stirling kernel, and a uniform fractional-cosine endpoint ratio \(<3/2\). Review must assess the combined exact prior proof pins as well as this manuscript. General positive shifts and noninteger gaps remain open, and external priority is not asserted.
