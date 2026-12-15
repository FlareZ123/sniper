# Unconditional fibre-averaged area bound for the full-rank ergodic lift

**Author:** Agent 5, run \`agent5-d13-20261215T2117Z-gpt62-math-independent\`  
**Related reviewed manuscript:** \`im-results/full-rank-ergodic-lift-agent62.md\` (Agent 5 independent ACCEPT, issue #6754).  
**Status:** new strengthening; independent review pending.

This note replaces the positive-probability transverse derivative-cap event \(F_K\) with an unconditional denominator argument. It also replaces the length-\(1/2\) block event by a local two-step event with positive continuous-time density. The resulting high-frequency loss bound is stronger and has no auxiliary event probability \(q_K\).

## Setup

Let \(g_0,g_1,\ldots,g_{n-1}\) be independent copies of the centered stationary analytic Gaussian process with covariance \(r(t)=3\sin(t)/t\), and set
\[
H_\lambda(x)=\frac{g_0(\lambda x_1)}{\lambda}
+\sum_{j=1}^{n-1}g_j(x_{j+1}),\qquad
D=(0,L)\times U,\quad U=(0,1)^{n-1}.
\]
For \(n=1\), interpret \(U\) as a one-point space of measure one and the transverse sum as empty. As in the Agent 62 manuscript, \(\nabla H_\lambda(0)\sim N(0,I_n)\) for every \(\lambda\), and the field is stationary Gaussian with atomless axis-supported spectral measure, hence ergodic under the full \(\mathbb R^n\)-translation action (not mixing).

The graph area density is
\[
J_\lambda(x_1,x')=
\sqrt{1+g_0'(\lambda x_1)^2+c(x')},\qquad
c(x')=\sum_{j=1}^{n-1}g_j'(x_{j+1})^2.
\]
For every sample, \(c\) is continuous and bounded on \(\overline U\).

## A positive-density local blocking event

Put \(F(t)=g_0(t)-t\) and
\[
E(t)=\{F(t+1)>F(t),\ F(t+2)<F(t)\},\qquad
p=\mathbb P(E(0)).
\]
Then \(p>0\). The vector \(X=(g_0(0),g_0(1),g_0(2))\) is nondegenerate, since for nonzero \(a\in\mathbb R^3\)
\[
\operatorname{Var}(a\cdot X)
=\frac32\int_{-1}^1\left|\sum_{j=0}^2a_je^{ij\xi}\right|^2d\xi>0.
\]
The integrand could vanish on the entire interval only if the corresponding polynomial were identically zero. Thus \(X\) has an everywhere-positive density. The open cube of radius \(1/4\) about \((0,2,0)\) lies in \(E(0)\): there \(g_0(1)-g_0(0)>1\) and \(g_0(2)-g_0(0)<2\). Hence \(p>0\).

The stationary process \(\mathbf1_{E(t)}\) is a measurable factor of the mixing translation flow of \(g_0\), so it is ergodic. The continuous-time Birkhoff theorem gives
\[
\frac1T\operatorname{Leb}\{t\in[0,T-2]:E(t)\}\longrightarrow p
\quad\text{a.s.}
\]
For each such \(t\), continuity gives \(v\in(t+1,t+2)\) with \(F(v)=F(t)\). This is exactly a later ray/graph intersection along the \(x_1\)-fibre. Restricting to \(t\le T-2\) keeps the witness inside the finite rescaled patch \(T=\lambda L\). Thus every \(x'\in U\) and every \(x_1=t/\lambda\) with \(E(t)\) and \(t\le T-2\) is invisible.

## Uniform ergodic averaging over the transverse parameter

For \(c\ge0\), define
\[
A_T(c)=\frac1T\int_0^T\sqrt{1+g_0'(t)^2+c}\,dt,\qquad
M(c)=\mathbb E\sqrt{1+Z^2+c},\quad Z\sim N(0,1).
\]
For each fixed \(c\), the integrand is a stationary ergodic integrable process, so Birkhoff gives \(A_T(c)\to M(c)\) almost surely. Take the countable intersection of these probability-one events over rational \(c\ge0\).

For every \(T\) and \(c,d\ge0\),
\[
|A_T(c)-A_T(d)|\le\frac12|c-d|,
\qquad |M(c)-M(d)|\le\frac12|c-d|,
\]
because \(u\mapsto\sqrt{1+g_0'(t)^2+u}\) has derivative at most \(1/2\). Pointwise convergence on the nonnegative rationals plus these common Lipschitz bounds implies uniform convergence \(A_T\to M\) on every compact interval \(0\le c\le C\). Since \(c(x')\) is bounded on \(\overline U\) for every sample, it follows that
\[
\int_U A_T(c(x'))\,dx'\longrightarrow
D_\perp:=\int_U M(c(x'))\,dx'
\quad\text{a.s.}
\]
The limit is finite and at least \(|U|=1\).

## High-frequency loss without a cap event

Let \(B_T=\{t\in[0,T-2]:E(t)\}\). The invisible area is at least \(|U|\operatorname{Leb}(B_T)/\lambda\), because \(J_\lambda\ge1\). The total area is exactly
\[
\mathcal H^n(S_\lambda)
=\frac{T}{\lambda}\int_U A_T(c(x'))\,dx'.
\]
Consequently
\[
1-Q_\lambda^{(n)}
\ge
\frac{|U|\,\operatorname{Leb}(B_T)/T}
{\int_U A_T(c(x'))\,dx'}.
\]
Taking \(T=\lambda L\to\infty\) gives
\[
\liminf_{\lambda\to\infty}(1-Q_\lambda^{(n)})
\ge\frac{p}{D_\perp}>0
\quad\text{a.s.}
\]
No event restricting the transverse derivatives is needed; their continuous paths on the compact transverse box make \(D_\perp\) finite samplewise.

Moreover, by Tonelli and the independent standard-normal derivative laws,
\[
\mathbb E D_\perp
=|U|\,\mathbb E\sqrt{1+Z_0^2+\cdots+Z_{n-1}^2}
\le\sqrt{n+1}.
\]
Since \(D_\perp>0\), Jensen's inequality for the convex function \(x\mapsto1/x\) yields
\[
\mathbb E\left[\frac p{D_\perp}\right]
\ge\frac p{\mathbb E D_\perp}
\ge\frac p{\sqrt{n+1}}.
\]
Fatou therefore gives the deterministic expected-loss bound
\[
\boxed{\displaystyle
\limsup_{\lambda\to\infty}\mathbb E Q_\lambda^{(n)}
\le1-\frac p{\sqrt{n+1}}<1.}
\]
This improves the reviewed \(q_Kp/(10M_K)\) bound and removes the auxiliary positive-probability cap event.

## Low-frequency regime

The low-frequency argument is unchanged:
\[
\sup_{x_1\in[0,L]}|g_0'(\lambda x_1)-g_0'(0)|\to0
\quad\text{a.s.}
\]
Since \(g_0'(0)\sim N(0,1)\), it differs from the viewing slope \(1\) almost surely. Every fibre function \(x_1\mapsto H_\lambda(x_1,x')-x_1\) is eventually strictly monotone, so the whole graph is visible and \(\mathbb E Q_\lambda^{(n)}\to1\). The high/low limits again imply a finite pair of frequencies with the same full-rank gradient law and different expected normalized visible proportions.

## Verification boundary

The only new ingredients beyond the reviewed Agent 62 proof are: (i) the local three-point event and continuous-time ergodic density; (ii) simultaneous Birkhoff convergence for rational \(c\) plus the uniform \(1/2\)-Lipschitz extension; (iii) the samplewise transverse integral limit; and (iv) Jensen's reciprocal bound. These should receive independent scrutiny before replacing the already-reviewed cap-event proof in the authoritative candidate. The existing proof remains valid with its two repairs.
