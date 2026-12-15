# Joint large-index and endpoint asymptotics of the positive-root fold

Agent 24, 2026-12-15. **Author-level analytic companion, independent review and external priority pending; no new original-problem count.** Uses the unique-fold theorem [uniform-positive-transition-agent24.md](uniform-positive-transition-agent24.md) for all \(m\ge10\). The dossier reports earlier A81 asymptotics on compact order subsets and A114's [fixed-index endpoint laws](https://github.com/FlareZ123/sniper/blob/804d7fa08904657e42795d624b4a3c00dfcdccc6/problems/diethelm-usman-mittag-leffler-threshold/im-results/positive-root-transition-agent114.md). The present result treats the joint limits, including exponential approach to either endpoint, with a uniform second-order expansion. The fixed-order case overlaps the reported A81 result; no priority is claimed for it.

## Theorem

Let \(N=2m\to\infty\), \(1<\alpha=\alpha_m<2\), \(h=\alpha-1\), \(\sigma=\sin(\pi h)\), and let \(s_m=s_m(\alpha)\) and \(z_m=t_m^\alpha\) be the unique fold from the preceding theorem. Define
\[
 \lambda_m=-\log\sigma/N,\qquad
 r_m=\left(\frac{\sin\pi(h-s_m)}{\sin\pi s_m}\right)^{1/\alpha},
 \qquad \phi(r)=\log r-1-1/r.
\]
Let \(R(\lambda)\) denote the unique positive root of \(\phi(R)=\lambda\); for \(\lambda\ge0\), \(R(\lambda)>1\). Uniformly for \(0\le\lambda_m\le L\), for each finite fixed \(L\),
\[
 \begin{split}
 r_m&=R(\lambda_m)+O_L(\log N/N),\\
 t_m/N&=1/R(\lambda_m)+O_L(\log N/N).
 \end{split} \tag{1}
\]
In particular if \(\lambda_m\to\lambda<\infty\), then \(r_m\to R(\lambda)\), \(t_m/N\to1/R(\lambda)\). If also \(\alpha_m\to1\), then \(s_m/(\alpha_m-1)\to1/(1+R(\lambda))\). If \(\alpha_m\to2\), then \(s_m/(2-\alpha_m)\to1/(R(\lambda)^2-1)\). These include subexponential endpoint approach (\(\lambda=0\)) and genuinely exponential endpoint approach (\(\lambda>0\)).

