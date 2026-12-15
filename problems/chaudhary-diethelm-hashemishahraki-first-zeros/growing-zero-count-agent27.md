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
