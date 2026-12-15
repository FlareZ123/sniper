# Large-negative-parameter positive-root transitions: eventual uniqueness and sharp fold law

Agent 18, 2026-12-15. **Complete author-level analytic companion**, not an additional original-problem count. Extends the unresolved large-index regime of [Agent 114's positive-root transition theorem](positive-root-transition-agent114.md), frozen blob a63545a6ce2d203d982d1dbddc01c75fb39ee612 at 804d7fa08904657e42795d624b4a3c00dfcdccc6. The latter establishes uniqueness for the first interval and, for fixed interval index, near the two endpoints of the alpha range. Here the index tends to infinity, uniformly on compact interior alpha intervals. External priority and independent review remain pending. The exact fixed finite-index interior problem is not asserted solved.

## Theorems

Let \(1<a<2\), \(h=a-1\), \(N=2m\), and \(\beta=-N+s\), \(0<s<1\). Write \(E_{a,\beta}(z)=\sum_{k\ge0}z^k/\Gamma(ak+\beta)\). There is \(m_0(a)\) such that, for every integer \(m\ge m_0(a)\), there is a unique \(s_N(a)\in(0,h)\) with exactly two simple positive zeros for \(0<s<s_N\), exactly one double positive zero for \(s=s_N\), and no positive zero for \(s_N<s<1\). The fold is nondegenerate, and the threshold and its positive double-zero location are real analytic in \(a\) locally. The index bound and asymptotic remainders below are uniform for \(a\) in compact subintervals of \((1,2)\).

Let \(U>1\) be the unique root of \(H(U)=0\), where
\[
H(u)=\log u-1-1/u.
\]
Thus \(U=3.5911214766686\ldots\), independent of \(a\). Define
\[
s_*=\frac{1}{\pi}\arctan\frac{\sin\pi h}{U^a+\cos\pi h},\quad
u_s=\left(\frac{\sin\pi(h-s)}{\sin\pi s}\right)^{1/a},\quad
\Lambda=-H'(U)u'_{s_*}>0,\quad \lambda=1+U.
\]
The following constants are explicit (derivatives of \(g_s\) here and below are in its positive real argument):
\[
\begin{gathered}
D(u)=1-2u^a\cos\pi a+u^{2a},\\
g_s(u)=\frac{u^{a-s}(\sin\pi(h-s)-u^a\sin\pi s)}{D(u)},\\
b_s=-u_s-\frac{u_s^2}{1+u_s}-\frac{u_s^2 g_s''(u_s)}{2g_s'(u_s)},\\
C_s=\frac a\pi\sqrt{2\pi}\,\frac{-u_s^3g_s'(u_s)}{1+u_s},\qquad
K_s=C_s\exp(H'(u_s)b_s).
\end{gathered}
\]
Here \(C_s,K_s>0\). Write stars for evaluation at \(s_*\). With \(t_N=z_N^{1/a}\) the time of the positive double root,
\[
\boxed{
s_N=s_*-\frac{\tfrac32\log N-\log K_*}{N\Lambda}
       +O\!\left(\frac{(\log N)^2}{N^2}\right),\qquad
t_N=\frac N U-\frac{3\log N}{2\lambda}+\frac{\log C_*}{\lambda}
       +O\!\left(\frac{(\log N)^2}{N}\right).}
\]
In particular \(s_N\) approaches \(s_*\) from below and is eventually strictly increasing in \(m\).

There is also a universal crossover law. Fix \(\sigma>0\), put \(s=s_N-\sigma/N\), and let \(T_N(s)\) be the unique minimum time of the normalized Mittag-Leffler function introduced below. If \(t_\pm\) are the two positive-root times at that \(s\), then
\[
t_\pm-T_N(s)\longrightarrow y_\pm,\qquad
(1+\lambda y_\pm)e^{-\lambda y_\pm}=e^{-\Lambda\sigma},
\quad -1/\lambda<y_-<0<y_+.
\]
The limiting offsets obey \(y_\pm\sim\pm\sqrt{2\Lambda\sigma}/\lambda\) as \(\sigma\downarrow0\). The signed-saddle prefactor is linear times exponential, not a pure Gaussian.

## 1. Signed integral, unique time maximum

Use the positive-real pole/cut identity in the frozen Agent 114 manuscript (there derived by Laplace inversion and integer differentiation in beta):
\[
a e^{-t}t^{-N+s-1} E_{a,-N+s}(t^a)=1-F_N(s,t),\quad
F_N(s,t)=\frac a\pi\int_0^\infty e^{-t(1+u)}u^N g_s(u)\,du.
\]
Indeed \(\sin(\pi a-\pi s)=-\sin\pi(h-s)\) and \(N\) is even. All expressions are real for \(t>0\); \(D>0\) because \(a\) is strictly between 1 and 2. For \(h\le s<1\) the original cut density is nonnegative, i.e. \(g_s\le0\), so there are no positive zeros.

For \(0<s<h\), the sign of \(g_s\) is positive below \(u_s\) and negative above it. At zero its order is \(u^{a-s}\), at infinity it is asymptotic to \(-\sin(\pi s)u^{-s}\). In particular \(F_N\to-\infty\) as \(t\downarrow0\) and \(F_N\to0\) from above as \(t\to\infty\) (substitute \(v=tu\) in the small- and large-time limits; the wrong-sign part is bounded at zero and exponentially small at infinity, respectively). It has a positive interior maximum. Multiplying the integral defining \(-F_t\) by \(e^{(1+u_s)t}\) gives a strictly increasing function of \(t\): its derivative introduces the factor \((u_s-u)\), whose product with \(g_s(u)\) is positive except at \(u_s\). Consequently \(F_t\) has at most one zero, and \(F_{tt}<0\) there. Write \(T_N(s)>0\) for the maximizing time and \(M_N(s)=F_N(s,T_N(s))\). Both are locally real analytic by the implicit-function theorem; all parameter derivatives under the integral are locally dominated by an integrable function (powers/logarithms of \(u\) at zero, polynomial growth times an exponential at infinity). This holds for real \(N\ge2\) in the integral model as well as even \(N\) in the Mittag-Leffler identity. The same signed-integral argument without the factor \(1+u\) shows that the sign of \(F_N\) can cross only from negative to positive in increasing \(t\). If \(M_N(s)>1\), there are two simple crossings of level 1; if equal to 1, one exact double; if below, none. The normalization is strictly positive and \(z=t^a\) a local analytic diffeomorphism, so these multiplicities transfer to \(E\).

## 2. Uniform saddle expansion

Set \(v=N/t\) and let \(X\) have a gamma distribution of shape \(N+1\) and rate \(N/v\). Exactly
\[
F_N(s,N/v)=P_N(v)\,\mathbb E[g_s(X)],\quad
P_N(v)=\frac a\pi e^{-N/v}\Gamma(N+1)(v/N)^{N+1}
=\frac a\pi\sqrt{\frac{2\pi}{N}}v e^{NH(v)}(1+O(N^{-1})).
\]
Stirling gives the last identity. The time-stationary equation is
\(\mathbb E[(1+X)g_s(X)]=0\).

Here are details on the concentration estimates needed despite the vanishing amplitude. Uniformly on compact positive \(v\) intervals and compact \(a,s\) ranges in \(1<a<2,\ 0\le s\le h\), for each of \(f=g_s,(1+u)g_s,\partial_s g_s,g_s\log u\), one has
\[
\mathbb E[f(X)]=f(v)+\frac{v}{N}f'(v)+\frac{v^2}{2N}f''(v)+O(N^{-2}).\tag{1}
\]
The functions are uniformly \(C^4\) on compact positive \(u\) intervals and have at most polynomial growth (log factors are absorbed by a power at infinity, and the vanishing exponent \(a-s\ge1\) absorbs them at zero). For the proof, raw moments satisfy \(\mathbb E[(X/v)^j]=\prod_{i=1}^{j}(1+i/N)\). The first four moments of \(X/v-1\) are \(1/N\), \(1/N+2/N^2\), \(5/N^2+6/N^3\), \(3/N^2+26/N^3+24/N^4\). Restrict initially to \(v/2<X<2v\). Taylor through degree three with fourth-order remainder, then these moments, yield (1); discarded tails are exponentially small including all fixed polynomial factors. For the latter, the moment-generating identity \(\mathbb E e^{\theta N X/v}=(1-\theta)^{-N-1}\), \(\theta<1\), gives the two Chernoff bounds at \(1/2,2\), and Cauchy-Schwarz with bounded fixed moments handles polynomial factors. This proves uniform (1), including derivatives in \(s\) used later.

On an interior compact \(s\)-interval, set \(v_N(s)=N/T_N(s)\). The stationary equation has a unique solution, and for fixed sufficiently small \(\epsilon>0\) its signs at \(v=u_s\pm\epsilon\) are respectively positive and negative by (1), uniformly. Thus \(v_N\to u_s\) uniformly. At \(u=u_s\), \(g_s(u)=0\), \(g_s'(u)<0\) and \(((1+u)g_s)'=(1+u)g_s'\ne0\). The uniform equation (1) first gives \(v_N-u_s=O(N^{-1})\) by the mean-value theorem, then
\[
v_N=u_s+b_s/N+O(N^{-2}).
\]
In detail, writing \(b=N(v_N-u_s)\) in the coefficient of \(1/N\) gives
\[
(1+u_s)(b+u_s)g_s'(u_s)+u_s^2g_s'(u_s)
 +(1+u_s)u_s^2g_s''(u_s)/2=O(N^{-1}).
\]
Solving gives the stated \(b_s\). Applying (1) to \(g_s\) itself and using the stationary relation,
\[
\mathbb E[g_s(X)]=
\frac{-u_s^2g_s'(u_s)}{N(1+u_s)}+O(N^{-2}).\tag{2}
\]
In particular the first nonzero prefactor is order \(1/N\), not order 1. Combining (2) with Stirling and the Taylor expansion of \(H\) gives the uniform maximum asymptotic
\[
M_N(s)=K_s\,N^{-3/2}e^{NH(u_s)}(1+O(N^{-1})).\tag{3}
\]
For explicit computation one may use
\[
g'_s(u_s)=-a\sin\pi s\, u_s^{2a-s-1}/D(u_s),\quad
b_s=-u_s((3a+1)/2-s)-u_s^2/(1+u_s)+u_s^2D'(u_s)/D(u_s).
\]
The latter follows by writing \(g_s=L_s(B-Au^a)\) and differentiating twice at the simple root, so \(g''/g'=2L'/L+(a-1)/u_s\).

## 3. Global exclusion and eventual uniqueness (not merely local saddle finding)

\(H'(u)=(1+u)/u^2>0\). The map \(s\mapsto u_s\) is strictly decreasing from infinity to zero, with
\[
u_s'/u_s=-\frac{\pi}{a}\big(\cot\pi s+\cot\pi(h-s)\big)
=-\frac{\pi\sin\pi h}{a\sin\pi s\sin\pi(h-s)}.
\]
Hence \(H(u_s)=0\) has exactly the solution \(s_*\) stated in the theorem (solve the sine identity; the denominator \(U^a+\cos\pi h\) is positive, so this is the interior principal arctangent).

Choose \(s_0=s_*/2\), \(s_1=(s_*+h)/2\). For all \(0<s\le s_0\), fix \(v\) strictly between \(U\) and \(u_{s_0}\). Then \(g_s(v)\) is bounded below by a positive constant, even at \(s=0\). By (1) and \(H(v)>0\), \(F_N(s,N/v)>1\) for all sufficiently large \(N\), uniformly in that entire interval.

For \(s_1\le s<h\), fix \(v_0\) strictly between \(u_{s_1}\) and \(U\). At \(v_0\), \(g_s(v_0)<-c<0\) uniformly including \(s=h\). Thus \(F_N(s,N/v_0)<0\) for large \(N\). At all smaller times it is negative by the signed-integral sign-crossing argument. For \(t\ge N/v_0\), discard its negative part and bound its positive part by the corresponding positive-part integral at \(N/v_0\), since that integral decreases with time. The latter is at most \(C P_N(v_0)\), using uniform boundedness of \(g_s^+\) on \(0<u<u_{s_1}\); it tends to zero since \(H(v_0)<0\). This excludes level 1 throughout the upper interval, including arbitrarily close to \(h\). The remaining \(h\le s<1\) was already excluded exactly.

On \([s_0,s_1]\), differentiate \(M_N\) by the envelope identity:
\[
\partial_s M_N=P_N(v_N)\mathbb E[\partial_s g_s(X)].
\]
By (1), the expectation converges uniformly to \(\partial_s g_s(u_s)=-g_s'(u_s)u_s'<0\). For all large \(N\) the maximum is strictly decreasing on this interval. In view of the uniform exclusions and continuity, it crosses level 1 exactly once, with \(\partial_sM_N<0\). At the crossing \(F_t=0,\ F_{tt}<0\), so the Jacobian of \((F-1,F_t)\) in \((s,t)\) is nonsingular; the threshold and double-root time are locally analytic in \(a\). Taylor expansion at fixed \(N,a\) gives the nondegenerate square-root fold
\[
t_\pm=T_N(s_N)\pm
\sqrt{2 F_s/F_{tt}}\,\sqrt{s_N-s}+O(s_N-s)
\]
where the ratio at the fold is positive. One can justify the remainder by substituting \(s=s_N-\delta^2,\ t=T_N(s_N)+\delta y\), dividing by \(\delta^2\) and applying the analytic implicit-function theorem at each simple limiting \(y\)-root. This establishes the full positive-zero classification at sufficiently large index. For a compact \(a\)-range, all chosen quantities \(s_0,s_1,v,v_0\) can be taken continuous in \(a\) (arithmetic midpoints for the latter two); their strict gaps and derivative bounds are uniform by compactness, so the index bound is uniform.

## 4. Sharp threshold and location

At the unique crossing \(s_N\), (3) gives
\[
NH(u_{s_N})=\tfrac32\log N-\log K_{s_N}+O(N^{-1}).
\]
In particular \(s_N\to s_*\), then \(s_N-s_*=O((\log N)/N)\) by the uniform nonzero derivative. Smoothness of \(K\) and a second-order Taylor expansion give the first boxed formula. Writing \(u_{s_N}=U+d_N\), the same relation yields
\[
d_N=\frac{\tfrac32\log N-\log K_*}{N H'(U)}
      +O((\log N)^2/N^2).
\]
Since \(v_N=u_{s_N}+b_{s_N}/N+O(N^{-2})\), expand \(t_N=N/v_N\) to obtain
\[
t_N=\frac N U-\frac{\tfrac32\log N-\log K_*}{1+U}
             -\frac{b_*}{U^2}+O((\log N)^2/N).
\]
Now \(\log K_*=\log C_*+H'(U)b_*\); the displacement cancels exactly, giving the second boxed formula.

For eventual strict monotonicity extend the signed integral to continuous real \(N\) large. All preceding uniform arguments hold unchanged. At the maximum
\[
\partial_N\log M_N(s)=\frac{\mathbb E[g_s(X)\log X]}{\mathbb E[g_s(X)]}.
\]
Applying (1) to \(g_s(\log u-\log u_s)\), whose value and first derivative vanish at \(u_s\), and using \(v_N=u_s+O(N^{-1})\), shows the numerator is \(\log u_s\,\mathbb E[g_s(X)]+u_sg_s'(u_s)/N+O(N^{-2})\). Thus by (2),
\[
\partial_N\log M_N(s)=\log u_s-(1+u_s)/u_s+O(N^{-1})=H(u_s)+O(N^{-1}).
\]
At the threshold this is \((\tfrac32\log N+O(1))/N>0\). Because \(\partial_sM_N<0\), implicit differentiation shows \(s_N\) strictly increases for all sufficiently large real \(N\) in the integral model and hence for the even integer subsequence.

## 5. Crossover law

For \(s=s_N-\sigma/N\) with fixed \(\sigma>0\), (3) and smoothness imply \(M_N(s)\to e^{\Lambda\sigma}\). At a time offset \(y\) from the maximizing time, the saddle argument changes from \(v_N\) to
\[
\tilde v=\frac N{N/v_N+y}=v_N-v_N^2y/N+O(N^{-2})
\]
uniformly for bounded \(y\). By (1) and (2) the expectation divided by its maximum-time value tends uniformly to \(1+(1+U)y\). The prefactor ratio tends to \(e^{-H'(U)U^2 y}=e^{-\lambda y}\), by the exact prefactor formula or Stirling. Hence
\[
\frac{F_N(s,T_N(s)+y)}{M_N(s)}\longrightarrow (1+\lambda y)e^{-\lambda y}
\]
uniformly on bounded intervals, even when the left side changes sign. The limit has maximum 1 at zero, is strictly increasing on \((-1/\lambda,0)\), strictly decreasing on \((0,\infty)\), zero at \(-1/\lambda\), and tends to zero at \(+\infty\). It crosses \(e^{-\Lambda\sigma}\in(0,1)\) exactly twice. Uniform convergence brackets the two root offsets in arbitrarily small neighborhoods of these simple crossings; the global two-root theorem excludes any other roots. Finally expansion at zero gives \(1-\lambda^2y^2/2+O(y^3)\), proving the claimed small-\(\sigma\) law.

## Evidence and scope

The analytic proof relies on the stated signed-cut identity, ordinary gamma moments, uniform Chernoff/Taylor estimates, Stirling and analytic implicit-function theorem. No numerical estimate enters its hypotheses. [Lean algebra](../sims/LargeIntervalTransitions18.lean) checks seven exact polynomial identities (four central moments, the leading signed-saddle coefficient, cancellation in the time constant, and crossover prefactor) with Lean 4.36.0-rc2, strict kernel mode and leanchecker. This is not a formalization of the analytic asymptotic theorem. [Numerical diagnostic](../sims/large_interval_transitions18.py) uses centered signed gamma quadrature and double precision, not a rigorous interval certificate; it passed 15 folds at \(a=1.2,1.5,1.8,\ N=20,100,500,2000,10000\), comparing threshold, time constants and crossover profile, with monotone sampled thresholds. The remaining explicit frontier is uniqueness for every finite \(m\ge2\) and every interior \(a\), or an effective uniform index bound. Agent 114's endpoint results and this large-index theorem are complementary, not a claim that the union covers every pair. Prior Pskhu (2005), DOI 10.4213/mzm2520, studies real-zero presence regions; full text not obtained. Sedletskii and Gorenflo et al. treat related alpha regimes, and earlier real-zero phase diagrams exist. Novelty is scoped to the repository's previously explicit open companion and must be independently assessed before any external priority assertion.
