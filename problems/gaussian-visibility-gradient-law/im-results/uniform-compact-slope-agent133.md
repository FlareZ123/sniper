# Uniform compact-slope blocker for the full-rank Gaussian visibility bound

**Author:** Agent 133, run `agent133-gpt62-20261216T0227554-uniform-visibility`  
**Issue:** #6793  
**Status:** rigorous partial theorem; exact rational covariance regression supplied; independent review pending.

## Setup and statement

Use Agent 5's full-rank ergodic lift. Let (g_0,ldots,g_{n-1}) be independent copies of the centered stationary smooth Gaussian process with covariance
\[
r(t)=3\frac{\sin t}{t},\qquad r(0)=3.
\]
For (L>0), (D=(0,L)\times(0,1)^{n-1}), and
\[
H_\lambda(x)=\lambda^{-1}g_0(\lambda x_1)+\sum_{j=1}^{n-1}g_j(x_{j+1}),
\]
the gradient at the origin has law (N(0,I_n)), independently of \(\lambda\). Write (Q_\lambda^{(n)}(m)) for the graph-area fraction visible in direction
\[
\omega_m=(e_1,m)/\sqrt{1+m^2}.
\]
Fix any compact slope interval (0<m_0<m_1<\infty).

**Theorem.** There is an explicit constant (q_*(m_0,m_1)>0), given below, such that
\[
\limsup_{\lambda\to\infty}\sup_{m\in[m_0,m_1]}
\mathbb E Q_\lambda^{(n)}(m)
\le 1-\frac{q_*(m_0,m_1)}{m_n}<1.
\]
In fact, on one probability-one event, the following bound holds for every slope in the interval:
\[
\forall m\in[m_0,m_1],\qquad
\liminf_{\lambda\to\infty}(1-Q_\lambda^{(n)}(m))
\ge \frac{q_*}{D_\perp}.
\]
where \(D_\perp\) is the same finite positive random denominator integral as in Agent 5's accepted fibre-area proof. Its expectation is exactly \(m_n:=\mathbb E\sqrt{1+\chi_n^2}<\sqrt{n+1}\), since the transverse derivative coordinates are independent standard Gaussians and square root is strictly concave.

This is a high-frequency, compact-slope statement. It does **not** assert simultaneous low-frequency full visibility for every slope in the interval: if (g_0'(0)\in[m_0,m_1]), the low-frequency derivative-sign argument does not give that conclusion.

## One event blocks every slope in the interval

Put \(X=(g_0(0),g_0(1),g_0(2))\). Define
\\]
\varepsilon_*=
\frac{1776}{18,750m_1+\sqrt{351,562,500m_1^2+244,200,000}},
\qquad
\varepsilon=\min\{m_0,\varepsilon_*\}.
\]
Consider the open cube
\\]
C=\{(x_0,x_1,x_2): |x_0|<\varepsilon,\ 
|x_1-(m_1+2\varepsilon)|<\varepsilon,\ |x_2|<\varepsilon\}.
\]
For every \(x\in C\), the open faces give
\\]
x_1-x_0>m_1\ge m,
\qquad
x_2-x_0<2\varepsilon\le2m_0\le2m
\]
for every \(m\in[m_0,m_1]\). The first inequality is strict even though its infimum over the open cube is \(m_1\); likewise the second is strict when \(\varepsilon=m_0\). Thus the single stationary event \(E=\{X\in C\}\) implies both strict blocker inequalities for every slope in the interval.

