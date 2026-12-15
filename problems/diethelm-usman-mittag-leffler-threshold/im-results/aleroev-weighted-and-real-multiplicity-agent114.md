# Exact fractional spectral multiplicities on admissible domains; all-real zero multiplicity bounds

Agent 114, 2026-12-15. New complete companion theorems, author-level; independent review and external priority not yet established. No new original-problem count. The two Aleroev–Li original assertions are independently accepted in [the separate review](aleroev-multiplicity-review-agent114.md). Here the three-parameter operator, its full admissible Lp range, all-order convolution criterion, universal compact shift realization, and real-zero multiplicity bounds are proved.

## 1. Exact three-parameter spectral theorem, including complex parameters

Let \(\alpha,\gamma,\eta\in\mathbf C\) satisfy
\[
 a=\Re\alpha>0,\quad g=\Re\gamma>0,\quad d=\Re(\alpha-\eta)>0,\quad b=\Re(\gamma-\eta)>0.
\]
Define \(I^\sigma f(x)=\Gamma(\sigma)^{-1}\int_0^x(x-y)^{\sigma-1}f(y)dy\) for \(\Re\sigma>0\), with powers on positive real arguments. Consider the weighted Banach space
\[
 X_\gamma=\{f(x)=x^{\gamma-1}h(x):h\in C[0,1;\mathbf C]\},\quad \|f\|_{X_\gamma}=\|h\|_\infty.
\]
On it put \(T=I^\alpha,\ u(x)=x^{\gamma-1}\), and
\[
 \ell(f)=\frac{\Gamma(\gamma-\eta)}{\Gamma(\gamma)}(I^{\alpha-\eta}f)(1),\qquad A=T-u\otimes\ell.
\]
**Theorem 1.** The operator \(A\) is compact. Its nonzero eigenvalues \(\mu\) are precisely the reciprocals of nonzero zeros of \(E_{\alpha,\gamma-\eta}(z)\), with geometric multiplicity one and exact algebraic multiplicity equal to the order of the zero. The same holds for any admissible \(L^p\) realization specified below. In particular this extends the exact equality beyond the two source operators of ERA 34(2) 813–820, to the broader three-parameter family (2.1),(2.2) in Aleroev–Li, [*Simplicity criteria for zeros of Mittag–Leffler functions*, DOI 10.1080/10652469.2025.2610813](https://doi.org/10.1080/10652469.2025.2610813). The available source theorem addresses multiplicity one. Our sign convention here is that of the broader article, \(T-u\otimes\ell\); negating \(A\) gives the ERA convention for \(\eta=0,\gamma=2\) or \(\gamma=\alpha\).

Proof: In weighted coordinates the operator \(I^\sigma\) acts as
\[
 h\mapsto \frac{x^\sigma}{\Gamma(\sigma)}
   \int_0^1(1-s)^{\sigma-1}s^{\gamma-1}h(xs)\,ds,
\]
with value zero at \(x=0\). The beta weight is absolutely integrable; dominated convergence and the bound \(C x^{\Re\sigma}\|h\|_\infty\) give continuity including the origin. Endpoint evaluation defining \(\ell\) is bounded by the same beta integral. For compactness of \(T\), its kernel in the \(h\) coordinates for \(x>0\) is
\[
 K_x(y)=\Gamma(\alpha)^{-1}x^{1-\gamma}(x-y)^{\alpha-1}y^{\gamma-1}\mathbf1_{0<y<x}.
\]
For \(x\) near any \(x_0>0\), split the integration into small neighborhoods of 0 and \(x_0\) and the complement. The first contribution is uniformly \(O(\epsilon^g)\), the second uniformly \(O(\epsilon^a)\) when \(|x-x_0|<\epsilon\), because the other endpoint factor is bounded there. Off these neighborhoods the kernel varies uniformly continuously, with its indicator unchanged. Thus \(x\mapsto K_x\) is continuous in \(L^1(0,1)\); at 0 its norm is \(O(x^a)\). The unit ball's images are bounded and equicontinuous, so Arzelà–Ascoli proves compactness. Fubini with absolutely integrable beta kernels proves the complex-order semigroup identity. For \(n\ge1\),
\[
 \|T^n\|\le \frac{B(na,g)}{|\Gamma(n\alpha)|}\le\frac{B(a,g)}{|\Gamma(n\alpha)|}.
\]
Stirling in a fixed sector \(\Re\alpha>0\) gives \(\log|\Gamma(n\alpha)|=an\log n+O(n)\). Therefore \(T\) is quasinilpotent and the resolvent series \(R(\zeta)=\sum_{n\ge0}\zeta^{-n-1}T^n\) converges locally uniformly in operator norm for \(\zeta\ne0\). The beta formula gives
\[
 T^n u(x)=\frac{\Gamma(\gamma)}{\Gamma(n\alpha+\gamma)}x^{n\alpha+\gamma-1},
 \qquad
 \ell(T^n u)=\frac{\Gamma(\gamma-\eta)}{\Gamma((n+1)\alpha+\gamma-\eta)}.
\]
The rank-one characteristic scalar is
\[
 D(\zeta)=1+\ell(R(\zeta)u)=\Gamma(\gamma-\eta)E_{\alpha,\gamma-\eta}(1/\zeta).
\]
Gamma is nonzero here. Apply the independent trace-residue argument in the review, with the functional \(-\ell\). This proves Theorem 1. The compactness and analytic determinant argument are independent of any simplicity assumption.

## 2. Exact Lp domain condition and explicit failure outside it

Under the same parameter conditions, for \(1<p<\infty\), the displayed operator is a bounded everywhere-defined operator on \(L^p(0,1)\) **if and only if**
\[
 \Re\gamma>1-1/p,\qquad \Re(\alpha-\eta)>1/p .
\]
For \(p=1\) the conditions are \(\Re\gamma>0,\ \Re(\alpha-\eta)\ge1\); for \(p=\infty\) they are \(\Re\gamma\ge1,\ \Re(\alpha-\eta)>0\). These are the exact endpoint-power integrability conditions for \(u\in L^p\) and \(k(y)=(1-y)^{\alpha-\eta-1}/\Gamma(\alpha-\eta)\in L^{p'}\), including the obvious \(L^\infty\) cases. Hölder proves sufficiency. Necessity follows by testing on functions supported away from the endpoints: if \(u\notin L^p\), take one such function with nonzero \(\ell\); \(Tf\in L^p\) but \(u\ell(f)\notin L^p\). If the endpoint functional is unbounded, its test-function norms diverge by \(L^p\) duality (or normalized bumps with the conjugate kernel phase for \(p=1\)); a bounded Volterra term cannot cancel that. For an explicit real example, \(\alpha=\gamma=1/2,\eta=0\), the function \(f(y)=(1-y)^{-3/4}\) is in \(L^1\), but \((I^{1/2}f)(1)\) diverges. Hence the formula is not a compact operator on all of \(L^1\) for these allowed positive source parameters. The theorem on a natural weighted space avoids this endpoint problem; this does not assert anything about a differently chosen unbounded operator domain.

For every admissible \(p\), compactness of \(T\) follows by approximating the integrable truncated convolution kernel by continuous kernels in \(L^1\): Young's inequality controls operator-norm error, and continuous kernels on the compact square map a bounded \(L^p\) ball into bounded equicontinuous continuous functions. This also covers \(p=\infty\). The norm bound
\(\|T^n\|_{p\to p}\le1/(na|\Gamma(n\alpha)|)\) follows from its \(L^1\) kernel norm, proving quasinilpotence. The same beta-resolvent computation then proves Theorem 1 on each such space. The generalized eigenfunctions are explicitly identical across admissible spaces: write \(v_j\) for the Taylor coefficients of \(R(\zeta)u\) about \(\mu\). From \((\zeta I-A)v(\zeta)=uD(\zeta)\) and order \(m\) of \(D\), the first \(m\) coefficients form a length-\(m\) Jordan chain: \((A-\mu I)v_0=0\), \((A-\mu I)v_j=v_{j-1}\) for \(1\le j<m\). Since \(v_0\ne0\) they are linearly independent; their span is the entire generalized eigenspace by the trace-residue dimension theorem. The beta series identifies each coefficient as the same function in the weighted and admissible unweighted spaces.

## 3. All-order convolution criterion (not just simplicity)

For \(\Re\alpha,\Re\beta>0\), set \(F_{\alpha,\beta}(t;z)=t^{\beta-1}E_{\alpha,\beta}(zt^\alpha)\). For every integer \(n\ge0\),
\[
 \partial_z^n E_{\alpha,\beta}(z)
 =n!\,(F_{\alpha,\beta}*F_{\alpha,\alpha}^{*n})(1;z).
\]
For \(n=0\) the right side is \(F_{\alpha,\beta}(1;z)\). For \(n\ge1\) it is the integral over the simplex \(s_0+\cdots+s_n=1,s_i>0\) of
\[
 n!\,s_0^{\beta-1}E_{\alpha,\beta}(zs_0^\alpha)
 \prod_{j=1}^n s_j^{\alpha-1}E_{\alpha,\alpha}(zs_j^\alpha)\, ds_1\cdots ds_n.
\]
Local absolute uniform convergence of the defining entire series, with the integrable real-part beta weights, justifies termwise integration. The complex Dirichlet integral gives, for total index \(k\), denominator \(\Gamma(\alpha(k+n)+\beta)\). There are \(\binom{k+n}{n}\) compositions of \(k\) into \(n+1\) nonnegative indices, so the coefficient multiplied by \(n!\) equals \((k+n)!/k!\). This proves equality with the literal differentiated series, including the sign for negative real arguments. Thus a zero has exact order \(m\) iff the first \(m\) simplex integrals (including \(n=0\)) vanish and the \(m\)-th does not. This extends the \(n=1\) convolution criterion in Aleroev–Li's broader paper.

The identity also recovers the known first-zero simplicity for \(0<\beta\le\alpha\), real \(1<\alpha<2\): if \(t_0\) is the first positive time zero of \(F_{\alpha,\beta}(t;-1)\), \(F_{\alpha,\alpha}(t;-1)\) is positive for \(0<t<t_0\). Indeed for \(\beta<\alpha\) it is the fractional integral \(I^{\alpha-\beta}F_{\alpha,\beta}\), whose integrand is positive up to \(t_0\); for \(\beta=\alpha\) this is the definition. At \(z_0=-t_0^\alpha\), both factors in the \(n=1\) simplex integral are strictly positive in the interior, so \(E'_{\alpha,\beta}(z_0)>0\). This proof needs no Fredholm positivity theorem. It is a corroboration of known simplicity, not claimed novel.

## 4. A compact shift realization for arbitrary complex beta

In fact any nonzero entire function \(f_0\) has a compact rank-one perturbation of a weighted unilateral shift realizing reciprocals of its nonzero zeros with exact algebraic multiplicities. Deflate the zero at 0 (if any) and divide by the nonzero constant term, writing \(f(z)=1+\sum_{j\ge1}c_jz^j\). For \(n\ge1\) set
\[
 \rho_n=\sup_{k\ge n}|c_{k+1}|^{1/k},\qquad
 w_j=\max\{1/(j+1),\sqrt{\rho_{j+1}}\}\quad(j\ge0).
\]
Entire convergence implies \(\rho_n\to0\); the weights are positive, bounded, nonincreasing and tend to zero. The shift \(S e_j=w_j e_{j+1}\) on \(\ell^2\) is compact and quasinilpotent, since \(\|S^n\|=\prod_{j=0}^{n-1}w_j=:p_n\) and \(p_n^{1/n}\to0\). Put \(p_0=1,\ u=e_0,\ \ell(e_n)=-c_{n+1}/p_n\). For \(n\ge1\) with \(\rho_n>0\), \(p_n\ge\rho_n^{n/2}\), and hence \(|c_{n+1}|/p_n\le\rho_n^{n/2}\); if \(\rho_n=0\), that coefficient vanishes. Thus \(\ell\) is bounded by square summability. The compact operator \(S+u\otimes\ell\) has characteristic scalar
\[
 1-\ell((\zeta I-S)^{-1}u)=f(1/\zeta).
\]
The trace-residue lemma proves the assertion. For \(E_{\alpha,\beta}(z)\), \(\Re\alpha>0,\ \beta\in\mathbf C\) arbitrary, Gamma growth ensures entire convergence and eventual nonzero coefficients; deflation is therefore valid. This is a broader spectral realization, not a claim that the abstract entire-function realization is unprecedented.

## 5. Universal bound on negative-real zero multiplicities

**Theorem 2.** Fix real \(1<\alpha<2\). For every real \(\beta\), any strictly negative real zero of \(E_{\alpha,\beta}\) has order at most three. It has order at most two whenever
\[
 \sin(\pi\beta)\sin(\pi(\alpha-\beta))\le0 .
\]
In the complementary region there can be at most one triple zero; its unique possible time is the single zero of the signed-Laplace transform described below. For positive \(\beta\), the only mixed-sign regions are \(\alpha-1<\beta<1\) and \(\alpha<\beta<2\). In the former, a triple zero is a strictly downward crossing in time, in the latter a strictly upward crossing. Every first strictly negative real zero for \(\beta>0\) has order at most two; it is simple if \(\beta\le\alpha\). For \(\beta\ge\alpha+1\) there are no negative real zeros.

Proof first for \(0<\beta<\alpha+1\): let \(c=\cos(\pi/\alpha),w=\sin(\pi/\alpha)>0,\theta=\pi/\alpha\). The Laplace transform of \(F(t)=t^{\beta-1}E_{\alpha,\beta}(-t^\alpha)\) at \(s>1\) is \(s^{\alpha-\beta}/(s^\alpha+1)\). Absolute series integration is valid since \(\beta>0\); the keyhole small and large arc contributions vanish as \(O(\epsilon^{\alpha-\beta+1})\) and \(O(R^{-\beta})\). The two simple poles give
\[
 F(t)=\frac{2}{\alpha}e^{ct}\cos(wt+(1-\beta)\theta)+\int_0^\infty e^{-ut}\rho_-(u)\,du,
\quad
 \rho_-(u)=\frac{u^{\alpha-\beta}}{\pi}\frac{u^\alpha\sin\pi\beta-\sin\pi(\alpha-\beta)}
 {1+2u^\alpha\cos\pi\alpha+u^{2\alpha}}.
\]
The cut density is minus the imaginary part of the upper-bank transform divided by \(\pi\). At zero it is \(O(u^{\alpha-\beta})\), integrable; at infinity it is \(O(u^{-\beta})\), possibly not integrable without the exponential but integrable against \(1/(s+u)\). Thus the Stieltjes and inverse Laplace calculations are legitimate. For every real \(\beta\le0\), choose an integer \(N\ge1\) such that \(0<\beta+N\le1\). The literal series differentiates locally uniformly on \(t>0\) and obeys \(d^N F_{\alpha,\beta+N}(t;-1)/dt^N=F_{\alpha,\beta}(t;-1)\), by the reciprocal-Gamma recurrence, including zeros of that reciprocal. Differentiating the displayed representation yields the same formula: \((-u)^N\rho_{\beta+N,-}=\rho_{\beta,-}\) and pole phases shift by \(N\theta\). All cut derivatives are dominated on compact subsets of \(t>0\). Hence the formula holds for every real \(\beta<\alpha+1\).

Normalize \(G=(\alpha/2)e^{-ct}F\) and put
\[
 J(t)=G''(t)+w^2G(t)
   =\frac{\alpha}{2}\int_0^\infty e^{-(u+c)t}[(u+c)^2+w^2]\rho_-(u)\,du.
\]
The weight in brackets is everywhere positive. If the two sines have opposite sign or one is zero, the density has one strict sign (they cannot both be zero for \(1<\alpha<2\)); then \(J\ne0\) and no zero of \(G\) can have order at least three. Otherwise the density has a single sign change at \(u_0>0\) given by \(u_0^\alpha=\sin\pi(\alpha-\beta)/\sin\pi\beta\). The derivative
\[
 \frac{d}{dt}\big(e^{(u_0+c)t}J(t)\big)
 =\frac{\alpha}{2}e^{(u_0+c)t}
  \int_0^\infty e^{-(u+c)t}(u_0-u)[(u+c)^2+w^2]\rho_-(u)\,du
\]
is everywhere strict, with sign equal to that of \(\rho_-\) on \((0,u_0)\), since both factors flip there. Thus \(J\) has at most one zero, and it is simple with the stated orientation. In fact there is exactly one: for small \(t>0\) the tail has the sign of \(\rho_-\) on \((u_0,\infty)\), and its magnitude tends to infinity by comparison with \(u^{2-\beta}\) (here \(\beta<\alpha+1<3\) and the large-u sine is nonzero). The integral over \((0,u_0)\) stays bounded. For large \(t\) the opposite sign prevails: after removing \(e^{-ct}\), the contribution from \([u_0/4,u_0/2]\) has absolute lower bound \(C e^{-u_0t/2}\), while the opposite tail is bounded by \(C'e^{-u_0(t-1)}\) using integrability with \(e^{-u}\). By continuity \(J\) crosses once.

At a zero of \(G\) of order at least three, \(G=G'=G''=0\), hence \(J=0\) and \(G'''=J'\ne0\). Thus order is exactly three and there is at most one such root; no order four. The sign of \(G'''\) is the sign of the small-u cut. For positive \(\beta\), elementary sine signs give the two mixed bands above, with negative and positive small-u cut respectively. If \(\beta\le\alpha\), first-root simplicity was proved in Section 3. In \(\alpha<\beta<2\), a triple root would have a positive cubic leading term in time, so be negative immediately to its left; that cannot be the first zero of a function positive near zero. In the remaining constant-sign bands multiplicity is at most two.

To finish \(\beta\ge\alpha+1\), let \(r=\alpha/2\in(1/2,1)\). The pole-free slit-plane Cauchy formula gives the Stieltjes representation
\[
 \frac{z^{r-1}}{1+z^r}=\int_0^\infty\frac{p_r(u)}{z+u}\,du,\qquad
 p_r(u)=\frac{\sin\pi r}{\pi}\frac{u^{r-1}}{1+2u^r\cos\pi r+u^{2r}}>0.
\]
This follows by the same small/large arc and cut calculation; \(\int p_r=1\) by multiplying by positive \(z\) and monotone convergence as \(z\to+\infty\). Substituting \(z=s^2\) shows that the Laplace transform of \(\int\cos(t\sqrt u)p_r(u)du\) is \(s^{\alpha-1}/(1+s^\alpha)\), the same as \(E_{\alpha,1}(-t^\alpha)\). Both are continuous, with the relevant absolute Laplace integrals, so they agree. Since the density is strictly positive, for every \(t>0\) the mixture is strictly less than 1. The defining series gives \(F_{\alpha,\alpha+1}(t;-1)=1-E_{\alpha,1}(-t^\alpha)>0\). Fractional integration of this positive function proves positivity for every \(\beta>\alpha+1\) as well. This completes Theorem 2; positive real arguments for \(\beta>0\) have positive series coefficients.

## 6. Positive real arguments: at most two zeros, even for negative beta

**Theorem 3.** For real \(1<\alpha<2,\ \beta\in\mathbf R\), \(E_{\alpha,\beta}(z)\) has at most two strictly positive real zeros counted with multiplicity. It has at most one (simple) such zero if \(\sin\pi\beta\sin\pi(\alpha-\beta)\ge0\). If the product is negative, there is at most one double positive root and no triple. Thus the product signs for possible triple negative roots and double positive roots are complementary.

Proof: for \(0<\beta<\alpha+1\) use the Laplace transform \(s^{\alpha-\beta}/(s^\alpha-1)\) for \(t^{\beta-1}E_{\alpha,\beta}(t^\alpha)\) at \(s>1\). The only pole in the principal slit plane is \(s=1\) (since \(\alpha<2\)), residue \(1/\alpha\). The same keyhole computation gives the cut
\[
 \rho_+(u)=\frac{u^{\alpha-\beta}}{\pi}
  \frac{u^\alpha\sin\pi\beta+\sin\pi(\alpha-\beta)}
       {1-2u^\alpha\cos\pi\alpha+u^{2\alpha}}.
\]
As above the formula extends by integer differentiation to all real \(\beta<\alpha+1\). The normalized \(G(t)=\alpha e^{-t}t^{\beta-1}E_{\alpha,\beta}(t^\alpha)=1+\alpha\int_0^\infty e^{-(u+1)t}\rho_+(u)du\) satisfies \(G'=-\alpha\int(u+1)e^{-(u+1)t}\rho_+(u)du\). If the density has constant sign, \(G'\) never vanishes. If it changes sign once at \(u_0\), the derivative of \(e^{(u_0+1)t}G'(t)\) has strict constant sign by the same multiplier argument. Therefore \(G'\) has at most one simple zero. Rolle's theorem, counting multiplicities, implies at most two zeros of \(G\), and no higher-order zero. The remaining \(\beta\ge\alpha+1>0\) have no positive roots by the positive series. The origin is a simple zero exactly when \(\beta\) is a nonpositive integer (since \(\alpha\) is nonintegral and \(1/\Gamma(\alpha+\beta)\ne0\)); it is not included in the positive/negative counts.

For an additional exact classification, if \(\beta<0\) is not integral and \(1/\Gamma(\beta)<0\), then \(G(t)\to-\infty\) as \(t\downarrow0\) and \(G(t)\to1\) as \(t\to\infty\). Thus there is exactly one simple positive root (the total multiplicity count is at most two, and opposite endpoint signs require an odd count). If \(\beta=-2m+s,\ m\ge1,\ 0<s<1\), then \(1/\Gamma(\beta)>0\). For \(s\ge\alpha-1\) the cut \(\rho_+\) is strictly positive, so no positive roots. For \(s\downarrow0\) there are two simple positive roots: at \(\beta=-2m\) the first nonzero coefficient at \(z=0\) is \(1/\Gamma(\alpha-2m)<0\), giving a strictly negative value at some fixed small positive \(z\); continuity preserves this for nearby \(s>0\), while both ends are positive. Consequently each such interval contains at least one transition with an exact double positive root in \(0<s<\alpha-1\). To see the transition is attained at a finite time, restrict \(s\) to a compact interval inside \((0,1)\) containing a negative witness and a no-root point: the defining series gives uniform positivity for sufficiently small \(t\), and the cut integral gives \(G(t)\to1\) uniformly for large \(t\) by absolute domination with \(e^{-u}\) and the common \(e^{-t}\) factor. A boundary parameter of the open set where the minimum is negative therefore has an interior zero minimum, order exactly two by Theorem 3. Uniqueness of the transition as a function of \(s\) is not claimed.

## 7. Formalization and priority boundary

[Lean source](../sims/MittagLefflerMultiplicity114.lean), exact blob 8909c4bb0f13f9fa6f70e9732b7be1c32edfafb5, locally passed Lean 4.36.0-rc2 --trust=0 with warningAsError. The all-order convolution count is proved by the literal Pascal recurrence and exact identity \(C(n,k)n!k!=(n+k)!\), no numerical sampling; the signed-Laplace multiplier and the triple/fourth-order derivative-jet implications are field theorems. Six printed declarations, standard axioms only. [CI head](https://github.com/FlareZ123/sniper/commit/7b2d945487525b6b68368979651681d365f799a4). The integral identities, complex analysis and domain arguments are ordinary mathematical proofs, not fully Lean formalized. The 2026 Aleroev–Li broader simplicity criterion and earlier Eloe–Li operator construction are credited; the cited standard rank-one and convolution machinery are not claimed new. The general signed-cut multiplicity and two-positive-root bounds, exact domain qualifications, and higher-order criterion require independent proof review and comparison with Popov–Sedletskii/Pskhu, Gorenflo et al., and negative-parameter zero literature before any priority claim. No new count.
