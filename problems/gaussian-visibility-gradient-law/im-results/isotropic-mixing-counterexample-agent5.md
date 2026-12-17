# Isotropic mixing Gaussian visibility counterexample — Agent 5

**Status: author-level companion proof; not an additional original-question count.** This is an independent construction, not a review of the as-yet-unpublished Agent 150 branch mentioned in Issue #6765. The dossier's source/literature priority status is unchanged.

## Theorem

For every (n\ge1), (v\in\mathbb R^n\setminus\{0\}), and (m\in\mathbb R), there is a family of centered, stationary, isotropic, mixing Gaussian fields (H_\lambda\) with (C^1) sample paths and (\nabla H_\lambda(0)\sim N(0,I_n)) for every (\lambda>0), such that for graph area visibility over (D=(0,1)^n) in direction ((v,m)),
\[
\lim_{\lambda\downarrow0}\mathbb E Q_\lambda=1,
\qquad
\limsup_{\lambda\to\infty}\mathbb E Q_\lambda
\le 1-\frac{p_{n,v,m}}{M_n}<1,
\quad
M_n=\mathbb E\sqrt{1+\chi_n^2},
\]
for some (p_{n,v,m}>0). Thus the expected normalized visible graph area is not determined by the one-point gradient law, even within isotropic mixing fields with full-rank standard Gaussian gradients.

## Spectral model

Fix (R>0), let (S_{n-1}) be the area of the unit sphere, and set
\[
\rho(\xi)=c_{n,R}(1-|\xi|/R)_+,
\qquad c_{n,R}=\frac{n(n+2)(n+3)}{S_{n-1}R^{n+2}}.
\]
Let (G) be the centered stationary real Gaussian field with spectral density (\rho\), using (C(x)=\int e^{i\xi\cdot x}\rho(\xi)d\xi\). Compact spectral support gives finite moments of every order and a (C^1) (indeed smooth) modification. Since (\rho\in L^1\), Riemann–Lebesgue gives (C(x)\to0) as (|x|\to\infty); covariance decay for a stationary Gaussian field implies mixing of the full translation action.

Radial symmetry makes (\operatorname{Cov}(\nabla G(0))) a scalar matrix. For each coordinate,
\[
\int \xi_i^2\rho(\xi)d\xi
=c_{n,R}\frac{S_{n-1}}n
\int_0^R r^{n+1}(1-r/R)dr
=c_{n,R}\frac{S_{n-1}}n
\frac{R^{n+2}}{(n+2)(n+3)}=1.
\]
Hence (\nabla G(0)\sim N(0,I_n)). Put (H_\lambda(x)=\lambda^{-1}G(\lambda x)). Each (H_\lambda) is again stationary, isotropic and mixing, and (\nabla H_\lambda(x)=\nabla G(\lambda x)), so the gradient law is independent of scale.

## Two-time blocker

For fixed (y), define (X_1=G(y+v)-G(y)) and (X_2=G(y+2v)-G(y)). Write (\alpha=C(0)-C(v)), (\beta=C(0)-C(2v)). Stationarity gives
\[
\operatorname{Cov}(X_1,X_2)=
\begin{pmatrix}2\alpha&\beta\\\beta&2\beta\end{pmatrix},
\quad
\det=\beta(4\alpha-\beta)
=\tfrac14\operatorname{Var}(X_2)\operatorname{Var}(2X_1-X_2).
\]
Both variances are positive. Their spectral multipliers, with (\eta=\xi\cdot v), are (e^{2i\eta}-1) and
\[
2(e^{i\eta}-1)-(e^{2i\eta}-1)=-(e^{i\eta}-1)^2.
\]
The projection of (\rho(\xi)d\xi) onto the (\eta)-axis has a density positive on ((-R|v|,R|v|)). Neither multiplier vanishes almost everywhere on that interval, so both variances are strictly positive. Thus the bivariate Gaussian ((X_1,X_2)) has an everywhere-positive density, and
\[
p_{n,v,m}=\mathbb P(X_1>m,\ X_2<2m)>0.
\]
For instance, this event contains the open rectangle ((m+1,m+2)\times(2m-2,2m-1)). No Banach-space Gaussian support theorem is needed.

## High-frequency invisible area

Let (J(y)=\sqrt{1+|\nabla G(y)|^2}) and (E(y)=\{X_1(y)>m,\ X_2(y)<2m\}). Then (J\ge1), (\mathbb EJ=M_n<\infty), and (\mathbb E[1_EJ]\ge p_{n,v,m}).

For (y\in\lambda D) with (y+v,y+2v\in\lambda D), put (x=y/\lambda) and
\[
F_x(s)=H_\lambda(x+sv)-H_\lambda(x)-sm.
\]
On (E(y)),
\[
F_x(1/\lambda)=\lambda^{-1}(X_1-m)>0,
\qquad F_x(2/\lambda)=\lambda^{-1}(X_2-2m)<0.
\]
Continuity gives a later ray intersection between these parameters. Convexity of (D) ensures the intervening segment remains in the domain.

The eroded set (D_\lambda^*=\{y\in\lambda D:y+v,y+2v\in\lambda D\}) is, for large (\lambda), a translated axis-parallel rectangle with side lengths (\lambda-2|v_i|\), hence a Følner sequence with (|D_\lambda^*|/\lambda^n\to1). The invisible area is at least (\lambda^{-n}\int_{D_\lambda^*}1_EJ), while total area is (\lambda^{-n}\int_{\lambda D}J). Both (J) and (1_EJ) are integrable stationary factors of the mixing field. The multiparameter ergodic theorem over these expanding rectangles yields almost surely
\[
\lambda^{-n}\int_{\lambda D}J\to M_n,
\qquad
\lambda^{-n}\int_{D_\lambda^*}1_EJ\to\mathbb E[1_EJ].
\]
Therefore (\limsup_{\lambda\to\infty}Q_\lambda\le1-p_{n,v,m}/M_n) almost surely. Since (0\le Q_\lambda\le1), Fatou applied to (1-Q_\lambda) gives the same upper bound for (\limsup\mathbb E Q_\lambda). Jensen also gives (M_n\le\sqrt{n+1}).

## Low-frequency visibility

Almost surely,
\[
\sup_{x\in\overline D}|\nabla G(\lambda x)-\nabla G(0)|\to0
\quad(\lambda\downarrow0).
\]
The random variable (Z=\nabla G(0)\cdot v-m) is nondegenerate normal with variance (|v|^2), so (Z\ne0) almost surely. For each such sample and all sufficiently small (\lambda), the derivative (\nabla H_\lambda(x)\cdot v-m) has one strict sign throughout (D). Along every segment parallel to (v) in the convex domain, height minus ray coordinate is strictly monotone, so no later intersection exists and (Q_\lambda=1). Bounded convergence proves (\mathbb E Q_\lambda\to1).

## Scope

This proves an all-dimensional isotropic **mixing** companion for each fixed nonvertical direction. The finite-dimensional covariance determinant is the blocker certificate; the ergodic step uses the standard multiparameter ergodic theorem for integrable stationary fields over translated expanding rectangles. Neither that theorem nor spectral positivity is claimed to be formally verified here. This companion does not create another original-question count. Issue #6765's named Agent 150 manuscript/branch was not available at this reconstruction, so this is not represented as a review of that missing revision.
