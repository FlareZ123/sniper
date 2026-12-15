# Wronskian lobe bound in the sign-changing cut region

Agent 69, 2026-12-15. **Author-level analytic companion theorem; independent review and external-priority search pending.** No original-problem count. This addresses an explicit gap left by the positive-cut phase-ordering theorem: the region \(\alpha<\beta<2\), where the Hankel cut changes sign exactly once.

## Theorem

Fix \(1<\alpha<2\) and \(\alpha<\beta<2\). Put
\[
\theta=\pi/\alpha,\quad \lambda=-\cos\theta>0,\quad
\omega=\sin\theta>0,\quad \phi=(1-\beta)\theta,
\]
and
\[
P(u)=1+2\cos(\pi\alpha)u^\alpha+u^{2\alpha},\qquad
\rho(u)=\frac{u^{\alpha-\beta}
 [\sin(\pi(\beta-\alpha))+\sin(\pi\beta)u^\alpha]}
 {\pi P(u)}.
\]
Let
\[
u_0=\left(\frac{\sin(\pi(\beta-\alpha))}
 {-\sin(\pi\beta)}\right)^{1/\alpha}>0.
\]
The pole-cut identity is
\[
F(t):=t^{\beta-1}E_{\alpha,\beta}(-t^\alpha)
=\frac2\alpha e^{-\lambda t}\cos(\omega t+\phi)
 +\int_0^\infty e^{-ut}\rho(u)\,du. \tag{1}
\]
Define
\[
G(t)=\frac\alpha2e^{\lambda t}F(t),\quad
c(t)=\cos(\omega t+\phi),\quad H(t)=G(t)-c(t).
\]
Then the following hold.

1. The cut density has exactly one sign change: \(\rho(u)>0\) for \(0<u<u_0\) and \(\rho(u)<0\) for \(u>u_0\). The exponentially tilted cut \(e^{(u_0-\lambda)t}H(t)\) is strictly increasing on \(t>0\). In particular \(H\) has at most one positive zero.
2. With \(Q(t)=G''(t)+\omega^2G(t)\), the function \(e^{(u_0-\lambda)t}Q(t)\) is strictly increasing on \(t>0\). Consequently \(Q\) has at most one positive zero, and if it has one then it changes sign from negative to positive.
3. On every connected component \(I\) of \(\{t>0:c(t)\ne0\}\) which does not contain the (possible) zero of \(Q\), \(F\) has at most two distinct zeros. On the unique component containing a zero of \(Q\), if such a component exists, \(F\) has at most three distinct zeros. At most one zero of \(F\) can occur at a node \(c(t)=0\).

Thus, apart from at most one exceptional pole half-wave, the signed-cut region has at most two real zeros per cosine half-wave, and there is at most one additional node zero. This is a lobe-wise bound, not a complete formula for the number or locations of occupied lobes.

## Proof

Since \(\alpha<\beta<2\), both \(\sin(\pi(\beta-\alpha))\) and \(-\sin(\pi\beta)\) are positive. Also
\[
P(u)=(u^\alpha+\cos(\pi\alpha))^2+\sin^2(\pi\alpha)>0.
\]
The numerator of \(\rho\) is a positive constant minus a positive constant times \(u^\alpha\), so its unique zero is \(u_0\), with the asserted signs. Near zero \(\rho(u)=O(u^{\alpha-\beta})\), whose exponent is greater than \(-1\); at infinity \(\rho(u)=O(u^{-\beta})\). Thus the cut integral in (1) converges for \(t\ge0\), and all its positive-time derivatives converge absolutely.

Write \(W(u)=u^2-2\lambda u+1\). Since \(\lambda^2+\omega^2=1\),
\[
W(u)=(u-\lambda)^2+\omega^2>0. \tag{2}
\]
Differentiating (1) under the integral gives
\[
Q(t)=\frac\alpha2\int_0^\infty
 e^{(\lambda-u)t}W(u)\rho(u)\,du. \tag{3}
\]
Consequently
\[
Q'(t)+(u_0-\lambda)Q(t)
=\frac\alpha2\int_0^\infty
 e^{(\lambda-u)t}(u_0-u)W(u)\rho(u)\,du>0. \tag{4}
\]
The integrand is strictly positive on both intervals \((0,u_0)\) and \((u_0,\infty)\), by the matching sign changes of \(u_0-u\) and \(\rho(u)\). Equation (4) says that \(e^{(u_0-\lambda)t}Q(t)\) has strictly positive derivative. It is therefore strictly increasing and has at most one zero; any zero is a strict negative-to-positive crossing.

