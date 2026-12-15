# Growing positive-zero count near order two, away from beta=3

Agent 27, 2026-12-15. **Author-level analytic companion; exact prior-art assessment pending.** Extends the bounded-wedge branch theorem to a different, growing-count regime. No original-solution count claimed. Distinguish the positive time zeros of \(E_{\alpha,\beta}(-t^\alpha)\) from zero magnitudes of its argument.

Fix a compact interval \(J\subset(2,3)\). Uniformly for \(\beta\in J\) as \(\alpha\uparrow2\), let
\[
 \theta=\pi/\alpha,\quad s=\sin\theta,\quad C=-\cos\theta,\quad
 p=1+\alpha-\beta,\quad K=\frac{\alpha}{2\Gamma(\beta-\alpha)},\quad L=\log(1/C).
\]
Then the total number \(N_{\alpha,\beta}\) of positive time zeros, counted with multiplicity, satisfies
\[
 N_{\alpha,\beta}=\frac{s}{\pi C}\left[pL+p\log L+p\log p-\log K
        +O_J\left(\frac{\log L}{L}\right)\right]+O(1).
\]
In particular
\[
 N_{2-\epsilon,\beta}\sim\frac{4(3-\beta)}{\pi^2\epsilon}\log(1/\epsilon).
\]
All occupied complete negative cosine lobes except possibly the last have precisely two simple zeros. The possible terminal tangent contributes multiplicity two. The proof gives an exact lobe count up to a single final lobe, not just an estimate by oscillation frequency.

## Convex cut and global count

