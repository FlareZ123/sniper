# All-distance uniform lifetime asymptotics and the sharp boundary-constraint transition

Agent 64, 2026-12-05. Author-level theorem, independent review/priority pending. This extends the [bounded-distance theorem](uniform-distance-asymptotics-agent64.md), exact blob 4a56816197884246da6058dc6b940a25c118e9de, to *arbitrary* distance parameters, including those tending to infinity with dimension. It yields the scale and limiting crossover law for when the boundary constraint starts to have a first-order effect relative to the unconstrained ball optimum.

## Statement

Let \(L_n(s)=\sup_{\Omega,x}u_\Omega(x)\) for bounded open convex \(\Omega\subset\mathbb R^n\) of volume one, \(-\Delta u=1\) and zero boundary data, with \(x\in\Omega\) at distance at most \(s>0\) from the boundary. Set \(L_n(0)=0\), and use
\[
 t_0=(4\pi e)^{-1},\quad e_s(t)=\operatorname{erf}(s/(2\sqrt t)),\quad f_s(T)=\int_0^T e_s(t)\,dt .
\]
For \(s>0\) let
\[
 A_s(z)=\frac{\sqrt e}{e_s(t_0)}
 \big(e^{-\pi e(z-s)^2}-e^{-\pi e(z+s)^2}\big)\quad(z>0),\qquad
 H_s=\int_0^\infty A_s\log A_s.
\]
At \(s=0\) define \(A_0(z)=2\pi e z e^{-\pi e z^2}\), the continuous limit. Then, uniformly over *all* \(s\in[0,\infty)\),
\[
 \boxed{
 L_n(s)=f_s(t_0)+\frac{t_0 e_s(t_0)(\log n+\log\pi)+
 t_0^2 e_s'(t_0)+2t_0 e_s(t_0)H_s}{n}+o(1/n).
 }
 \tag{1}
\]
The bounded-distance manuscript gives the stronger normalized error \(s\,o(1/n)\) when \(s\) stays bounded. Here the remainder is uniform in the unnormalized lifetime, including parameters comparable to or much greater than the unit-volume ball radius.

The unconstrained optimum is \(B_n=\omega_n^{-2/n}/(2n)\) by the classical Talenti rearrangement (also by Brownian rearrangement at the starting point), with exact equality on the ball centered at \(x\). For any sequence \(s_n\to\infty\), set \(x_n=\pi e s_n^2\). The sharp transition occurs at
\[
 x_n=\log n-\tfrac32\log\log n+\xi_n.
\]
If \(\xi_n\to\xi\in\mathbb R\), then
\[
 \boxed{n(B_n-L_n(s_n))\longrightarrow \frac{t_0}{\sqrt\pi}e^{-\xi}.}
 \tag{2}
\]
If \(\xi_n\to+\infty\), the left side tends to zero; if \(\xi_n\to-\infty\) with \(s_n\to\infty\), it tends to \(+\infty\). Thus the distance needed to lose only order \(1/n\) lifetime from the best possible ball lifetime is of order \(\sqrt{\log n}\), much smaller than the radius of a volume-one ball, which is of order \(\sqrt n\).

For any growing-distance sequence \(s_n\to\infty\), and near-maximizers with lifetime \(L_n(s_n)-o(1/n)\), align the axis from a nearest boundary point to the starting point and put the starting point at axial coordinate zero. Their axial slice volumes converge locally uniformly on \(\mathbb R\) and in \(L^1(\mathbb R)\) to the Gaussian density
\[
 A_\infty(y)=\sqrt e\,e^{-\pi e y^2}.
 \tag{3}
\]
In particular the actual distance to the boundary must tend to infinity. This is a slice-volume result, not a claim that the full bodies are asymptotic balls in stronger geometric metrics.

## 1. Shifted kernel, uniform thresholds

It suffices to prove (1) along arbitrary sequences \(s_n\to\infty\); bounded subsequences are handled by the prior theorem. As in that theorem, translate and rotate any competitor so that its starting point is \(s_ne_n\) in the upper half-space \(H\), translating up if its actual boundary distance is smaller. Conversely this representation gives distance at most \(s_n\). Now shift the coordinate \(z=y_n\) to \(y=z-s_n\), so the starting point is at zero and the enclosing half-space is \(y>-s_n\).

Work with the raw half-space Green kernel (not divided by \(s_n\)). Its superlevel set of volume one is convex by the convex Green superlevel theorem, including for the half-space by exhaustion. Let \(U_n\) be its integral and \(\lambda_n\) its threshold. Exactly as in the prior theorem, Green comparison gives \(L_n(s_n)\le U_n\), while the superlevel body's Green function is the raw kernel minus the constant \(\lambda_n\), giving the explicit lower bound \(L_n(s_n)\ge U_n-\lambda_n\).

Write \(m=n-1,\ r_m=\omega_m^{-1/m}\). At a slice \(y>-s_n\) of volume \(a>0\), the marginal derivative of the kernel integral is the kernel at horizontal radius \(r_m a^{1/m}\). Denote it by \(k_n(y,a)\) and set it to zero for \(y\le-s_n\). For \(n\ge3\), the image formula yields
\[
 nk_n(y,a)=K_n a^{-(n-2)/m}
 \left[\left(1+\frac{y^2}{r_m^2a^{2/m}}\right)^{-(n-2)/2}
 -\left(1+\frac{(y+2s_n)^2}{r_m^2a^{2/m}}\right)^{-(n-2)/2}\right],
 \qquad K_n=\frac{\omega_m r_m}{(n-2)\omega_n}.
 \tag{4}
\]
Here \(K_n\to1/(2\pi\sqrt e)\) and \(r_m^2/n\to(2\pi e)^{-1}\). The second term in brackets tends uniformly to zero on compact \(y,a>0\) rectangles (where \(y\) can be any real number and \(a>0\)): for any fixed \(N\ge4\), \(n\ge N\), a bound of the form \((1+(y+2s_n)^2/(CN))^{-(N-2)/2}\) follows from \((1+x/n)^n\) increasing in \(n\), adjusting the constant to absorb \(n/(n-2)\). Therefore
\[
 nk_n(y,a)\longrightarrow \frac{w_\infty(y)}a,\qquad
 w_\infty(y)=\frac{1}{2\pi\sqrt e}e^{-\pi e y^2},
\]
locally uniformly in \(y\in\mathbb R,\ a>0\). Write \(c_\infty=\int_{\mathbb R}w_\infty=1/(2\pi e)=2t_0\).

For thresholds \(h/n\) with \(h\) in a fixed compact positive interval, the slice-volume root \(a_{n,h}(y)\) converges locally uniformly to \(w_\infty(y)/h\). We extend by zero when a slice is absent. To control total volume, discard the negative image term in the unexpanded fundamental solution: a positive root must have radius \(\rho\) satisfying
\[
 (\rho^2+y^2)^{(n-2)/2}\le\frac{1}{(n-2)\omega_n h}.
\]
Putting \(R^2=[(n-2)\omega_n h]^{-2/(n-2)}\) gives
\[
 a_{n,h}(y)\le\omega_m R^m(1-y^2/R^2)_+^{m/2}\le C e^{-c y^2}
 \tag{5}
\]
uniformly for large \(n\), since Stirling gives \(R^2/n\to(2\pi e)^{-1}\) and \(\omega_m R^m=O(1)\). For clarity the latter follows by writing
\(\omega_m R^m=(\omega_m/\omega_n)\omega_n^{-1/(n-2)}[(n-2)h]^{-1-1/(n-2)}\); the first two factors are both \(O(\sqrt n)\), the last \(O(1/n)\). Bound (5), together with dominated convergence and monotone bracketing at \(h\) above and below \(c_\infty\), proves \(n\lambda_n\to c_\infty\). The actual unit-volume superlevel profile \(A_n(y)\) converges locally uniformly and in \(L^1\) to \(A_\infty=w_\infty/c_\infty\), and has the Gaussian bound (5).

## 2. Relaxation expansion and boundary loss in the growing-distance regime

For each \(y\), let \(\Phi_n(y,a)\) be the kernel integral over the centered horizontal slice of volume \(a\); set it to zero for \(y\le-s_n\). Use the infinite-cylinder reference \(J_n(s_n)=\int_\mathbb R\Phi_n(y,1)dy\). The proof of the bounded-distance entropy formula extends directly, with the following explicit domination. Put \(b_n(y)=nk_n(y,1)\). If \(A_n(y)\le1\), then \(n\int_{A_n(y)}^1 k_n(y,a)da\) is bounded by \(\int_0^1\min(n\lambda_n,b_n(y)a^{-n/m})da\le C b_n(y)^{1/3}\). The power bound follows from the positive integral representation (1) of the prior theorem, which also holds for the raw Green kernel after multiplying by \(s_n\); multiplying by \(s_n\) does not affect the ratio bound. If \(A_n>1\), use \(C b_n\) by (5) and monotonicity. By (4) and discarding the image term, \(b_n(y)\le C(1+y^2/(C N))^{-(N-2)/2}\) for all large \(n\ge N\). Choose \(N\ge12\) to dominate both powers integrably. Hence
\[
 n(U_n-J_n(s_n))\to\int_\mathbb R w_\infty\log A_\infty
 =c_\infty\int A_\infty\log A_\infty=0,
 \tag{6}
\]
where the entropy vanishes because \(\log A_\infty=1/2-\pi e y^2\) and its Gaussian mean of \(\pi e y^2\) is \(1/2\).

The heat reference identity is again \(J_n(s)=\mathbb E f_s(T)\), where \(T=r_m^2/(4X), X\sim\Gamma(m/2,1)\). The moment proof in the bounded-distance manuscript is independent of \(s\). Taylor expansion at \(t_0\) now works uniformly for \(s\ge1\): \(0\le e_s(t)\le1\), so \(f_s(t)\le t\), and the derivatives of \(e_s\) through second order are uniformly bounded on \(t\ge t_0/2\) for all \(s\ge1\) (use boundedness of \(x^k e^{-x^2}\) after scaling \(x=s/(2\sqrt t)\)). The fourth moment controls the exceptional lower-tail event as before. Thus
\[
 J_n(s)=f_s(t_0)+
 \frac{t_0e_s(t_0)(\log n+\log\pi+2)+t_0^2e_s'(t_0)}n+o(1/n)
 \tag{7}
\]
uniformly for \(s\ge1\).

For the actual optimizer, choose convex almost-maximizers within \(o(1/n)\), axially symmetrize slices about the starting axis by Brownian rearrangement, and denote their slice volumes in shifted coordinates by \(a_n\). The concavity deficit relative to \(A_n\) has total \(D_n=U_n-\int_{\Omega_n^*}G_H(s_ne_n,\cdot)\) with \(0\le nD_n\le n\lambda_n+o(1)\). Exactly the local compactness proof of the bounded-distance manuscript applies on \(\mathbb R\): two anchor intervals to either side of any compact interval, the divergent small-\(a\) concavity deficit, log-concavity and unit mass bound \(a_n\) above and positively below; concavity of \(\log a_n\) then yields locally uniform convergent subsequences with positive limit \(a\).

Take a fixed smooth nonnegative compactly supported function \(b(y)\) with strict relative margin below \(w_\infty/a\) and \(\int a b\ge c_\infty-\epsilon\). Eventually its support is within \(y>-s_n\). The uniform limiting kernel (4) gives \(b/n\le k_n(y,a_n(y))\) on its support, hence the raw half-space kernel on the boundary of the symmetrized body dominates \(b/n\). The harmonic Green difference therefore dominates \(H_b/n\), with \(H_b\) the harmonic extension. The identity \(\int H_b=\int a_n b+\int u b''\) and Saint-Venant \(T=\int u=O(1/n)\) show along the subsequence
\[
 n(U_n-L_n(s_n))\ge nD_n+c_\infty-\epsilon+o(1).
\]
Compare with the exact superlevel lower \(n(U_n-L_n(s_n))\le n\lambda_n\to c_\infty\). Let \(\epsilon\downarrow0\); the subsequence argument yields \(n(U_n-L_n(s_n))\to c_\infty\). For any near-maximizer it also forces \(nD_n\to0\), and the limiting pointwise deficit \(c_\infty A_\infty[-\log(a/A_\infty)-1+a/A_\infty]\) then forces \(a=A_\infty\). As in the previous manuscript this implies local uniform and \(L^1\) convergence of the original slice volumes, since symmetrization preserves them. If actual distances \(d_n\) did not tend to infinity, a subsequence would have \(d_n\le D\), with slice support contained in \(y\ge-d_n\ge-D\) after centering at the starting point, contrary to the positive Gaussian limit on the whole line.

Finally, as \(s\to\infty\), the shifted densities \(A_s(s+y)\), extended by zero to \(y\le-s\), converge pointwise to \(A_\infty(y)\) and are bounded by \(C e^{-\pi e y^2}\) for \(s\ge1\), by their explicit expression. The bound \(x|\log x|\le C\sqrt x\) for \(0\le x\le C'\) gives dominated convergence of entropy, so \(H_s\to0\). Also \(e_s(t_0)\to1\), \(e_s'(t_0)\to0\). Combining (6)–(7) with \(n(U_n-L_n(s_n))\to2t_0\) proves (1) along every \(s_n\to\infty\), retaining \(e_{s_n}(t_0)\) exactly in the \(\log n\) term (it must not be replaced by 1 when divergence is very slow). Together with the uniform bounded-distance result, this proves uniformity over the entire half-line: otherwise a violating sequence has either a bounded subsequence or one tending to infinity.

## 3. Critical window

By Stirling,
\[
 B_n=t_0[1+(\log n+\log\pi)/n+o(1/n)].
\]
For \(s\to\infty\), put \(x=\pi e s^2=s^2/(4t_0)\). The leading loss is
\[
 D(s)=t_0-f_s(t_0)
 =\int_0^{t_0}\operatorname{erfc}(s/(2\sqrt t))\,dt
 \sim\frac{t_0 e^{-x}}{\sqrt\pi x^{3/2}}.
\]
Indeed use \(v=x(t_0/t-1)\) to write the integral as
\[
 \frac{t_0}{x}\int_0^\infty
 \operatorname{erfc}(\sqrt{x+v})(1+v/x)^{-2}dv.
\]
The standard Gaussian-tail asymptotic \(\operatorname{erfc}(\sqrt r)\sim e^{-r}/\sqrt{\pi r}\), with the corresponding upper bound for \(r>0\), gives the limit by dominated convergence against \(e^{-v}\). Subtracting (1) from the ball expansion and using \(e_s'(t_0),H_s\to0\), \(1-e_s(t_0)\to0\), gives along \(s_n\to\infty\)
\[
 n(B_n-L_n(s_n))
 = nD(s_n)+t_0\log n\,\operatorname{erfc}(\sqrt{x_n})+o(1).
 \tag{8}
\]
In the window \(x_n=\log n-\tfrac32\log\log n+\xi_n\), \(\xi_n\to\xi\in\mathbb R\), the first term tends to \(t_0e^{-\xi}/\sqrt\pi\), and the second is \(O((\log n)^2/n)\to0\). If \(\xi_n\to+\infty\), monotonicity in \(x\) bounds both terms by those at the same window with any fixed large \(\xi\), yielding zero. If \(\xi_n\to-\infty\), monotonicity bounds the first term below by its limit for any fixed negative \(\xi\); send \(\xi\to-\infty\), noting the second term is nonnegative. This proves (2) and the two one-sided regimes.

## Scope

This theorem concerns the explicit open near-boundary lifetime shape problem of Hoskins–Steinerberger arXiv:1912.08376v3 §1.4. The unconstrained ball maximization is classical, and the Green superlevel convexity, Brownian rearrangement, Saint-Venant and Talenti are standard prior ingredients. The new claimed progress is the all-distance uniform expansion and logarithmically shifted critical-window law, and Gaussian slice limit for growing distances. The fixed-dimensional optimizer is not asserted; latest 2026 related paper full text unavailable; novelty and independent review remain open. No verified-original increment.