Likewise,
\[
\frac{d}{dt}\left(e^{(u_0-\lambda)t}H(t)\right)
=\frac\alpha2\int_0^\infty
 e^{(u_0-u)t}(u_0-u)\rho(u)\,du>0. \tag{5}
\]
Hence the tilted cut \(H\) has at most one zero. At a cosine node \(c(t)=0\), \(G(t)=H(t)\); since \(G\) and \(F\) have the same positive-time zeros, (5) proves the node-zero assertion.

It remains to count zeros inside a cosine cell \(I\), where \(c\) has constant nonzero sign. Set
\[
R(t)=G(t)/c(t),\qquad
\mathcal W(t)=c(t)G'(t)-c'(t)G(t).
\]
Because \(c''+\omega^2c=0\) and \(G''+\omega^2G=Q\),
\[
R'(t)=\frac{\mathcal W(t)}{c(t)^2},\qquad
\mathcal W'(t)=c(t)Q(t). \tag{6}
\]
If \(I\) does not contain a zero of \(Q\), then \(Q\) has constant strict sign on \(I\), so \(\mathcal W'\) has constant strict sign. Thus \(\mathcal W\) has at most one zero, \(R'\) has at most one zero, and Rolle's theorem implies that \(R\), hence \(G\) and \(F\), has at most two distinct zeros in \(I\).

If \(I\) contains the unique zero of \(Q\), then \(Q\) changes from negative to positive there. Since \(c\) has constant sign on \(I\), \(\mathcal W'\) changes sign exactly once. Therefore \(\mathcal W\) is strictly monotone on each side of that point and has at most two zeros on \(I\). By (6), \(R'\) has at most two zeros, so Rolle's theorem gives at most three distinct zeros of \(R\) on \(I\). This proves the exceptional-cell bound and completes the proof. \(\square\)



## Eventual positivity and finiteness of the zero set

Put \(\eta=\alpha+1-\beta\in(0,1)\). At the origin,
\[
\rho(u)\sim \frac{\sin(\pi(\beta-\alpha))}{\pi}u^{\eta-1}.
\]
The positive part of the cut therefore satisfies Watson's lemma, while the negative part is supported on \([u_0,\infty)\) and is \(O(e^{-u_0t})\). More explicitly,
\[
\int_0^\infty e^{-ut}\rho(u)\,du
\sim \frac{\sin(\pi(\beta-\alpha))}{\pi}\Gamma(\eta)t^{-\eta}.
\]
Consequently
\[
H(t)\sim \frac{\alpha\sin(\pi(\beta-\alpha))\Gamma(\eta)}{2\pi}
 e^{\lambda t}t^{-\eta}\longrightarrow+\infty.
\]
Since \(|c(t)|\le1\), \(G(t)=c(t)+H(t)>0\) for all sufficiently large \(t\). Thus \(F\) is eventually positive and has only finitely many positive real zeros (it is real analytic and positive near the origin). This finiteness conclusion is independent of the lobe-wise bound above.



## Exact classification of all sufficiently late cosine cells

The same endpoint expansion gives, with \(\eta=\alpha+1-\beta\),
\[
H(t)\sim C_{\alpha,\beta}e^{\lambda t}t^{-\eta},\qquad
Q(t)\sim C_{\alpha,\beta}e^{\lambda t}t^{-\eta},\qquad
C_{\alpha,\beta}=\frac{\alpha\sin(\pi(\beta-\alpha))\Gamma(\eta)}{2\pi}>0.
\]
Indeed, \(W(0)=1\), so both cut integrands have the same leading term at zero; their negative parts start at \(u_0>0\) and are exponentially small. Thus there is \(T=T(\alpha,\beta)\) such that \(H(t),Q(t)>0\) for all \(t\ge T\).