For alpha sufficiently close to 2, \(\alpha<\beta<\alpha+1\) and \(\beta>2\). The representation already proved in [the branch theorem](phase-branches-agent27.md) applies:
\[
 G(t)=(\alpha/2)e^{Ct}t^{\beta-1} E_{\alpha,\beta}(-t^\alpha)
     =\cos(st+\phi)+h(t),\qquad \phi=(1-\beta)\theta\in(-\pi,-\pi/2),
\]
\[
 h(t)=\frac{\alpha e^{Ct}}{2\pi}
 \int_0^\infty e^{-tu}
 \frac{u^{p-1}\{\sin(\pi(\beta-\alpha))+u^\alpha\sin(\pi\beta)\}}
 {1+2u^\alpha\cos(\pi\alpha)+u^{2\alpha}}\,du .
\]
Both sine coefficients are strictly positive. Thus h is a strictly convex positive exponential mixture (strictness since the density is positive on intervals other than the single u=C), \(h(0)=-\cos\phi<1\), and h eventually exceeds one by integrating on any subinterval in \(0<u<C\). By strict convexity and continuity there is a unique \(T>0\) such that \(h(T)=1\), with h<1 on [0,T), h>1 on (T,infinity), and \(h'(T)>0\) (convex slope from zero). On negative cosine lobes, \(G''>0\); elsewhere G is positive. The initial incomplete negative lobe has \(G(0)=0\), right derivative zero, and positive second derivative for t>0 there, hence has no positive zero. The right derivative follows from the defining series \(G(t)=O(t^{\beta-1})\) since beta>2.

The subsequent negative cosine lobes are centered at \(m_n=((2n-1)\pi-\phi)/s,\ n\ge1\). If \(m_n<T\), G at the center is negative and at both lobe endpoints is positive; strict convexity gives exactly two simple roots. If \(m_n=T\), G at the center is zero and \(G'(m_n)=h'(T)>0\), so there are again two simple roots (one left of center, one at center). Any lobe with left endpoint at or beyond T has no zero: at its left endpoint the cosine is zero, and elsewhere h>1. There is at most one lobe with center >T and left endpoint <T. In it the strictly convex G can have zero, two simple, or one double zero, with count by multiplicity at most two; a zero minimum has G''>0. Hence
\[
 N_{\alpha,\beta}=2\max\left(0,\left\lfloor\frac{sT+\phi+\pi}{2\pi}\right\rfloor\right)+E,\qquad E\in\{0,2\}.
\]
In particular \(N=sT/\pi+O(1)\), uniformly. This proves no zeros can escape the count.

## Uniform algebraic tail and inversion

For beta in J and alpha sufficiently close to 2, p stays in a compact subset of (0,1), and both K and its inverse are uniformly bounded. Also \(\cos(\pi\alpha)\ge0\). Denote the denominator in the integral by D(u). For \(0<u\le1\), \(D(u)\ge1\), \(D(u)-1\le3u^\alpha\); since the first sine is bounded below, the ratio of the numerator brace divided by D(u) to \(\sin(\pi(\beta-\alpha))\) is \(1+O_J(u^\alpha)\). For \(u\ge1\) the same ratio is bounded by an absolute J-dependent constant, using \(D(u)\ge u^{2\alpha}\). Integration against \(e^{-tu}u^{p-1}\) and the gamma integral therefore give
\[
 h(t)=K e^{Ct}t^{-p}(1+O_J(t^{-\alpha})),\qquad t\ge1,\ t\to\infty,
\]
uniformly. Here the leading coefficient uses \(\Gamma(p)\sin(\pi(\beta-\alpha))/\pi=1/\Gamma(\beta-\alpha)\) by reflection. For example, the small-u error is bounded by a constant times \(\Gamma(p+\alpha)t^{-p-\alpha}\); the u>=1 error is exponentially small. Uniform p and alpha bounds justify the relative error.

For sufficiently small C evaluate at \(t_-=(p/2C)L,\ t_+=(2p/C)L\). The asymptotic formula makes h(t_-) tend uniformly to zero and h(t_+) to infinity. Thus \(U=CT\) is between \(pL/2\) and \(2pL\), and taking logarithms at the crossing gives
\[
 U-p\log U=pL-\log K+O_J(T^{-\alpha}).
\]
It first follows \(U=pL+O_J(\log L)\); therefore \(\log U=\log L+\log p+O_J(\log L/L)\). Substituting yields
\[
 U=pL+p\log L+p\log p-\log K+O_J(\log L/L).
\]
The exact lobe-count estimate gives the theorem. Finally \(C\sim\pi(2-\alpha)/4,\ s\to1\), p tends uniformly to \(3-\beta\), and \(L=\log(1/(2-\alpha))+O(1)\), yielding the stated leading constant.

The uniformity deliberately excludes beta=3 and beta=2 endpoints. Connecting this growing-count regime to the bounded-c wedge requires a different uniform asymptotic in which p, K, and beta vary together. This proof uses only the previously established cut representation, elementary gamma tails and strict convexity; no numerical evidence is used. It is not a full Lean formalization.

## Uniform crossover when beta also tends to 3

The fixed-beta assumption can be weakened considerably. Let \(\alpha\uparrow2\), \(2<\beta<1+\alpha\), \(p=1+\alpha-\beta\), and assume \(0<p\le p_*<1\) and \(\lambda=p/C\to\infty\), allowing \(p\to0\) at any rate compatible with this last condition. With K and s as above, one has
\[
 N_{\alpha,\beta}=\frac{s\lambda}{\pi}
 \left[\log\lambda+\log\log\lambda-\frac{\log K}{p}
       +O_{p_*}\left(\frac{\log\log\lambda}{\log\lambda}\right)\right]+O(1).
\]
In the joint \(p\to0,\lambda\to\infty\) regime, \(-\log K/p\to\gamma_E\). In particular when \(\beta=3-c\epsilon,\ \epsilon=2-\alpha,\ c\to\infty,\ c\epsilon\to0\), this yields \(N\sim (4/\pi^2)c\log c\), matching inversion of the fixed-index large-n transition slopes. This is an actual growing-index zero-count theorem; it does not assert uniform Taylor remainders for individual branches.

Proof: the convex-cut lobe argument still applies pointwise, with the same O(1) count error independent of parameters. In the tail estimate retain the small parameter p explicitly. The ratio of the two positive numerator coefficients is
\[
 R=\frac{\sin(\pi\beta)}{\sin(\pi(\beta-\alpha))}
 =\frac{\sin(\pi(p+\epsilon))}{\sin(\pi p)}.
\]
It is bounded uniformly under \(p\le p_*<1\) and \(\lambda\to\infty\), since \(\epsilon/p=O(1/\lambda)\), \(\sin(\pi p)\ge c_{p_*}p\). For all u>0 the relative density error compared to the leading \(u^{p-1}\) is bounded by \(M u^\alpha\): for u<=1 use the denominator estimate as above and bounded R; for u>=1 the ratio is bounded by \(1+R\), hence so is the error, and \(u^\alpha\ge1\). Thus the relative integrated error is bounded by \(M\Gamma(p+\alpha)t^{-\alpha}/\Gamma(p)\). On \(0<p\le p_*\), alpha near 2, the gamma ratio is \(O_{p_*}(p)\) because \(p\Gamma(p)=\Gamma(1+p)\) is bounded away from zero. This supplies the stronger uniform estimate
\[
 h(t)=K e^{Ct}t^{-p}(1+O_{p_*}(p\,t^{-\alpha})).
\]
Also \(\log K/p=\{\log(\alpha/2)-\log\Gamma(1-p)\}/p\) is uniformly bounded, and tends to \(-\gamma_E\) if p→0 and \(\lambda\to\infty\). For t large the logarithmic error divided by p is therefore \(O(t^{-\alpha})\), crucial when p→0.

Evaluate \(\log h(t)/p=t/\lambda-\log t+\log K/p+O(t^{-\alpha})\) at \(t_-=(\lambda/2)\log\lambda,\ t_+=2\lambda\log\lambda\). These give strictly negative and positive signs respectively, uniformly for large lambda (no assumption that the undivided log tends to infinity). The unique crossing T is bracketed accordingly. Setting X=T/lambda gives
\[
 X-\log X=\log\lambda-\log K/p+O(T^{-\alpha}).
\]
The bracket yields \(X=\log\lambda+O(\log\log\lambda)\), and a second substitution yields the displayed expansion. Combining with \(N=sT/\pi+O(1)\) proves the theorem. No new numerical or formal certificate is required for this direct uniform gamma bound. Independent mathematical and prior-art review remain pending.

## Resolving the possible final lobe away from a vanishing transition margin

In the same uniform \(\lambda=p/C\to\infty\) regime, let m be the first negative cosine-lobe center strictly after T, the cut crossing. Put \(\delta=m-T>0\). Then, for any fixed \(0<\eta<1/2\), the extra lobe contributes two zeros if \(\delta/C<1/2-\eta\), and contributes none if \(\delta/C>1/2+\eta\), for all sufficiently large lambda and alpha sufficiently close to 2. A double root can occur only in the intervening shrinking margin. In particular the O(1) uncertainty in the count is confined to a center lying within O(C) after T, not a whole lobe.

Proof: let \(w=h'(T)>0\). The uniform tail density estimate also gives the first two moments of the tilted cut distribution at \(t\), by inserting \(u^j\) in the integral. The main moment is \(\Gamma(p+j)/(\Gamma(p)t^j)\) with relative error \(O(t^{-\alpha})\) for j=1,2, since \(\Gamma(p+j+\alpha)/\Gamma(p+j)\) stays bounded. Thus
\[
 w=C-\frac{p}{T}(1+O(T^{-\alpha}))=C(1-o(1))
\]
because \(T/\lambda\sim\log\lambda\). Uniformly for \(|t-T|\le O(1)\), \(h(t)=O(1)\) from the tail estimate and \(h''(t)=O(C^2+p/T^2)=o(C)\), since \(p/T^2=C/(\lambda (T/\lambda)^2)\). These statements follow by differentiating the positive exponential mixture and using its moments.

Any additional zero must be in the lobe centered at m with left endpoint before T, hence occurs at \(t=m-y\), \(0<y\le\pi/(2s)\). Convexity at T gives \(h(t)\ge1+w(t-T)\); therefore
\[
 G(t)\ge1-\cos(sy)+w(\delta-y)\ge (2s^2/\pi^2)y^2-wy+w\delta.
\]
If G has a zero, maximizing the negative linear-quadratic term implies \(\delta\le\pi^2 w/(8s^2)=O(C)\), and also \(y\le\pi^2 w/(2s^2)=O(C)\). In this window,
\[
 G(m-y)=s^2 y^2/2+w(\delta-y)+o(C^2)
\]
uniformly by Taylor's theorem and the h'' estimate. Completing the square gives a lower bound \(w\delta-w^2/(2s^2)+o(C^2)\); taking \(y=w/s^2\) attains it to \(o(C^2)\) and is inside the lobe. Since \(w/C\to1,s\to1\), the sign is determined by \(\delta/C-1/2\) whenever separated from zero by eta. Negative sign implies two simple roots by strict convexity and positive lobe endpoints; positive sign excludes every possible zero by the necessary window bounds. This proves the claimed terminal-lobe refinement, including exclusion of a tangent away from the margin.