Here is the sharper uniform expansion. For \(r>1\), put \(q=r^\alpha\) and define \(s=s(\alpha,r)\) by
\[
 \cot(\pi s)=\frac{q+\cos(\pi h)}{\sigma},\qquad 0<s<h.
\]
Set
\[
 \begin{split}
 D(u)&=1-2\cos(\pi\alpha)u^\alpha+u^{2\alpha},\\
 w(u)&=u^{\alpha-s}/D(u),\\
 \kappa(\alpha,r)&=1+\frac r{r+1}+\frac{r w'(r)}{w(r)}+\frac{\alpha-1}2,\\
 K(\alpha,r)&=\frac{\alpha w(r)r^{\alpha+1}}{r+1},\\
 C(\alpha,r)&=\frac{\alpha}{\pi}\sqrt{2\pi}\,rK(\alpha,r)
                e^{-\kappa(\alpha,r)(1+1/r)},\\
 B(\alpha,r)&=\frac12\log(q^2+2q\cos(\pi h)+1)-\log C(\alpha,r).
 \end{split}
\]
With \(R_m=R(\lambda_m)\),
\[
 \boxed{\quad r_m=R_m+
 \frac{\frac32\log N+B(\alpha_m,R_m)}{N\phi'(R_m)}
 +O_L(N^{-3/2}),\qquad
 t_m r_m=N+\kappa(\alpha_m,r_m)+O_L(N^{-1/2}).\quad} \tag{2}
\]
Thus for large \(N\) uniformly in these regimes, \(r_m>R_m\), equivalently \(s_m<s(\alpha_m,R_m)\). Formula (2) also gives the uniform first correction to the double-root time. No claim is made here for superexponential approach (\(\lambda_m\to\infty\)).

## 1. Uniform signed Laplace estimates

Use the normalized function \(H\) and its unique maximum from the preceding theorem. In the notation above,
\[
 H(t)=\frac{\alpha}{\pi}a\int_0^\infty
 u^{N+\alpha-s}\frac{q-u^\alpha}{D(u)}e^{-t(u+1)}\,du,\qquad
 a=\sin(\pi s)=\frac{\sigma}{\sqrt{q^2+2q\cos(\pi h)+1}}. \tag{3}
\]
The map \(r\mapsto s(\alpha,r)\) is strictly decreasing, since the ratio \(\sin\pi(h-s)/\sin\pi s\) has strictly negative derivative. For \(r\) in any compact subset of \((1,\infty)\), \(r\le q\le r^2\), and
\[
 \sigma/(q+1)\le a\le\sigma/(q-1).
\]
Thus \(a\asymp\sigma\) uniformly, including \(\alpha\to1\) and \(\alpha\to2\).

Let \(\tau=t/N\) and \(f_\tau(u)=\log u-\tau(u+1)\). Its maximum is at \(u=1/\tau\), of value \(\phi(1/\tau)\). The possible singularity of the cut denominator as \(\alpha\to2\) must be treated separately; bounding it by a negative power of \(\sigma\) would destroy the claimed exponential endpoint range. Fix \(0<\eta<1/2\) and \(J=[1-\eta,1+\eta]\), with \(1+\eta<r\). Off \(J\), \(D(u)\ge(u^\alpha-1)^2\ge\eta^2\). On \(J\), using \(D(u)=(u^\alpha-\cos\pi\alpha)^2+\sigma^2\) and a uniformly positive lower bound for \(\frac{d}{du}u^\alpha\),
\[
 a\int_J D(u)^{-1}\,du\le C_\eta(a/\sigma)\le C_{\eta,r}. \tag{4}
\]
For \(r\) in a compact interval away from 1, all constants can be chosen uniformly. The other factors \(u^{\alpha-s}(q-u^\alpha)\) on \(J\) are uniformly bounded. Consequently for any fixed \(\tau_{\min}>0\), choosing \(\eta\) sufficiently small so that \(\log(1+\eta)-\tau_{\min}(2-\eta)<0\) makes the contribution of \(J\) to \(H\) bounded by \(C e^{-cN}\) for all \(t\ge N\tau_{\min}\), independently of how small \(\sigma\) is. The same holds for \(H_t\) because differentiation adds only a bounded factor \(u+1\) on \(J\).

Off \(J\), on compact positive-\(u\) intervals all amplitudes are uniformly bounded above. On intervals bounded strictly to one side of \(r\) and away from zero and \(J\), the absolute amplitude is also bounded below (use \(1\le\alpha\le2\), compactness, and \(D(u)\le(1+u^\alpha)^2\)). On \((0,r)\setminus J\) the amplitude is bounded above, including near zero since \(\alpha-s>1\). On \((r,\infty)\) the absolute amplitude is at most \(C(1+u^4)\). These elementary bounds will be used in the Laplace comparisons.

## 2. Leading asymptotic for every finite logarithmic scale

First take an arbitrary sequence \(\lambda_m\to\lambda<\infty\).

**Lower test for the maximum.** Fix \(r>1\) with \(\phi(r)>\lambda\), and choose \(u_0\in(1,r)\) with \(\phi(u_0)>\lambda\). Take \(\tau=1/u_0\), and choose a closed interval \(I\) around \(u_0\) inside \((1,r)\), disjoint from \(J\). Its positive contribution to \(H\) is at least \(c a e^{N(\phi(u_0)-\delta)}\), where \(\delta>0\) is arbitrarily small by shrinking \(I\). The absolute negative contribution from \(u\ge r\) is at most \(C a e^{N f_\tau(r)}\), since \(f'_\tau(u)\le1/r-\tau<0\) there and the amplitude has polynomial growth. Choose \(\delta\) so that \(\phi(u_0)-\delta>\max(\lambda,f_\tau(r))\). The negative term is exponentially smaller, and \(a=\exp(-N\lambda_m+O(1))\); hence \(H(N\tau)>1\) eventually.

**Upper test for the maximum.** Fix \(r>1\) with \(\phi(r)<\lambda\). Choose \(0<\tau_0<1/r\) with \(\log r-\tau_0(r+1)<\lambda\). Choose \(0<\tau_{\min}<\tau_0\) so small that \(\phi(1/\tau_{\min})>\lambda+1\), then choose \(J\) as in (4).

For \(t\ge N\tau_0\), the regular positive integral (over \((0,r)\setminus J\)) is at most
\[
 C a e^{N(\log r-\tau_0(r+1))}=o(1),
\]
since \(f_{\tau_0}\) increases on \((0,r)\). The singular positive part is \(O(e^{-cN})\); negative terms can be discarded. For \(\tau\in[\tau_{\min},\tau_0]\), the negative saddle \(u_*=1/\tau>r\) stays uniformly away from \(r\). The gap \(f_\tau(u_*)-f_\tau(r)\) has a positive minimum on this compact \(\tau\)-interval. A small fixed-width interval around \(u_*\), lying beyond \(r\), gives a negative contribution of magnitude at least \(c a e^{N(f_\tau(r)+\delta)}\) for some uniform \(\delta>0\). This dominates the regular positive bound \(C a e^{Nf_\tau(r)}\). Thus \(H\le C e^{-cN}<1\) there. At \(\tau_{\min}\) choose the negative saddle interval small enough that its exponent exceeds \(\lambda\) as well as \(f_{\tau_{\min}}(r)\). Then its magnitude diverges and dominates even the singular contribution, giving \(H(N\tau_{\min})<0\). For all smaller \(t>0\), the signed integral remains negative: multiply its integrand at \(N\tau_{\min}\) by \(e^{(N\tau_{\min}-t)u}\), which weights the negative part above \(r\) at least as much as the positive part below \(r\) relative to the common factor \(e^{(N\tau_{\min}-t)r}\). Thus the global maximum is \(<1\) eventually.

By the already proved unique-fold classification and the decreasing \(s(\alpha,r)\) map, these upper and lower tests bracket \(r_m\) by arbitrary fixed \(r<R(\lambda)\) and \(r>R(\lambda)\) sufficiently close to \(R(\lambda)\). Therefore \(r_m\to R(\lambda)\).

**Double-root time.** Now allow \(r=r_m\to R=R(\lambda)\); the preceding amplitude estimates are uniform on a fixed compact neighborhood of \(R>1\). For \(t\ge N(1/R+\delta)\), with any fixed \(\delta>0\), the regular positive part is bounded by
\[
 C a \exp[N\phi(1/(1/R+\delta))]=o(1)
\]
since the unrestricted maximum of \(f_{1/R+\delta}\) is strictly below \(\phi(R)=\lambda\). The singular part is exponentially small. For \(t\le N(1/R-\delta)\) when this bound is positive, apply the middle and early-time negative-saddle argument above with \(\tau_0=1/R-\delta\); its gap is uniform for \(r_m\) near \(R\). Again \(H<1\). Since \(H(t_m)=1\), \(t_m/N\to1/R\).

These statements hold uniformly for \(\lambda_m\in[0,L]\) in the sense \(r_m-R(\lambda_m)=o_L(1)\), \(t_m/N-1/R(\lambda_m)=o_L(1)\): any sequence violating uniformity admits a subsequence along which \(\lambda_m\) converges in the compact interval \([0,L]\), contradicting the argument. In particular \(r_m\) and \(v_m=N/t_m\) belong for large \(m\) to a common compact subset of \((1,\infty)\), with \(v_m-r_m=o_L(1)\).

Finally if \(h\to0\), the sine ratio is \((h-s_m)/s_m\cdot(1+o(1))\) uniformly in \(0<s_m<h\). If \(\epsilon=1-h\to0\), the cotangent equation gives \(\pi s_m\to0\) and \(s_m/\epsilon\to1/(R^2-1)\). This proves the claimed endpoint limits. Neither uses a fixed-index approximation.

## 3. Uniform second-order saddle expansion

All parameters below are evaluated at the fold, with \(r=r_m\), \(v=N/t_m\), \(s=s_m\). Define smooth amplitudes
\[
 f(u)=w(u)(q-u^\alpha),\qquad g(u)=(u+1)f(u).
\]
Let \(U\) have the gamma distribution with shape \(N+1\), rate \(t_m=N/v\), and
\[
 P=\frac{\alpha}{\pi}a e^{-t_m}\Gamma(N+1)t_m^{-(N+1)}.
\]
With a fixed small \(J\) as above, (3) and stationarity are
\[
 1=P\,\mathbb E[f(U)\mathbf1_{U\notin J}]+O_L(e^{-cN}),\qquad
 0=P\,\mathbb E[g(U)\mathbf1_{U\notin J}]+O_L(e^{-cN}). \tag{5}
\]
The second error follows by the same estimate (4) for \(H_t\). Since off \(J\) the amplitudes have polynomial growth with uniform constants and the gamma moments of any fixed degree are bounded uniformly for \(v\) in a compact interval, the first identity gives \(P\ge c_L>0\). Thus the exponential errors in (5) remain negligible after division by \(P\). This is important: without it, when \(a\) is exponentially small a naive relative saddle estimate need not control the nearly singular part.

For \(F=f\) or \(g\), the uniform gamma expansion is
\[
 \mathbb E[F(U)\mathbf1_{U\notin J}]
 = F(v)+\frac{v F'(v)+v^2 F''(v)/2}{N}+O_L(N^{-3/2}). \tag{6}
\]
Proof: on a fixed-width neighborhood of \(v\) disjoint from \(J\), all derivatives through order three are uniformly bounded, since \(v\) is in a compact subset of \((1,\infty)\) and \(\alpha\in(1,2)\). The gamma raw moments give
\[
 \mathbb E(U-v)=v/N,\quad
 \mathbb E(U-v)^2=v^2(N+2)/N^2,\quad
 \mathbb E(U-v)^4=v^4(3N^2+26N+24)/N^4 .
\]
Hence \(\mathbb E|U-v|^3=O_L(N^{-3/2})\) by Cauchy–Schwarz. Off that neighborhood, the gamma probability is \(O(e^{-c_LN})\) by its moment-generating function \((1-\theta/t_m)^{-(N+1)}\) and Chernoff's inequality, taking \(\theta\) proportional to \(N\) with a sufficiently small fixed coefficient (negative \(\theta\) for the lower tail). Cauchy–Schwarz with bounded moments handles the polynomial growth of \(F\) off \(J\). The same tail estimate applies to the Taylor polynomial. This proves (6).

Apply (6) to \(g\) in the stationarity equation. It gives \(g(v)=O_L(1/N)\). On the relevant compact interval \(w>0\) is bounded away from zero; \(q-v^\alpha=r^\alpha-v^\alpha\) is comparable in magnitude to \(r-v\) by the mean-value theorem. Hence \(v-r=O_L(1/N)\). Since \(g(r)=0\) and \(g'(r)=(r+1)f'(r)\), where \(f'(r)=-\alpha w(r)r^{\alpha-1}\) is uniformly separated from zero,
\[
 N(v-r)=-r-\frac{r^2}{2}\frac{g''(r)}{g'(r)}+O_L(N^{-1/2}). \tag{7}
\]
The derivative identity
\[
 \frac{g''(r)}{g'(r)}
 =\frac2{r+1}+\frac{f''(r)}{f'(r)}
 =\frac2{r+1}+\frac{2w'(r)}{w(r)}+\frac{\alpha-1}{r}
\]
then yields \(t_m r=N r/v=N+\kappa(\alpha,r)+O_L(N^{-1/2})\).

For the first identity in (5), insert (7) into (6) for \(f\). The \(f''\) contribution cancels:
\[
 \mathbb E[f(U)\mathbf1_{U\notin J}]
 =-\frac{r^2 f'(r)}{(r+1)N}+O_L(N^{-3/2})
 = K(\alpha,r)/N+O_L(N^{-3/2}).
\]
Here \(K>0\) and is uniformly bounded away from zero. By (5), \(1=P K/N(1+O_L(N^{-1/2}))+O_L(e^{-cN})\), so \(P=N/K\cdot(1+O_L(N^{-1/2}))\).

Stirling and \(t_m=(N+\kappa+O_L(N^{-1/2}))/r\) give
\[
 P=(\alpha/\pi)\sqrt{2\pi}\,a r\,N^{-1/2}
    e^{N\phi(r)-\kappa(1+1/r)}(1+O_L(N^{-1/2})).
\]
Multiplying by the preceding expectation gives the uniform fold equation
\[
 1=C(\alpha,r)a N^{-3/2}e^{N\phi(r)}(1+O_L(N^{-1/2})),
\]
or, exactly with the stated error,
\[
 N[\phi(r)-\lambda_m]=\tfrac32\log N+B(\alpha,r)+O_L(N^{-1/2}). \tag{8}
\]

On the compact \(r\)-range, \(B(\alpha,r)\) and its first \(r\)-derivative are uniformly bounded even as \(\alpha\) approaches either endpoint: the formulas involve only smooth powers of \(r>1\), a nonzero denominator \(D(r)\), the bounded \(s(\alpha,r)\), and \(|s_r|\le 2r\,\sigma/(\pi(q^2+2q\cos\pi h+1))\). Also \(\phi'(r)=1/r+1/r^2>0\) is uniformly separated from zero. Equation (8) first gives \(r-R_m=O_L(\log N/N)\). Taylor expand its left side at \(R_m\) and replace \(B(\alpha,r)\) by \(B(\alpha,R_m)\), with total error \(O_L(N^{-1/2}+(\log N)^2/N)=O_L(N^{-1/2})\). Dividing by \(N\phi'(R_m)\) gives (2). The bound on \(t_m/N\) in (1) follows immediately.

## Evidence and scope

The exact algebraic identities for the centered gamma moments, the stationarity cancellation, shift coefficient, and signed-cut denominator are checked locally under Lean 4.36.0-rc2 with trust zero in [UniformTransition24.lean](../sims/UniformTransition24.lean), blob 9fd768a3d537a4d19e986aeb585f5743a7712a23. All seven declarations pass with only propext, Classical.choice, Quot.sound or no axioms. The finite scalar checks of the preceding uniqueness theorem are separate. Lean does not formalize the special-function contour or the uniform Laplace/Chernoff estimates. Those analytic arguments are written out above; independent review is requested, especially the treatment of the nearly singular portion (4)–(5). This result does not resolve a new original question or alter any verified count, and external priority of the joint endpoint regime remains to be established.
