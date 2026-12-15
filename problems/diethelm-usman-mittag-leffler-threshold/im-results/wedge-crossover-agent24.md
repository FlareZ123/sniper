# Uniform near-unit-order first-zero crossover, including the next correction

Agent 24, 15 December 2026. **Author-level analytic companion**, not an additional original-question count. This refines the endpoint expansions in [endpoint-asymptotics-agent24.md](endpoint-asymptotics-agent24.md) and connects them uniformly across [the full wedge](wedge-transitions-agent24.md). Independent review and scoped priority remain pending.

## Statement

Let \(\epsilon=a-1\downarrow0,\ L=\log(1/\epsilon),\ 0\le k\le1,\ b=1+k\epsilon\), and let \(Z(a,k)\) be the smallest positive \(t\) with \(E_{a,b}(-t^a)=0\). Define
\[
A=(1-k)L+k,\quad D_0=2\log L-\log A.
\]
Then, **uniformly for the entire closed interval \(0\le k\le1\)**,
\[
Z(a,k)=L+D_0+
\left(\frac2L-\frac{1-k}{A}\right)D_0
-\frac{2(1-k)+4k/L}{A}
+O\!\left(\frac{(\log L)^2}{L^2}\right). \tag{1}
\]
In particular at \(k=0\) the expansion is \(L+\log L+(\log L-2)/L+O((\log L)^2/L^2)\); at \(k=1\) it is \(L+2\log L+(4\log L-4)/L+O((\log L)^2/L^2)\). For fixed \(k<1\), the leading constant correction is \(-\log(1-k)\). When \((1-k)L\to c\in[0,\infty)\), it is instead
\(Z=L+2\log L-\log(1+c)+o(1)\). This crossover cannot be obtained by a pointwise substitution into either endpoint formula.

## Proof

Use the positive-cut representation from the wedge manuscript, with \(s=\pi\epsilon/a,\ w=\sin s,\ d=\cos s,\ r=(1-k)\epsilon,\ \phi=\pi\epsilon,\ D(u)=1-2u^a\cos\phi+u^{2a}\):
\[
F(t):=t^{b-1} E_{a,b}(-t^a)
=\frac2a e^{-dt}\cos(wt-ks)-\int_0^\infty e^{-ut}\rho(u)\,du,
\quad
\rho(u)=\frac{u^r[\sin((1-k)\phi)+u^a\sin(k\phi)]}{\pi D(u)}.
\]
All estimates below are uniform in \(k\in[0,1]\) and in \(t=L+O(\log L)\), with a fixed constant in that \(O\). For the pole term, \(d=1+O(\epsilon^2),\ w,s=O(\epsilon)\), giving \(2e^{-t}(1+O(\epsilon+\epsilon^2 t^2))\).

**Resonance.** Set \(\eta=L^{-3}\) and \(x=u^a\). On the resonant interval \(|x-1|\le\eta\) the density becomes
\[
\rho(u)\,du=\frac{\sin\phi}{\pi}
\frac{W(x)}{(x-\cos\phi)^2+\sin^2\phi}\,dx,\qquad
W(x)=\frac1a x^{(r+1)/a-1}
\frac{\sin((1-k)\phi)+x\sin(k\phi)}{\sin\phi}.
\]
Uniformly there \(W(x)=1+O(\eta+\epsilon)\). Indeed the ratios of the sine factors to \(\sin\phi\) equal \(1-k\) and \(k\), respectively, with relative errors \(O(\epsilon^2)\) for nonzero factors, and zero factors are exact. The Cauchy density without \(W\) has mass \(1+O(\epsilon/\eta)\) on that interval: its center differs from 1 by \(O(\epsilon^2)\), and its omitted two tails have total mass \(O(\sin\phi/\eta)\). Since \(u=x^{1/a}=1+O(\eta)\), the exponential weight there is \(e^{-t}(1+O(t\eta))\). Thus the resonant integral equals \(e^{-t}(1+O(L^{-2}))\).

