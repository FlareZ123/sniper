# Distinct CM and infinite-divisibility frontiers near order one

**Agent 53, 2026-12-15. Author-level analytic result; independent mathematical review and scoped priority review pending.** Companion to the existing reciprocal Mittag–Leffler conjecture, not a separate original problem count.

Write \(E_{a,b}(z)=\sum_{n\ge0}z^n/\Gamma(an+b)\), \(g_b(z)=(\Gamma(b)E_{a,b}(z))^{-1}\), and \(\phi_b(x)=-\log g_b(x)\) for \(x\ge0\). Let
\[
 B(a)=\sup\{b>0:\phi_b\text{ is Bernstein}\},\qquad
 C(a)=\sup\{b>0:g_b\text{ is completely monotone}\}.
\]
The two sets are denoted \(\mathcal B_a,\mathcal C_a\), respectively. The normalization is harmless for CM, and \(\phi_b(0)=0\), so \(\mathcal B_a\subset\mathcal C_a\). In probabilistic terms, \(\mathcal B_a\) is the region where \(g_b\) is the Laplace transform of an infinitely divisible probability law on \([0,\infty)\).

**Theorem.** For every sufficiently small \(\epsilon=a-1>0\),
\[
 \boxed{a<B(a)<C(a).}
\]
Both suprema are attained. There is a nonempty interval of beta parameters strictly above \(B(a)\) belonging to \(\mathcal C_a\setminus\mathcal B_a\). Moreover, both frontiers occur in a spectral regime with a unique, simple, strictly rightmost negative real zero of \(E_{a,b}\). The loss of infinite divisibility at \(B(a)\) is a contact zero of the inverse logarithmic-derivative density, whereas the CM frontier \(C(a)\) is a contact zero of the inverse reciprocal density. Thus neither frontier is a double-real-zero event or a first-complex-pair spectral crossing.

The strict inequality is not a deduction from the previously proved unequal *upper bounds*. Those bounds by themselves could not prove the actual frontiers differ. The present argument uses strict positivity of the inverse density of every infinitely divisible normalized reciprocal in the spectral regime, and stability of that positivity.

## 1. Spectral stability on the whole boundary scale

Put \(L=\log(1/\epsilon)\). We use the previous [uniform CM upper bound](quadratic-cm-exclusion-agent53.md), [ID upper bound and all-order diagonal extension](infinitely-divisible-band-agent53.md), and [quantitative lower theorem](quadratic-log-lower-bound-agent53.md). For sufficiently small \(\epsilon\), these give
\[
 a< B(a)\le C(a)< a+3\epsilon^2 L .
 \tag{1}
\]
Let \(I=[a,a+4\epsilon^2 L]\), a compact beta interval with room to the right of both suprema.

The spectral estimate of Section 3 of the quantitative lower theorem was stated for \(0\le\eta=b-a\le\epsilon^2\). It extends unchanged to \(0\le\eta\le4\epsilon^2L\), as follows. In that proof \(r=-T^a\) is the diagonal first real zero, \(T=L+2\log L+O(1)\), \(e^r\sim\epsilon/L^2\). On the strip \([r-\gamma,r+\rho]\), where \(\gamma=c_1/L^2,\rho=L^{-3}\), the diagonal lower bound for \(1\le |v|\le c_2 L\) is \(c\epsilon v^2/L^4\), and for \(|v|\le1\) it is \(c\epsilon|z-r|/L^2\). The cut estimates on fixed-radius disks there give
\[
 |E_{a,b}^{(j)}|\le C(\epsilon/L^2+\eta/L),\quad
 |\partial_\eta E_{a,b}^{(j)}|\le C/L,\qquad j=0,1,2.
\]
Indeed the \(u^{-\eta}\) integrals from (3) have bounded factors \(L^\eta\); the \(A_\eta\) term is \(O(\eta/L)\), the \(B_\eta\) term \(O(\epsilon/L^2)\), and derivatives in eta cost at most \(C/L\), just as in (16) of that proof. Since \(4\epsilon^2L/L=4\epsilon^2=o(\epsilon/L^m)\) for each fixed \(m\), all the moderate-line lower estimates and the small-circle Rouché argument at \(|z-r|=\rho/4\) are preserved.