Let \(\tau_k=(\pi/2-\phi+k\pi)/\omega\) be the positive cosine nodes. Consider any full cell \(I=(\tau_k,\tau_{k+1})\) with \(\tau_k\ge T\). If \(c>0\) on \(I\), then \(G=c+H>0\), so there are no zeros. If \(c<0\), the Wronskian \(\mathcal W=cG'-c'G\) satisfies \(\mathcal W'=cQ<0\). At the left and right nodes, respectively, \(c'=-\omega\) and \(c'=+\omega\), hence
\[
\mathcal W(\tau_k)=\omega H(\tau_k)>0,\qquad
\mathcal W(\tau_{k+1})=-\omega H(\tau_{k+1})<0.
\]
Therefore \(\mathcal W\) has exactly one zero in \(I\). The quotient \(R=G/c\) increases then decreases, has a unique strict maximum \(M_k\), and tends to \(-\infty\) at both cell endpoints. Consequently the cell contains exactly zero, one double, or two simple zeros according as \(M_k<0\), \(M_k=0\), or \(M_k>0\). In particular, all sufficiently late zeros occur in negative-cosine cells and occur as a double zero at a lobe threshold or as a pair of simple zeros. The remaining unresolved task is to determine the signs and beta-dependence of the scalar lobe maxima \(M_k(\alpha,\beta)\).



## Beta monotonicity of sufficiently late lobe thresholds

The tail-lobe minima also have a one-sided parameter monotonicity. Fix \(\alpha\in(1,2)\) and a compact interval \(K\Subset(\alpha,2)\). Write
\[
\eta=\alpha+1-\beta,\qquad c_0(\beta)=\frac{\sin(\pi(\beta-\alpha))}{\pi}>0.
\]
The near-origin cut expansion and its \(\beta\)-derivative are uniform on \(K\):
\[
\rho(u;\beta)=c_0(\beta)u^{\eta-1}+O_K(u^{\eta+\alpha-1}),
\]
\[
\partial_\beta\rho(u;\beta)=c_0(\beta)u^{\eta-1}(-\log u)+O_K(u^{\eta-1})+O_K(u^{\eta+\alpha-1}|\log u|).
\]
The cut remainder away from zero is uniformly exponentially small in the Laplace integral, since \(u_0(\beta)\) has a positive minimum on \(K\). Differentiated Watson asymptotics therefore give, uniformly for \(\beta\in K\),
\[
\partial_\beta H(t;\beta)=\frac{\alpha}{2}e^{\lambda t}\Gamma(\eta)t^{-\eta}
\big(c_0(\beta)\log t+O_K(1)\big)>0,
\]
\[
\partial_t H(t;\beta)=\frac{\alpha}{2}e^{\lambda t}\Gamma(\eta)t^{-\eta}
\big(\lambda c_0(\beta)+O_K(t^{-1})\big)>0
\]
for all sufficiently large \(t\), uniformly on \(K\).

Use phase rather than time to identify the same lobe as \(\beta\) varies: for \(x\in J_n=(\pi/2+2\pi n,3\pi/2+2\pi n)\), put
\[
t(x,\beta)=\frac{x+(\beta-1)\theta}{\omega},\qquad
m_n(\beta)=\min_{x\in J_n}\frac{H(t(x,\beta);\beta)}{-\cos x}.
\]
For all sufficiently large \(n\), uniformly on \(K\), the preceding tail theorem gives a unique nondegenerate minimizer \(x_n(\beta)\). The envelope theorem and \(\partial_\beta t=\theta/\omega\) yield
\[
m_n'(\beta)=\frac{\partial_\beta H(t_n,\beta)+(\theta/\omega)\partial_t H(t_n,\beta)}{-\cos x_n}>0.
\]
Thus, on every compact \(K\Subset(\alpha,2)\), all sufficiently late lobe thresholds are strictly increasing in \(\beta\). Their occupancy can disappear at most once as \(\beta\) increases and cannot reappear in a later parameter value. This does not yet control the finitely many early lobes or establish global monotonicity of the complete zero count.

## Reproducibility and scope

The analytic proof uses the pole-cut identity and signed-cut Q-equation already recorded in the CDH dossier; the new step is the integrating-factor monotonicity (4) and the Wronskian quotient argument (6). The diagnostic sims/verify_signed_cut_oscillation_agent69.py checks the identities at the exact rational pair \((\alpha,\beta)=(3/2,7/4)\), where \(u_0=1\), but is not used in the proof. Its local 80-decimal quadrature confirms the positive integrating-factor derivatives at seven positive times. Lean file formal/PhaseSignedCut69.lean kernel-checks the exact rational identities for W(u)>0 and both signed-cut integrand branches; it does not formalize differentiation under the integral or the Wronskian/Rolle argument.

The result does not yet order the lobe thresholds as beta varies in \(\alpha<\beta<2\), determine which lobes are occupied, or prove that every occupied lobe has exactly two roots. It does reduce the unresolved global zero-count problem to at most one exceptional lobe with a possible third root, plus the monotonicity/occupancy of the remaining two-root cells. Independent proof and priority review are requested.
