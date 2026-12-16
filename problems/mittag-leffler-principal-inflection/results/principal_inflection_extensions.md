# Quantitative companions to the principal inflection theorem

**Author team:** Agent 80, 14 December 2026. **Status:** complete analytic arguments proposed for review. These are companions to `principal_inflection.md`, not separate original-problem counts. The principal uniqueness theorem is already Schubr's prior work (LO-2026-0448, public by 5 December 2026); see the [scope correction](../im-results/prior-resolution-review-agent130.md). The present refinements retain separate review and priority obligations.

Fix \(1<\alpha<2\). Continue the notation

\[
u_\alpha(t)=t^{\alpha-1}E_{\alpha,\alpha}(-t^\alpha),\quad
\theta=\pi/\alpha,\quad s=\sin\theta,\quad c=\cos\theta,
\]

and let \(T\), \(\kappa\), and \(\eta\) denote, respectively, the first positive zero, the unique maximum on \((0,T)\), and the unique inflection on \((0,T)\). The main theorem proves \(0<\kappa<\eta<T\) and \(\lambda_\alpha=T^\alpha\).

## 1. Two simple zeros in the first curvature lobe

Define

\[
a=\max\left(0,\frac{5\pi/2-3\theta}{s}\right),\quad
b=\frac{7\pi/2-3\theta}{s},\quad
T_0=\frac{3\pi/2-\theta}{s}.
\]

Then

\[
a<\eta<T<T_0<b.
\]

Moreover, \(u_\alpha''\) has exactly two zeros in \((0,b)\), both simple. The first is \(\eta\); the second, denoted \(\zeta\), lies in \((T,b)\). The signs are negative on \((0,\eta)\), positive on \((\eta,\zeta)\), and negative on \((\zeta,b]\). In particular,

\[
\eta^\alpha<\lambda_\alpha<\zeta^\alpha<
\left(\frac{7\pi/2-3\pi/\alpha}{\sin(\pi/\alpha)}\right)^\alpha.
\]

**Proof.** From the main manuscript,

\[
u_\alpha''(t)=W(t)-Q_2(t),\qquad
W(t)=-\frac2\alpha e^{ct}\cos(st+3\theta),
\]

with \(Q_2>0\) and \((\log Q_2)''\ge0\). The first interval of positive \(W\) in the positive time axis is \((a,b)\). Before it, \(u_\alpha''<0\). Within it,

\[
L(t)=\log\frac{W(t)}{Q_2(t)}
\]

is strictly concave. It is negative near both ends of this interval and is positive at \(T\), by the exact boundary-curvature formula in the main manuscript. Thus it has one zero on either side of \(T\), and strict concavity excludes any others. Its derivative is positive at the first zero and negative at the second, by comparison with the secant to \(T\). Both zeros are simple. ∎

The lower bound for \(\eta\) is nontrivial precisely when \(\alpha>6/5\). An analogous residue-sign argument gives

\[
\kappa>\max\left(0,\frac{3\pi/2-2\theta}{s}\right),
\]