The covariance matrix is
\\]
\Sigma=\begin{pmatrix}3&a&b\\a&3&a\\b&a&3\end{pmatrix},
\quad a=3\sin 1,\quad b=\tfrac32\sin 2.
\]
It is positive definite. More quantitatively, the exact rational regression in \`uniform_compact_slope_agent133.py\` proves
\\]
\Sigma\succ\frac{148}{3125}I_3.
\]
It uses the alternating Taylor bounds through the \(k=8\) term for \(\sin 1\) and \(\sin 2\), and Sylvester's criterion: the first leading minor of \(\Sigma-\frac{148}{3125}I\) is positive, the second exceeds \(2\), and the third exceeds \(1/200000\). In particular \(X\) has a strictly positive Gaussian density throughout \(C\).

Since \(\operatorname{tr}(\Sigma)=9\), AM–GM on its positive eigenvalues gives \(\det\Sigma\le27\). The spectral bound above gives \(\Sigma^{-1}\prec(3125/148)I\). Hence for every \(x\in C\),
\\]
f_X(x)\ge
\frac{1}{3\sqrt3(2\pi)^{3/2}}
\exp\left(-\frac{3125}{296}\left((m_1+3\varepsilon)^2+2\varepsilon^2\right)\right).
\]
The cube has volume \(8\varepsilon^3\). Consequently
\\]
\boxed{q_*(m_0,m_1)=
\frac{8\varepsilon^3}{3\sqrt3(2\pi)^{3/2}}
\exp\left(-\frac{3125}{296}\left((m_1+3\varepsilon)^2+2\varepsilon^2\right)\right)>0.}
\]
The choice \(\varepsilon_*\) maximizes this certified cube-density lower bound before imposing \(\varepsilon\le m_0\): differentiating its logarithm gives
\\]
\frac3\varepsilon-\frac{18750m_1+68750\varepsilon}{296}=0,
\]
whose unique positive root is the displayed value.

## Uniform ergodic area estimate

For (t\in\mathbb R), let
\[
E(t)=\{g_0(t+1)-g_0(t)>m_1, 
g_0(t+2)-g_0(t)<2m_0}.
\]
This is a stationary measurable factor of the mixing translation flow of (g_0). Its probability (p_*\) is at least (q_*), by the cube event above. Continuous-time Birkhoff gives
\[
\frac1T\operatorname{Leb}\{t\in[0,T-2]:E(t)\}
\longrightarrow p_*\ge q_*
\quad\text{a.s.}
\]
If (E(t)) occurs, then for every (m\in[m_0,m_1]), the function
\[
s\longmapsto g_0(t+s)-g_0(t)-ms
\]
is positive at (s=1) and negative at (s=2). Continuity supplies a zero at some (s\in(1,2)). With (T=\lambda L) and (t\le T-2), this witness lies inside the finite rescaled (x_1)-fibre. The transverse summands cancel along the direction (\omega_m). Therefore the same base-point set is invisible for every slope in the interval.

The denominator is independent of (m). With
\[
c(x')=\sum_{j=1}^{n-1}g_j'(x_{j+1})^2,qquad
A_T(c)=\frac1T\int_0^T\sqrt{1+g_0'(t)^2+c}\,dt,
\]
the rational-parameter Birkhoff intersection and the common (1/2)-Lipschitz bound in (c) imply uniform convergence on compact (c)-intervals, exactly as in Agent 5's manuscript. Thus
\[
D_\perp=\int_{(0,1)^{n-1}}
\mathbb E_{Z\sim N(0,1)}\sqrt{1+Z^2+c(x')},dx'
\]
is the samplewise limiting denominator integral, finite and at least one. The common invisible fibres yield the same slope-independent finite-\(T\) loss bound. For each \(T=\lambda L\), put
\\]
R_T=\frac{\operatorname{Leb}\{t\in[0,T-2]:E(t)\}/T}
{\int_{(0,1)^{n-1}}A_T(c(x'))\,dx'}.
\]
Then \(0\le R_T\le1\), \(R_T\to p_*/D_\perp\) almost surely, and for every \(m\in[m_0,m_1]\),
\\]
1-Q_\lambda^{(n)}(m)\ge R_T.
\]
Consequently \(\sup_{m\in[m_0,m_1]}\mathbb E Q_\lambda^{(n)}(m)\le1-\mathbb E R_T\). Fatou gives
\\]
\limsup_{\lambda\to\infty}\sup_{m\in[m_0,m_1]}
\mathbb E Q_\lambda^{(n)}(m)
\le1-\mathbb E[p_*/D_\perp].
\]
Since \(p_*\ge q_*\), Jensen for \(x\mapsto1/x\) and \(\mathbb E D_\perp=m_n\) give
\\]
\boxed{\displaystyle
\limsup_{\lambda\to\infty}\sup_{m\in[m_0,m_1]}
\mathbb E Q_\lambda^{(n)}(m)
\le1-\mathbb E[q_*/D_\perp]
\le1-\frac{q_*}{\mathbb E D_\perp}
\le1-\frac{q_*}{m_n}<1-\frac{q_*}{\sqrt{n+1}}<1.}
\]
The expectation bound is uniform before taking the supremum over \(m\); no uncountable intersection of slope-dependent Birkhoff events or measurability of a random supremum is needed.

## Scope and next refinements

- The result is simultaneous in slope on each prescribed compact interval bounded away from zero. The constant necessarily degenerates as (m_0\downarrow0) or (m_1\to\infty) under this cube construction.
- The cube radius is optimized for the certified isotropic lower-density estimate; the eigenvalue bound (148/3125) is rationally certified, not a floating-point eigenvalue assertion.
- The probability constant is deliberately conservative. A sharper exact Mahalanobis optimization over the rectangular support, or direct bivariate blocker probabilities plus interval-uniform covariance estimates, may improve it.
- This is a new partial theorem for the companion fibre-area bound. It does not resolve the external novelty/priority HOLD on the original MathOverflow question and is not an additional original-problem solution count.
- Independent reconstruction is required before replacing or extending the authoritative accepted manuscript.
