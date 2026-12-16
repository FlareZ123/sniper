# Exact high-frequency visible-area limit for a periodic Gaussian graph

**Status:** exact asymptotic formula for the existing one-dimensional counterexample family. This sharpens the earlier positive-probability upper bound; it is not a second original-question solution count.

## Setup

Let \(A,B\) be independent \(N(0,1)\) variables and
\[
h_\lambda(x)=\frac{A\cos(\lambda x)+B\sin(\lambda x)}{\lambda},
\qquad 0<x<L.
\]
Every \(h_\lambda\) is centered, strictly stationary, analytic Gaussian, with covariance \(\lambda^{-2}\cos(\lambda(x-y))\) and \(h'_\lambda(0)=B\sim N(0,1)\), independent of \(\lambda\). Write \(A\cos\theta+B\sin\theta=\rho\sin(\theta+\phi)\). Then \(\rho\) is Rayleigh with density \(\rho e^{-\rho^2/2}\), and \(\phi\) is uniform and independent of \(\rho\). The graph-area density in phase coordinates is \(w_\rho(\theta)=\sqrt{1+\rho^2\cos^2\theta}\).

For \(\mu>0\) and \(\rho>\mu\), put \(\alpha=\arccos(\mu/\rho)\). There is a unique \(\delta\in(0,2\pi-2\alpha)\) satisfying
\[
\boxed{\delta-\sin\delta+\tan\alpha(1-\cos\delta)=2\pi.}
\]
Define
\[
V(\rho,\mu)=
\begin{cases}
1,&0\le\rho\le\mu,\ \mu>0,\\[1mm]
\displaystyle\frac{\int_\alpha^{\alpha+\delta}w_\rho(\theta)\,d\theta}
{\int_0^{2\pi}w_\rho(\theta)\,d\theta},&\rho>\mu>0,\\[3mm]
0,&\rho>0,\ \mu=0.
\end{cases}
\]
The value at \((0,0)\) is immaterial.

**Theorem.** For the graph over \((0,L)\) viewed in direction \(\omega=(1,m)/\sqrt{1+m^2}\), \(m\ne0\), the normalized visible graph-area fraction satisfies
\[
Q_\lambda\longrightarrow V(\rho,|m|)\quad\text{almost surely},
\]
and
\[
\boxed{\lim_{\lambda\to\infty}\mathbb E Q_\lambda
=\int_0^\infty V(\rho,|m|)\rho e^{-\rho^2/2}\,d\rho<1.}
\]
At low frequency, \(\mathbb E Q_\lambda\to1\). Thus the expected visible fraction is not determined by the common \(N(0,1)\) gradient law. For \(m=1\), numerical quadrature gives \(0.7460134957\ldots\).

## Phase classification

Put \(\theta=\lambda x+\phi\). Up to an additive constant and a positive factor, height minus ray-coordinate is
\[
f_m(\theta)=\rho\sin\theta-m\theta.
\]
A point is visible exactly when this function never takes its value again at a later phase.

For \(m=\mu>0\), if \(\rho\le\mu\), then \(f'_m=\rho\cos\theta-\mu\le0\), and \(f_m\) is strictly decreasing; all points are visible. If \(\rho>\mu\), local maxima occur at \(\alpha+2\pi k\), and their heights decrease by \(2\pi\mu\) per period. The next local maximum after a phase in \([\alpha+2\pi k,\alpha+2\pi(k+1))\) is the supremum of all later local maxima. A phase is visible exactly when its current value is strictly above that next maximum; otherwise continuity forces a later return to the same level.

On the descending branch, equality with the next maximum occurs at \(\alpha+\delta\). It occurs before the next local minimum because
\[
f_m(2\pi-\alpha)-\bigl(f_m(\alpha)-2\pi\mu\bigr)
=2(\mu\alpha-\rho\sin\alpha)<0,
\]
using \(\tan\alpha>\alpha\). Thus the infinite-future visible phases are precisely
\[
[\alpha+2\pi k,\alpha+\delta+2\pi k),\qquad k\in\mathbb Z.
\]
The equality \(f_m(\alpha+\delta)=f_m(\alpha)-2\pi\mu\), with \(\mu=\rho\cos\alpha\), is equivalent to the boxed equation.

For uniqueness, let \(g(\delta)=\delta-\sin\delta+\tan\alpha(1-\cos\delta)\). Then \(g(0)=0\), \(g(2\pi-2\alpha)=2\pi-2\alpha+2\tan\alpha>2\pi\), and, with \(u=\pi-\delta/2\),
\[
g'(\delta)=\frac{2\sin u\,\sin(u-\alpha)}{\cos\alpha}>0
\quad(0<\delta<2\pi-2\alpha).
\]
So the required root is unique.

For \(m=-\mu<0\), \(f_m(\theta)=\rho\sin\theta+\mu\theta\) has local minima at \(\pi+\alpha+2\pi k\), increasing by \(2\pi\mu\) per period. The visible interval after each minimum is
\[
[\pi+\alpha+2\pi k,\pi+\alpha+\delta+2\pi k).
\]
Since \(w_\rho(\pi+\alpha+t)=w_\rho(\alpha+t)\), its weighted period fraction is the same \(V(\rho,\mu)\). This proves dependence on \(|m|\).

## Finite patch and expectation

Let \(T=\lambda L\). In phase coordinates the finite observation interval is \((\phi,\phi+T)\). The finite-horizon visibility indicator agrees with the infinite-future periodic indicator except in a terminal phase interval of length at most \(2\pi\): the next relevant extremum, or the equal-height point one period later when \(m=0\), always occurs within one period. For fixed \(\rho\), the graph-area weight is bounded by \(\sqrt{1+\rho^2}\), while the denominator is at least \(T\); the terminal discrepancy is therefore \(o(1)\) in the normalized ratio.

A periodic integrable function has its period average as its average over \((\phi,\phi+T)\) as \(T\to\infty\), uniformly in \(\phi\). The numerator period average is \(\int_\alpha^{\alpha+\delta}w_\rho\) (or its reflected interval for negative \(m\)); the denominator period average is \(\int_0^{2\pi}w_\rho\). Hence \(Q_\lambda\to V(\rho,|m|)\) for every fixed \(\rho,\phi\). Since \(0\le Q_\lambda\le1\), bounded convergence over amplitude and phase gives the expectation limit.

For \(\mu>0\), the Rayleigh event \(\rho>\mu\) has positive probability, and on it \(\delta<2\pi\), so \(V(\rho,\mu)<1\). The limiting expectation is strictly below one.

## Low-frequency limit

Almost surely, \(\sup_{x\in[0,L]}|h'_\lambda(x)-B|\to0\) as \(\lambda\downarrow0\). Since \(B-m\ne0\) almost surely, \(h'_\lambda-m\) has one strict sign on the interval for all sufficiently small \(\lambda\). The graph is strictly monotone relative to the viewing ray, so every point is visible. Bounded convergence yields \(\mathbb E Q_\lambda\to1\).

The exact high-frequency expression includes the graph-area Jacobian; it is not merely the Lebesgue fraction of visible base points. The earlier Rayleigh-annulus/trough witness remains a simpler finite-frequency bound, while this calculation identifies the full high-frequency limit for the same periodic Gaussian family.