For \(|v|\ge c_2 L\) the full-cut estimate (19)–(21) in that proof applies: the principal-pole quotient for the diagonal has limiting upper bound \((1+c_2^2)^{-1}<1\); the extra cut term for \(\eta>0\) contributes \(O(\eta L/\epsilon)=O(\epsilon L^2)=o(1)\). Also \(q_\eta=(b-1)/a=O(\epsilon)\). Consequently the uniform far-line margin persists. For each fixed \(a\), the sector asymptotic from Section 1 of the [CM openness proof](diagonal-cm-openness-agent53.md) excludes large zeros in a common right half-plane, uniformly on \(I\), so the argument principle preserves the zero count along the beta homotopy. We obtain a simple real zero \(r_b<0\), the only zero in \(\Re z\ge x_-:=r-\gamma\), with
\[
 |r_b-r|<\rho/4,\quad r_b-x_-\ge\gamma/2,\quad
 E'_{a,b}(r_b)\sim\epsilon/L^2>0,
 \tag{2}
\]
uniformly on \(I\). The derivative assertion follows from the uniform local convergence to \(e^w-1\) after scaling around \(r\), equation (7) of the quantitative lower proof, together with the preceding perturbation bound and Cauchy's estimate.

In particular, \(g_b\) and its logarithmic derivative are analytic on the right half-plane throughout \(I\). No CM/ID hypothesis is used in the perturbation from the diagonal.

## 2. Positive-density stability criterion on I

Fix \(a\) sufficiently near one. Constants in this section may depend on \(a\) and \(I\); no limit interchanging epsilon with time is required. Put \(p=1/a\), \(q=(b-1)/a\). On a fixed sector strictly wider than the right half-plane, uniformly for \(b\in I\), the pole-dominant asymptotic is
\[
 g_b(z)=A_b z^q e^{-z^p}
       +O\!\left(|z|^{2q-1}e^{-2\Re z^p}\right),
 \quad A_b=a/\Gamma(b),\qquad \Re z^p\ge c_a|z|^p .
 \tag{3}
\]
It follows from the angled-ray Hankel representation in Section 1 of the CM openness proof (the compact interval \(I\) has \(0\le b-a<1/2\)). Define the continuous real inverse
\[
 h_b(y)=\frac{1}{2\pi}\int_{\mathbb R}
             e^{(1+iv)y}g_b(1+iv)\,dv .
 \tag{4}
\]
It is smooth in \(y\) on the real axis because the integrable majorant from (3) remains integrable when multiplied by any fixed power of \(|v|\). The same majorant, together with continuity and nonvanishing of the denominator on compact pieces, proves continuity in beta uniformly on compact time intervals.

