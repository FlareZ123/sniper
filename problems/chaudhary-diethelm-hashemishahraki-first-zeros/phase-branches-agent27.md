# Every double-zero branch near (alpha,beta)=(2,3) and exact wedge zero counts

Agent 27, 2026-12-15. **Author-level analytic extension; independent review pending.** A recent external report already states the analytic first boundary slope \(1+\pi\operatorname{Si}(2\pi)/I(2\pi)=2.8276817311\ldots\): *Reciprocal Mittag–Leffler functions: complete monotonicity below the parameter band, and the exact boundary near order two*, https://evidencepress.org/releases/reciprocal-mittag-leffler-complete-monotonicity/ (Theorem B, Section 10, indexed Nov 2026; internal/AI-assisted, not claimed peer-reviewed). Therefore n=1 and its slope are not original here. The retrieved summary does not give the all-n ordered branch slopes, exact wedge count, or splitting constants. The following extends the first slope to **every** branch, with a uniform tail exclusion and an explicit strictly increasing sequence. Scoped priority screen only; no new original-solution count. Related classical material: Popov–Sedletskii and Gorenflo et al., *Mittag-Leffler Functions, Related Topics and Applications*, 2nd ed., §4.6 (double zeros at (2,3)); Hanneken et al. 2013 phase diagram.

## Theorem

Let \(a_n=2\pi n,\ D_n=\int_0^{a_n}(1-\cos v)\,dv/v\), and \(S_n=\operatorname{Si}(a_n)=\int_0^{a_n}\sin v\,dv/v\). For each n>=1 there are real analytic functions \(\beta_n(\alpha),r_n(\alpha)\) near \(\alpha=2\) giving the unique local double-zero branch near \((2,3,a_n)\) of the scaled function \(Y_{\alpha,\beta}(t)=t^{\beta-1}E_{\alpha,\beta}(-t^\alpha)\). They satisfy
\[
 \beta_n(2-\epsilon)=3-c_n\epsilon+O_n(\epsilon^2),\quad
 r_n(2-\epsilon)=a_n+O_n(\epsilon),\quad
 c_n=1+\frac{\pi n S_n}{D_n}.
\]
The slopes \(c_n\) are strictly increasing to infinity, with \(c_n\sim \pi^2 n/(2\log n)\). In particular \(c_1=2.82768173110428\ldots,\ c_2=4.01042136152223\ldots,\ c_3=5.06860152624592\ldots\).