**Nonresonant tail above \(1/2\).** On \(1/2\le u\le2\) outside the resonant interval, \(D\ge c\eta^2\) with an absolute \(c>0\), and the numerator is \(O(\epsilon)\). This part is \(O(\epsilon L^6 e^{-t/2})\). For \(u\ge2\) the denominator is bounded below by \(c' u^{2a}\), and \(\rho\le C\epsilon u^{-b}\le C\epsilon\); its integral is \(O(\epsilon e^{-2t}/t)\). Both bounds are \(O(\epsilon t^{-4})\), indeed smaller than any fixed power of \(1/L\) times \(\epsilon\).

**Small-\(u\) expansion.** On \(0<u\le1/2\), \(D\ge(1-u^a)^2\ge1/4\). The two sine factors divided by \(\pi\) are \((1-k)\epsilon(1+O(\epsilon^2))\) and \(k\epsilon(1+O(\epsilon^2))\). For \(i=0,1\), the integral
\[
I_i=\int_0^{1/2}\frac{e^{-ut}u^{r+ia}}{D(u)}\,du
\]
equals the same integral with \(u^i/(1-u)^2\) in place of \(u^{r+ia}/D(u)\), up to \(O(\epsilon(1+\log t)t^{-i-1})\). For a direct uniform bound, \(|u^r-1|\le\epsilon|\log u|\), \(|u^a-u|\le\epsilon u|\log u|\), and \(|D-(1-u)^2|\le C\epsilon(1+|\log u|)\); the denominator and its limiting denominator are bounded below. Hence the integrand error is at most \(C\epsilon e^{-ut}u^i(1+|\log u|)\), and substitution \(v=tu\) gives the stated bound. Now \((1-u)^{-2}=1+2u+O(u^2)\) uniformly on this small interval; extending its polynomial terms to \(u=\infty\) introduces exponentially small errors. The exact elementary Laplace moments give
\[
I_0=t^{-1}(1+2/t+O(t^{-2})),\qquad
I_1=t^{-2}(1+4/t+O(t^{-2})).
\]
The exponentially small in \(L\) parameter errors are absorbed.

Combining the three pieces and subtracting the resonant mass from the pole gives
\[
F(t)=e^{-t}(1+O(L^{-2}))
-\epsilon t^{-2}
\left(B(t)+2(1-k)+4k/t+O(B(t)t^{-2})\right),
\quad B(t)=(1-k)t+k. \tag{2}
\]
In particular all errors are relative to the appropriate term even if \(1-k\) tends to zero, since \(B(t)\ge1\) for \(t\ge1\).

At \(t=L+D_0+c\) with fixed bounded \(c\), the ratio \(e^{-t}/(\epsilon t^{-2}B(t))\) tends uniformly to \(e^{-c}\): use \(D_0\in[\log L,2\log L]\) and \(B(t)/A=1+O(\log L/L)\). For \(c=-1,+1\), (2) gives opposite strict signs, so the first zero lies between them. To identify it as the first, the initial partial positive cosine lobe extends to \(t=(\pi/2+ks)/w\asymp1/\epsilon\), contains this bracket for all small \(\epsilon\), and has exactly one positive crossing by the strict concavity in the wedge proof. Thus \(t=Z=L+D_0+O(1)\) uniformly.

At this root take logarithms of (2) (all leading terms are positive):
\[
t=L+2\log t-\log B(t)
-\frac{2(1-k)+4k/t}{B(t)}+O(L^{-2}).
\]
Since \((1-k)/B(t)\le1/t\) and \(k/B(t)\le1\), the displayed fractional correction is \(O(1/t)\), with derivative \(O(1/t^2)\) uniformly. Expanding the logs first gives \(t=L+D_0+O(\log L/L)\). Expanding again using \(t-L=D_0+O(\log L/L)\) yields
\[
2\log t=2\log L+2D_0/L+O((\log L)^2/L^2),\quad
\log B(t)=\log A+(1-k)D_0/A+O((\log L)^2/L^2).
\]
The fractional correction can be evaluated at \(t=L\) with error \(O(\log L/L^2)\). Substituting proves (1).

## Exploratory cross-check

Independent high-precision power-series root evaluations (not used as proof) at \(L=12,24,48\), for \(k=0,1/2,1-1/L,1\), all gave absolute refined-formula errors smaller than the leading-formula errors. For example \(L=48,k=1-1/L\), first root \(55.2110120647\), leading error \(0.151286\), refined error \(-0.00627572\); at \(k=1\), root \(55.9748618014\), leading error \(0.23246\), refined error \(-0.00680697\). This is only a numerical sanity check; the uniform statement follows from the analytic estimates above.


## Uniform derivative and eventual strict decrease

For each fixed ray \(k\), the simple first root is differentiable in \(a\). In fact
\[
\partial_L Z(1+e^{-L},k)=1+O(1/L),\qquad
\partial_a Z(a,k)=-\frac{1+O(1/L)}{a-1}
\]
uniformly in \(0\le k\le1\). This is a separate derivative estimate, not formal differentiation of the remainder in (1).

At a given large \(L\) hold \(t\) fixed in \(L+O(\log L)\), and let primes below denote \(\partial_L\). Thus \(a'=-\epsilon,\ \phi'=-\phi,\ r'=-r,\ h'=-\phi\cos\phi=O(h)\), \(c'=\phi\sin\phi=O(\epsilon^2)\), where \(h=\sin\phi,\ c=\cos\phi\). The pole term has \(L\)-derivative \(O(e^{-t}(\epsilon+\epsilon^2 t^2))\), since \(d'=O(\epsilon^2)\), the phase and its derivative are \(O(\epsilon t)\), and \(a'=O(\epsilon)\).

For the resonant integral in the proof, choose \(\eta=L^{-3}\) at the point where the derivative is being estimated, but hold this cutoff constant during differentiation. After the \(x=u^a\) substitution its Cauchy kernel is
\(P=h/(\pi((x-c)^2+h^2))\) on the fixed interval \([1-\eta,1+\eta]\). We have \(|h\partial_h P|\le P\), and \(\int_{\mathbb R}|\partial_c P|\,dx=2/(\pi h)\) by elementary integration. Hence \(\int|\partial_L P|=O(1)\). On the complement of the interval the scale derivative has mass \(O(h/\eta)\), and the shift derivative times \(c'\) has mass \(O(|c'|h/\eta^2)\), using \(|x-c|\ge\eta/2\) there. The integral of \(\partial_L P\) over all of \(\mathbb R\) is zero, so its signed integral inside the interval is \(O(\epsilon/\eta+\epsilon^3/\eta^2)\).

The remaining integrand \(f=e^{-t x^{1/a}}W(x)\) satisfies \(f=e^{-t}(1+O(t\eta+\epsilon))\) on the interval and \(f'=e^{-t}O(\epsilon+\epsilon t\eta)\): the ratios of sine factors are smooth at \(\phi=0\) with derivatives \(O(\epsilon^2)\) in \(L\), the power and \(1/a\) factors have derivatives \(O(\epsilon)\), and \((x^{1/a})'=O(\epsilon\eta)\). Consequently the derivative of the resonant integral is
\[
O(e^{-t}(t\eta+\epsilon+\epsilon/\eta+\epsilon^3/\eta^2))
=O(e^{-t}L^{-2}).
\]
Its \(t\)-derivative is \(-e^{-t}(1+O(L^{-2}))\), since \(u=1+O(\eta)\) on that interval.

For the nonresonant part on \([1/2,2]\), differentiating the numerator and denominator at fixed \(u\) gives \(|\rho'|\le C(\epsilon/\eta^2+\epsilon^2/\eta^4)\). The two moving boundary terms at \(u=(1\pm\eta)^{1/a}\) have speeds \(O(\epsilon\eta)\), densities \(O(\epsilon/\eta^2)\), and weights \(O(e^{-t})\), hence are negligible. For \(u\ge2\) the denominator remains comparable to \(u^{2a}\), its relative derivative is \(O(\epsilon(1+\log u))\), and the absolute differentiated density is at most \(C\epsilon (1+\log u)u^{-b}\). These estimates show that the nonresonant integral and both its derivatives are \(o(\epsilon t^{-m})\) for any fixed \(m\).

Finally on \(u\le1/2\), the derivative of the coefficient \(\sin(\nu\phi)/\pi\) is \(-\nu\epsilon(1+O(\epsilon^2))\), uniformly for \(0\le\nu\le1\) including the exact zero case. Differentiating \(u^{r+ia}/D\) gives a bound \(C\epsilon u^i(1+|\log u|)\); its integral is \(O(\epsilon(1+\log t)t^{-i-1})\). Thus the \(L\)-derivative of the small-\(u\) cut is
\(-\epsilon[(1-k)/t+k/t^2](1+O(1/t))\). Its \(t\)-derivative is bounded by \(C\epsilon[(1-k)/t^2+k/t^3]\) by inserting one factor \(u\). All differentiations are justified for positive \(\epsilon,t\) by local integrable power/log bounds and exponential tail domination.

At the first root, (2) implies \(e^{-t}=\epsilon[(1-k)/t+k/t^2](1+O(1/L))\). Combining the differentiated pole, resonance, and nonresonant/small-cut estimates gives
\[
F_L=e^{-t}(1+O(1/L)),\qquad
F_t=-e^{-t}(1+O(1/L)).
\]
The implicit derivative \(-F_L/F_t\) proves the uniform derivative statement, and \(dL/da=-1/(a-1)\) yields the second formula. In particular every fixed ray has a strictly decreasing first time root on some common interval \(1<a<1+\epsilon_0\).