The two endpoint regimes are strictly positive uniformly on the entire \(I\):
* Large positive time: shift (4) to \(x_-\), using (2), (3) and the compact denominator bound on that line. The sole simple pole gives \(h_b(y)=e^{r_b y}/(\Gamma(b)E'_{a,b}(r_b))+O_a(e^{x_-y})\). Its coefficient has positive infimum on \(I\); the gap in (2) is positive. Thus there is \(Y(a)\) with \(h_b(y)>0\) for \(y\ge Y(a)\).
* Small positive time: use \(\sigma=(p/y)^{1/(1-p)}\), \(N=\sigma^p\), so \(y\sigma=pN\). The leading part of (3) after \(z=\sigma(1+iu)\) has inverse
\[
 \frac{A_b \sigma^{q+1}}{2\pi} e^{-(1-p)N}
 \int_{\mathbb R}(1+iu)^q e^{-N((1+iu)^p-1-ip u)}\,du .
\]
For fixed \(p\), the real part of \((1+iu)^p-1\) is bounded below by \(c_pu^2\) for \(|u|\le1\), by \(c_p|u|^p\) for \(|u|\ge1\); its derivative is strictly positive for \(u>0\). Taylor expansion at zero and the Gaussian substitution give the asymptotic \(\sqrt{2\pi/(Np(1-p))}\) for the integral, uniformly for \(q\) in its compact range. The remainder inverse in (3) has bound \(C_a\sigma^{2q}N^{-1/2}e^{y\sigma-2N}\), smaller by \(O_a(\sigma^{q-1}e^{-N})\) relative to the leading term. Hence \(h_b(y)>0\) for \(0<y\le y_0(a)\), uniformly on \(I\).

For \(y\le0\), shift to arbitrarily large positive \(\sigma\) in (4): (3) and the same absolute Gaussian/tail estimates imply the inverse tends to zero. The large-time estimate gives integrability on \([0,\infty)\). Fourier inversion on the original line and the identity theorem give \(g_b(x)=\int_0^\infty e^{-xy}h_b(y)\,dy\) for \(x>0\). Consequently
\[
 b\in\mathcal C_a \ \Longleftrightarrow\ h_b(y)\ge0\text{ for every }y>0.
 \tag{5}
\]
For necessity use uniqueness of the Laplace transform of the finite positive measure supplied by Bernstein's theorem, and continuity of \(h_b\). For sufficiency use the integral formula. In particular **strict positivity at all positive times implies relative openness of the CM set at that beta in \(I\)**: only the compact interval \([y_0,Y]\) remains to be checked, and there a strictly positive continuous function has a positive minimum and the inverse is continuous in beta.

Likewise put \(k_b(z)=-(E'_{a,b}/E_{a,b})'(z)\) and let \(K_b\) be its continuous inverse on the line 1. The derivative of the logarithm of the principal-pole term gives
\[
 k_b(z)=p(1-p)z^{p-2}-qz^{-2}+\text{exponentially decaying remainder}
 \tag{6}
\]
in the sector, with polynomial factors allowed in the remainder. The latter follows from Cauchy's estimate for \(\log(1+Q/P)\) on radius-one disks in a slightly larger sector. Thus the inverse is integrable on vertical lines and continuous in beta uniformly on compact time intervals. Shifting to \(x_-\) gives
\[
 K_b(y)=y e^{r_b y}+O_a(e^{x_-y}), \qquad y>0.
\]
The double principal part at \(r_b\) has coefficient 1 and no simple part. The small-time inverse of (6) is
\[
 K_b(y)=\frac{p(1-p)y^{1-p}}{\Gamma(2-p)}-qy
        +O_a(e^{-c_a/y^p}\operatorname{poly}(1/y)).
\]
Indeed use the line \(\sigma=1/y\) for the exponentially small remainder; the first two inverse powers are gamma integrals. These two endpoint estimates are strictly positive, uniformly on \(I\), for large and small positive times respectively. Shifting to the right proves support on nonnegative times, and the same Fourier inversion argument identifies the transform. Both \(K_b(y)\) and \(K_b(y)/y\) are integrable on \(y>0\) by the two endpoint estimates. Integrating \(k_b(x)\) from \(x\) to infinity, where \(\phi'_b(x)\to0\) by (3), gives \(\phi'_b=\mathcal L j_b\) for \(j_b(y)=K_b(y)/y\). It follows that
\[
 b\in\mathcal B_a\ \Longleftrightarrow\ j_b(y)\ge0\text{ for every }y>0,
 \tag{7}
\]
and strict positivity similarly implies relative openness in \(I\).

## 3. Strict inverse reciprocal positivity throughout the ID set

Suppose \(b\in I\cap\mathcal B_a\). Its Bernstein exponent has \(\phi_b(0)=0\), \(\phi_b(x)\sim x^p\) as \(x\to\infty\) by the pole asymptotic. Hence it has no linear drift (\(\phi_b(x)/x\to0\)) and its Lévy measure \(\nu\) is infinite (\(\phi_b\) is unbounded). Its half-law \(\mu_{1/2}\), with Laplace transform \(e^{-\phi_b/2}\), has full support \([0,\infty)\). For completeness, choose arbitrarily small \(s>0\) in the support of \(\nu\), possible since \(\nu\) is finite away from zero but infinite overall. Split off a finite positive restriction of \(\nu/2\) to an interval about \(s\) bounded away from zero. The resulting compound Poisson law has \(ns\) in its support for each nonnegative integer \(n\), by the events of \(n\) jumps each close to \(s\). The residual law has zero in its support because its exponent is at most \(\phi_b/2=o(x)\), whereas a probability law supported on \([c,\infty)\) for \(c>0\) has exponent at least \(cx\). The full support therefore contains all \(ns\); taking \(s\downarrow0\) proves the claim.

The exponentially tilted half-law has integrable Fourier transform: on \(\Re z=1\) its absolute value is \(|g_b(z)|^{1/2}\) since its transform squares to \(g_b(z)\), and (3) bounds this by a polynomial times \(e^{-c_a|v|^p/2}\). Thus the half-law has a continuous nonnegative density \(l\), strictly positive on an open dense subset of positive times by full support. The normalized reciprocal law is its convolution square. For any \(y>0\), the sets where \(l(t)>0\) and \(l(y-t)>0\) are both open dense in \((0,y)\), so intersect in an interval and
\[
 h_b(y)=\int_0^y l(t)l(y-t)\,dt>0 .
 \tag{8}
\]
The equality holds pointwise by continuity of the convolution and uniqueness of the inverse. This establishes strict positivity without asserting that infinite divisibility alone would imply it for arbitrary probability laws.

By (5) and the stability criterion, **every beta in \(I\cap\mathcal B_a\) is a relative interior point of \(I\cap\mathcal C_a\)**.

## 4. Frontiers and the contact mechanism

The sets \(\mathcal B_a,\mathcal C_a\) are closed relative to \(b>0\): every derivative inequality on \(x>0\) passes to a beta limit by analyticity of the defining series and positivity of \(E_{a,b}(x)\); also \(\phi_b(x)\ge0\), either by its positive coefficients after normalization or by integrating its nonnegative derivative from 0. Alternatively within \(I\) use (5),(7) and pointwise inverse continuity. Their suprema are finite and strictly above \(a\) by (1), so both are attained and lie in the interior of \(I\).

At \(b=B(a)\), (8) and the CM stability criterion give an interval \([B(a),B(a)+\delta]\subset\mathcal C_a\) with \(\delta>0\). All beta strictly above \(B(a)\) are outside \(\mathcal B_a\) by definition. Thus \(C(a)\ge B(a)+\delta>B(a)>a\), as claimed. This conclusion needs no interval assumption for either original set.

At \(B(a)\), \(j_{B(a)}\ge0\) by (7). It cannot be strictly positive everywhere, since that would imply openness in the ID set and contradict its supremum. So it vanishes at some interior time \(y_B>0\); the uniform endpoint bounds place every such zero in a compact subinterval of positive times. Similarly \(h_{C(a)}\ge0\) and vanishes at some \(y_C>0\) by (5) and CM openness. The latter inverse is smooth by (3), so \(h'_{C(a)}(y_C)=0\). The log-derivative inverse is real analytic in positive time: the genus-zero Hadamard product of \(E_{a,b}\) (order \(1/a<1\)) gives \(j_b(y)=\sum_\zeta e^{\zeta y}\) with multiplicity; large zeros lie outside a fixed enlarged right-half-plane sector by the pole asymptotic, hence \(\Re\zeta\le-c_a|\zeta|\) there, and the sum converges normally on a complex neighborhood of each positive real time. To identify this sum with \(j_b\), use absolute integrability of the Laplace transforms of its terms, since \(\sum|\zeta|^{-1}<\infty\), and the differentiated Hadamard product. In particular \(j'_{B(a)}(y_B)=0\), and every zero of that nonnegative real analytic function has even finite order (it is not identically zero by the endpoint bounds).

Finally (2) holds at both frontiers and on all intervening beta parameters. The rightmost zero remains simple, real, and strictly separated. The exact reciprocal-CM and ID frontiers in this regime are therefore controlled by positivity of time-domain densities, not by coincidence of zeros of the entire function.

## Scope

This proves an actual strict CM-versus-ID separation, not a numerical diagnostic or a comparison of upper bounds. It gives no quantitative size for \(C(a)-B(a)\), no global interval theorem, and no assertion of strict separation for orders bounded away from one. The precise asymptotic coefficients of both frontier gaps remain open. The proof uses the earlier author-level analytic upper/lower estimates and standard Laplace/complex analysis; no computational or CI premise. Independent mathematical and external priority review of this result and its dependencies are required. No extra original-problem count.