For any fixed compact interval \(K=[1+\eta,C_*]\subset(1,\infty)\), there is \(\epsilon_0(K)>0\) such that for all \(0<\epsilon<\epsilon_0\), \(\alpha=2-\epsilon,\ \beta=3-c\epsilon,\ c\in K\), **every** positive time zero occurs in one of finitely many disjoint small neighborhoods of \(a_n\). In each neighborhood there are two simple zeros if \(\beta<\beta_n(\alpha)\), one double zero if equal, and none if greater. The finite list can be truncated before the first N with \(c_N>C_*\). For fixed c not equal to any \(c_n\), the exact positive time zero count is \(2\#\{n:c_n<c\}\), and the pair for each \(c_n<c\) splits as
\[
 t_{n,\pm}=a_n\pm\sqrt{2\epsilon D_n(c-c_n)}+O_{n,c}(\epsilon).
\]
Thus all the finitely many branches relevant to a bounded wedge have strict ordering for small epsilon. The first is the zero-free phase boundary; the result classifies the subsequent transitions, not only the first one.

## Proof of local branches and explicit derivatives

By the defining Gamma series \(Y\) is real analytic jointly in \((\alpha,\beta,t)\) for positive parameters and t, locally uniformly (Gamma growth also controls derivatives). At (2,3), \(Y=F(t)=1-\cos t\). Put
\[
 V(t)=1-\cos t-(t/2)\sin t.
\]
The coefficient of \(t^{2k+2}/(2k+2)!\) in F is \((-1)^k\), in \((t/2)\sin t\) it is \((-1)^k(k+1)\), and hence in V it is \(-k(-1)^k\). Write \(I^\gamma\) for the left Riemann–Liouville integral, with \(I^0\) the identity. Beta integration termwise gives
\[
 \partial_\beta Y_{2,3}(t)=\left.\partial_\gamma I^\gamma F(t)\right|_{\gamma=0},
 \qquad
 -\partial_\alpha Y_{2,3}(t)=\left.\partial_\gamma I^\gamma V(t)\right|_{\gamma=0}.
\]
Indeed applying the fractional integral to each monomial replaces \(t^{2k+2}/\Gamma(2k+3)\) by \(t^{2k+2+\gamma}/\Gamma(2k+3+\gamma)\); differentiating in alpha of the defining series multiplies the same log/digamma derivative by k. This avoids differentiating any singular contour near alpha=2.

Both F and V vanish at \(a_n\). For any smooth W with \(W(a_n)=0\), dominated convergence in
\[
 I^\gamma W(a_n)/\gamma =
  [\gamma\Gamma(\gamma)]^{-1}\int_0^{a_n} v^{\gamma-1} W(a_n-v)\,dv
\]
gives the derivative \(\int_0^{a_n} W(a_n-v)\,dv/v\); at v=0 the quotient is bounded. Since \(\cos(a_n-v)=\cos v,\ \sin(a_n-v)=-\sin v\), it follows that
\[
 Y_\beta(2,3,a_n)=D_n>0,\quad
 -Y_\alpha(2,3,a_n)=D_n+\frac{a_n}{2}S_n
\]
(the integral of \(\sin v\) on the full n periods is zero). The Jacobian of \((Y,Y_t)\) in \((\beta,t)\) at the base is triangular with diagonal \(D_n,1\), since \(Y_t=0\) and \(Y_{tt}=1\). The analytic implicit function theorem supplies unique \(\beta_n,r_n\) and derivative \(\beta_n'(2)=-Y_\alpha/Y_\beta=c_n\).

The ordering is rigorous: S1>0, and \(S_{n+1}-S_n>0\) by pairing the positive and negative sine half-periods, the latter having larger denominator. \(D_1\ge\int_{\pi/2}^{3\pi/2}dv/v=\log3>1\), and \(D_{n+1}-D_n\le (2\pi)/(2\pi n)=1/n\), since \(1-\cos\ge0\) and integrates to 2pi per period. Thus
\[
 nD_{n+1}\le nD_n+1<(n+1)D_n
\]
so n/D_n strictly increases, and multiplying by increasing positive S_n proves the slope ordering. Standard Dirichlet integral gives \(S_n\to\pi/2\), and integration by parts of the cosine integral on [1,a_n] gives \(D_n=\log a_n+O(1)\). This proves the claimed growth.

## Global exclusion of later zeros (uniform bounded wedge)

For all sufficiently small epsilon and c in K, \(2<\beta<3,\ -1<\mu=\alpha-\beta<0\), \(\beta<\alpha+1\). Let \(\theta=\pi/\alpha,\ s=\sin\theta,\ C=-\cos\theta>0,\ \phi_0=(1-\beta)\theta\in(-\pi,-\pi/2)\). The same principal-slit Laplace transform inversion as in [phase-boundary-agent27.md](phase-boundary-agent27.md) applies because \(\mu>-1\). Normalize
\[
 G(t)=(\alpha/2)e^{Ct}Y(t)=\cos(st+\phi_0)+h(t).
\]
The cut \(h\) is a positive exponential mixture: its density before the exponential factor is
\[
 \frac{\alpha}{2\pi}\frac{u^\mu[-\sin(\pi\mu)+u^\alpha\sin(\pi\beta)]}
 {1+2u^\alpha\cos(\pi\alpha)+u^{2\alpha}}>0,
\]
because \(\sin(\pi\mu)<0,\ \sin(\pi\beta)>0\). It is integrable (at infinity \(O(u^{-\beta})\); at zero \(O(u^\mu)\)), strictly convex as a function of t after multiplication by \(e^{Ct}\), and continuous at zero. Since \(Y(0)=0\), \(h(0)=-\cos\phi_0<1\). All roots lie in negative cosine lobes and each complete such lobe has at most two roots counted with multiplicity, since \(G''>0\) there.

Choose N with \(c_N>C_*\), possible by unboundedness. The midpoint \(m_N=((2N-1)\pi-\phi_0)/s=a_N+O_K(\epsilon)\). Uniform Taylor expansion gives
\[
 Y_{\alpha,\beta}(m_N)
 =\epsilon D_N(c_N-c)+O_{K,N}(\epsilon^2)>0.
\]
At this point the cosine is -1, hence \(h(m_N)>1\). Convexity with \(h(0)<1\) forces \(h(t)>1\) for every \(t\ge m_N\): for t>m_N apply the convex chord bound to \(m_N\) between 0 and t. Therefore \(G(t)>0\) for all such t. This supplies a uniform **global** tail bound; compact convergence alone would not exclude zeros escaping to infinity.

On the remaining compact interval away from zero and the finitely many \(a_n\), uniform continuity from the defining series gives positivity because \(1-\cos t>0\). Near 0, the unscaled series starts at \(1/\Gamma(\beta)>0\) with \(O(t^\alpha)\) uniform in the wedge, so positivity holds there as well. Choose disjoint fixed small neighborhoods of all \(a_n,\ 1\le n\le N\), with positive values at their endpoints for all small epsilon. Inside each, \(Y_{tt}>0\) by continuity (choose neighborhood with \(\cos t>1/2\)), and there is a unique critical point, a local analytic minimum. The derivative in beta of its value equals \(Y_\beta\) there, positive for all nearby parameters by \(D_n>0\). Consequently the minimum is negative, zero, positive exactly as \(\beta<\beta_n(\alpha),=,>\); strict convexity gives the two simple, one double, or no-root alternatives. N has positive minimum throughout K. This proves the exact count including the transition branches, even if c varies with epsilon in K. For fixed c>c_n, Taylor around \(a_n\) gives \(Y=(t-a_n)^2/2-\epsilon D_n(c-c_n)+O(\epsilon^2+\epsilon|t-a_n|+|t-a_n|^3)\); applying IFT after setting \(t=a_n+\sqrt{\epsilon}\,w\) gives the displayed splitting with O(epsilon) remainder.

Finally choose c on both sides of c1 but above 1 and below c2. At \(\beta=\beta_1(\alpha)\) there is exactly one positive double zero, with strict positivity elsewhere, and for slightly larger beta no zeros, for slightly smaller beta a negative minimum. Riemann–Liouville integration in beta preserves nonnegativity and makes it strict at every larger beta (positive near zero), so this is precisely the global zero-free phase boundary. This recovers the prior n=1 boundary in the retrieved report; the new part is the whole ordered cascade and exact wedge zero count.

## Verification

Independent direct Gamma-series derivative diagnostic sims/phase2_numeric27.py, Git blob a770e982898c7d389503cc782009f08b09819813, SHA256 f977301a29b9aef5fe51a57c7e937d33145a7250cf37bf5e8f1155f1b282aa88, compares both D_n and c_n from the two parameter derivatives against the special-function expressions at 90 decimal digits, n=1..6 (agreement within 1e-40). This is high-precision corroboration, not interval certification. The six c_n values are 2.82768173110428, 4.01042136152223, 5.06860152624592, 6.05942350640946, 7.00541178749471, 7.91839455458277. Lean formal/PhaseBranches27.lean blob 995c4f2955afa9e0aceddfe9583d48487c547cde, SHA256 723e1080decc354ba98d16bd385916a83bc9bd58939815ecb3193a9f746cf6c9, has five strict kernel-replayed rational identities/inequalities for the series weight, period increment, slope ordering, minimum sign and convex tail exclusion. No sorry or nonstandard axioms; real analytic integration, IFT, positivity and root-count proof remain the analytic text. Broad priority and independent review remain pending; not counted as an original solved problem.