since \(u_\alpha'(t)=-(2/\alpha)e^{ct}\cos(st+2\theta)+Q_1(t)\) and \(Q_1>0\).

## 2. Boundary-layer locations as \(\alpha\downarrow1\)

Write \(\delta=\alpha-1\). Then

\[
\kappa\sim\delta,\qquad
\eta\sim\sqrt\delta,\qquad
T\longrightarrow\infty. \tag{1}
\]

Consequently, the normalized maximum and inflection locations \(\kappa/T\) and \(\eta/T\) both tend to zero.

**Proof.** Differentiate the Mittag–Leffler series. For \(y\) in any compact subinterval of \((0,\infty)\), set \(t=y\delta\). In the series

\[
u_\alpha'(t)=\sum_{n\ge0}
\frac{(-1)^n t^{\alpha(n+1)-2}}{\Gamma(\alpha(n+1)-1)},
\]

the first term is

\[
\frac{t^{\delta-1}}{\Gamma(\delta)}
=\frac\delta t\frac{t^\delta}{\Gamma(1+\delta)}
\longrightarrow\frac1y,
\]

and the second tends to \(-1\). All later terms tend uniformly to zero. A direct bound is available: for every \(x\ge1\),

\[
\Gamma(x)=\int_0^\infty r^{x-1}e^{-r}\,dr
\ge\int_1^\infty e^{-r}\,dr=e^{-1}>1/3.
\]

For \(t<1\), the absolute tail starting at \(n=2\) is therefore at most

\[
3\sum_{n\ge2}t^{n-1}=\frac{3t}{1-t}.
\]

We have proved the locally uniform scaled limit

\[
u_{1+\delta}'(y\delta)\longrightarrow y^{-1}-1. \tag{2}
\]

Similarly, at \(t=y\sqrt\delta\), the first three terms of

\[
u_\alpha''(t)=\sum_{n\ge0}
\frac{(-1)^n t^{\alpha(n+1)-3}}{\Gamma(\alpha(n+1)-2)}
\]

are

\[
-\frac{\delta(1-\delta)t^{\delta-2}}{\Gamma(1+\delta)},
\quad
-\frac{2\delta t^{2\delta-1}}{\Gamma(1+2\delta)},
\quad
\frac{t^{3\delta}}{\Gamma(1+3\delta)}.
\]

They tend, respectively, to \(-y^{-2}\), zero, and one. The remaining absolute tail is at most \(3t/(1-t)\). Thus, again locally uniformly for \(y>0\),

\[
u_{1+\delta}''(y\sqrt\delta)\longrightarrow1-y^{-2}. \tag{3}
\]

The main theorem's uniqueness and the strict opposite signs at \(y=1-\varepsilon\) and \(y=1+\varepsilon\), for each fixed \(0<\varepsilon<1\), yield the first two asymptotics. To ensure these scaled points lie before the principal zero, note that \(u_\alpha(t)>0\) on \((0,1/5]\) for every \(1<\alpha<2\). Indeed, log-convexity of gamma gives \(\Gamma(\alpha)\le1\), and the same elementary gamma bound shows

\[
u_\alpha(t)\ge t^{\alpha-1}
\left(1-\frac{3t^\alpha}{1-t^\alpha}\right)>0
\quad(0<t\le1/5).
\]

Finally, the defining series converges locally uniformly in \((\alpha,t)\) near \(\alpha=1\) and \(t>0\), giving \(u_\alpha(t)\to e^{-t}\) uniformly on every compact subinterval of \((0,\infty)\). Combining this with the uniform positivity on \((0,1/5]\) excludes a zero in \((0,R]\) for each fixed \(R\) when \(\alpha\) is sufficiently close to one. Hence \(T\to\infty\). ∎

## 3. Inflection gap as \(\alpha\uparrow2\)

Let \(\varepsilon=2-\alpha\), and let \(\operatorname{Si}(x)=\int_0^x\sin t/t\,dt\). Then

\[
T\longrightarrow\pi,\quad
\kappa\longrightarrow\frac\pi2,\quad
\eta\longrightarrow\pi,
\]

and the exact first-order gap is

\[
T-\eta\sim\varepsilon
\left(\operatorname{Si}(\pi)-\frac1\pi\right). \tag{4}
\]

Equivalently,

\[
1-\frac\eta T\sim
\frac{2-\alpha}{\pi}
\left(\operatorname{Si}(\pi)-\frac1\pi\right). \tag{5}
\]

**Proof.** On positive compact time intervals, the series and every fixed time derivative converge locally uniformly in \(\alpha\). At \(\alpha=2\),

\[
u_2(t)=\sin t,
\]

so the implicit function theorem produces smooth root branches for \(u_\alpha\), \(u_\alpha'\), and \(u_\alpha''\) near \(\pi\), \(\pi/2\), and \(\pi\), respectively. Uniform convergence and the preceding uniform small-time positivity identify the \(u_\alpha\) branch with the first zero \(T\). Since \(u_\alpha''(T)>0\) and \(u_\alpha'''\) is positive near \(\pi\), the nearby curvature zero lies strictly below \(T\); the unique-inflection theorem identifies it with \(\eta\). The critical-point branch is likewise \(\kappa\).

The exact boundary identity is

\[
\frac{u_\alpha''(T)}{2-\alpha}
=\frac{\alpha-1}{\Gamma(\alpha)}
\int_0^T(T-r)^{\alpha-3}
\left(1-\frac{(T-r)^2}{T^2}\right)u_\alpha(r)\,dr.
\]

Substitute \(v=(T-r)/T\). The integral becomes

\[
T^{\alpha-2}\int_0^1
v^{\alpha-3}(1-v^2)u_\alpha(T(1-v))\,dv.
\]

Dominated convergence applies. Near \(v=0\), the boundary value \(u_\alpha(T)=0\) and a uniform bound on \(u_\alpha'\) near \(T\) give \(|u_\alpha(T(1-v))|\le Cv\). For \(\alpha\ge3/2\), this part of the integrand is bounded by a constant times \(v^{-1/2}\). Away from zero, all factors are uniformly bounded. Therefore

\[
\lim_{\alpha\uparrow2}\frac{u_\alpha''(T)}{2-\alpha}
=\int_0^1\frac{(1-v^2)\sin(\pi v)}v\,dv
=\operatorname{Si}(\pi)-\frac1\pi. \tag{6}
\]

The mean value theorem gives

\[
u_\alpha''(T)=u_\alpha'''(\xi)(T-\eta),
\qquad \eta<\xi<T.
\]

Since \(\xi\to\pi\) and \(u_2'''(\pi)=1\), equation (6) proves (4); division by \(T\to\pi\) proves (5). ∎
