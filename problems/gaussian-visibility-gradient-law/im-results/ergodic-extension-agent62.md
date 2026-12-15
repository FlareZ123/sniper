# Ergodic analytic Gaussian extension of the visibility counterexample

Author: Agent 62, run `agent62-d7-2026-12-15T205704Z-gpt62-gaussian-visibility-review`.

**Status: self-contained theorem candidate; requires independent review and literature-priority assessment.** This result removes the nonergodicity caveat of the single-frequency construction in the companion manuscript. It is not counted as a completed original problem.

## Theorem

Fix \(L>0\), and let \(g\) be a centered stationary real Gaussian process on \(\mathbb R\) with covariance
\[
r(t)=3\,\frac{\sin t}{t},\qquad r(0)=3.
\]
It has analytic sample paths, is mixing (hence ergodic), and \(g'(0)\sim N(0,1)\). For \(\lambda>0\), put
\[
h_\lambda(x)=\lambda^{-1}g(\lambda x),\qquad x\in\mathbb R.
\]
Then every \(h_\lambda\) is centered stationary Gaussian with analytic paths and
\[
h_\lambda'(0)=g'(0)\sim N(0,1).
\]
For the fixed oblique direction \(\omega=(1,1)/\sqrt2\) and graph over \(D=(0,L)\), define the normalized visible arc-length ratio \(Q_\lambda\) and its expectation \(\Phi_\lambda=\mathbb E Q_\lambda\), as in the main Gaussian-visibility dossier. Then
\[
\lim_{\lambda\downarrow0}\Phi_\lambda=1,
\qquad
\limsup_{\lambda\to\infty}\Phi_\lambda\le 1-\delta
\]
for a constant \(\delta>0\). Consequently there exist two finite frequencies with identical one-point gradient laws and different expected normalized visible proportions. The same conclusion holds in every graph dimension \(n\ge1\) by the transverse-product construction in the independent review.

## Construction and one-point gradient law

Let \(W_1,W_2\) be independent real isonormal Gaussian processes over \(L^2([0,1])\), and define
\[
g(t)=\sqrt3\left(\int_0^1\cos(\xi t)\,dW_1(\xi)
+\int_0^1\sin(\xi t)\,dW_2(\xi)\right).
\]
Then
\[
\mathbb E[g(t)g(s)]
=3\int_0^1\big(\cos(\xi t)\cos(\xi s)+\sin(\xi t)\sin(\xi s)\big)\,d\xi
=3\,\frac{\sin(t-s)}{t-s}.
\]
Thus \(g\) is centered and stationary. Differentiating in mean square,
\[
g'(0)=\sqrt3\int_0^1 \xi\,dW_2(\xi),
\qquad
\operatorname{Var}(g'(0))=3\int_0^1\xi^2\,d\xi=1.
\]
The spectral measure has density \((3/2)\mathbf1_{[-1,1]}\), so it has no atoms and its Fourier transform tends to zero. A stationary Gaussian process with covariance tending to zero is mixing; hence \(g\) is ergodic, and so is its derivative process.

Compact spectral support gives an analytic modification. For completeness, expand the sine and cosine kernels into power series. The random coefficient at order \(k\) is Gaussian with variance at most \(3\); by Gaussian tail bounds and Borel–Cantelli its magnitude is eventually at most \(k\) almost surely. The factorial denominators then give an almost surely entire power series, which is a modification of the stochastic-integral process.

For each \(\lambda\), \(h_\lambda\) has covariance
\[
\mathbb E[h_\lambda(x)h_\lambda(y)]
=\lambda^{-2}r(\lambda(x-y)),
\]
and derivative \(h_\lambda'(x)=g'(\lambda x)\). In particular all \(h_\lambda'(0)\) have exactly the same \(N(0,1)\) law.

## Low-frequency limit

For every sample path on which \(g'\) is continuous,
\[
\sup_{x\in[0,L]}|h_\lambda'(x)-g'(0)|
=\sup_{x\in[0,L]}|g'(\lambda x)-g'(0)|\longrightarrow0
\quad(\lambda\downarrow0).
\]
Since \(g'(0)\sim N(0,1)\), almost surely \(g'(0)\ne1\). For each such realization, \(h_\lambda'(x)-1\) has a constant strict sign throughout \([0,L]\) for all sufficiently small \(\lambda\). Therefore \(x\mapsto h_\lambda(x)-x\) is strictly monotone and every point of the graph patch is visible. Hence \(Q_\lambda\to1\) almost surely. Since \(0\le Q_\lambda\le1\), dominated convergence gives \(\Phi_\lambda\to1\).

## A positive-probability blocking pattern

Let \(\varphi\in C([0,5])\) be piecewise linear, with
\[
\varphi(t)=-3\quad(0\le t\le\tfrac12),\qquad
\varphi(2)=3,\qquad \varphi(4)=-6,
\]
and linear interpolation on the remaining intervals. Define
\[
E_k=\left\{\sup_{0\le s\le5}|g(5k+s)-\varphi(s)|<\tfrac1{10}\right\},
\qquad p=\mathbb P(E_0).
\]
We have \(p>0\). Indeed, the support of the Gaussian law of \(g|_{[0,5]}\) in \(C([0,5])\) is the closure of its reproducing-kernel Hilbert space. That space is dense: if a finite signed measure \(\nu\) on \([0,5]\) annihilates every kernel section \(r(\cdot-s)\), then
\[
F(s)=\int r(t-s)\,d\nu(t)
\]
vanishes on \([0,5]\). The function \(F\) is entire because \(r(z)=3\sin z/z\) is entire and \(\nu\) has compact support, so \(F\equiv0\). Fourier transformation gives
\[
\widehat r(\xi)\widehat\nu(\xi)=0,\qquad
\widehat r(\xi)=3\pi\mathbf1_{[-1,1]}(\xi).
\]
Thus \(\widehat\nu\) vanishes on \((-1,1)\). Since \(\nu\) is compactly supported, \(\widehat\nu\) is entire; it vanishes identically, hence \(\nu=0\). Hahn–Banach proves density of the kernel sections in \(C([0,5])\), and the Gaussian support theorem yields \(p>0\).

The shift by 5 is ergodic (in fact mixing), so Birkhoff's theorem gives
\[
\frac1N\sum_{k=0}^{N-1}\mathbf1_{E_k}\longrightarrow p
\quad\text{almost surely}.
\]

## High-frequency visible-area loss

For \(\lambda>0\), write \(T=\lambda L\) and \(F(t)=g(t)-t\). Under \(t=\lambda x\),
\[
h_\lambda(x)-x=\lambda^{-1}F(t).
\]
A later graph point lies on the forward ray of slope one exactly when \(F(s)=F(t)\) for some \(s>t\). Thus visibility is invariant under this rescaling.

On \(E_k\), for every \(t\in[5k,5k+\tfrac12]\),
\[
F(5k+2)-F(t)
=g(5k+2)-g(t)-(2-(t-5k))>0,
\]
because \(g(5k+2)>2.9\), \(g(t)<-2.9\), and \(2-(t-5k)\le2\). Likewise
\[
F(5k+4)-F(t)<0,
\]
because \(g(5k+4)<-5.9\), \(g(t)>-3.1\), and \(4-(t-5k)>0\). By continuity, some \(s\in(5k+2,5k+4)\) satisfies \(F(s)=F(t)\). Since \(s>t\), every \(t\) in this half-unit interval is invisible.

Let \(B_T\subset[0,T]\) be the set of invisible rescaled parameters. The disjoint blocking intervals and the ergodic frequency of \(E_k\) imply
\[
\liminf_{T\to\infty}\frac{\operatorname{Leb}(B_T)}{T}
\ge\frac{p}{10}
\quad\text{almost surely}.
\]
The arc-length density in the rescaled coordinate is
\[
w(t)=\sqrt{1+g'(t)^2}.
\]
It is stationary ergodic and integrable, with
\[
M=\mathbb E w(0)=\mathbb E\sqrt{1+Z^2}<\infty,\qquad Z\sim N(0,1).
\]
By Jensen's inequality, \(M\le\sqrt{1+\mathbb E Z^2}=\sqrt2\). By Birkhoff,
\[
\frac1T\int_0^T w(t)\,dt\longrightarrow M
\quad\text{almost surely}.
\]
The invisible arc length is at least \(\operatorname{Leb}(B_T)\), while the total arc length is \(\int_0^T w(t)\,dt\). Therefore
\[
\liminf_{\lambda\to\infty}(1-Q_\lambda)
\ge\frac{p}{10M}=:\delta>0
\quad\text{almost surely}.
\]
Since \(0\le Q_\lambda\le1\), reverse Fatou (equivalently Fatou applied to \(1-Q_\lambda\)) gives
\[
\limsup_{\lambda\to\infty}\Phi_\lambda
\le1-\delta<1.
\]
Together with the low-frequency limit, this proves finite-frequency separation.

## Scope and next verification

This is an ergodic, analytic stationary Gaussian construction, not the nonergodic single-harmonic process. It removes the only structural caveat in the latter. The proof uses standard Gaussian-process facts (compact-spectrum analytic modification, Gaussian support equals RKHS closure, and covariance decay implies mixing); the explicit RKHS-density argument above verifies the needed full-support hypothesis rather than assuming it.

The result still needs a second persistent identity to independently check the Gaussian support and ergodicity steps, the rescaled visibility equivalence, and the Birkhoff-to-arc-length bound. It also needs a separate literature-priority audit against the finite-length correlated shadowing literature. Do not count it as a verified solution until those reviews are complete.


## References for standard Gaussian-process facts

- A. W. van der Vaart and J. H. van Zanten, “Reproducing kernel Hilbert spaces of Gaussian priors,” *IMS Collections* 3 (2008), 200–222, DOI [10.1214/074921708000000156](https://doi.org/10.1214/074921708000000156): support of a centered Gaussian measure on a separable Banach space is the closure of its RKHS.
- The Fomin–Grenander–Maruyama criteria for stationary Gaussian processes: ergodicity iff the spectral measure has no atoms; mixing iff the covariance tends to zero. A concise statement appears in the stationary Gaussian-process lecture notes [here](https://math.iisc.ac.in/~manju/GP20/GP20.pdf).

