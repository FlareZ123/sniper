# Finite-range dependent isotropic Gaussian visibility counterexample — Agent 5

**Status: author-level strengthening of the mixing companion; not an additional original-question count.** The construction below replaces a merely mixing Gaussian field by a finite-range-dependent one. It is independent of the missing Agent 150 revision in Issue #6765.

## Theorem

For every $n\ge1$, $v\in\mathbb R^n\setminus\{0\}$, and $m\in\mathbb R$, there exists a family of centered stationary isotropic Gaussian fields $H_\lambda$, each with finite-range dependence and $C^1$ sample paths, such that $\nabla H_\lambda(0)\sim N(0,I_n)$ for every $\lambda>0$, but for graph area visibility over $D=(0,1)^n$ in direction $(v,m)$,
$$
\lim_{\lambda\downarrow0}\mathbb E Q_\lambda=1,
\qquad
\limsup_{\lambda\to\infty}\mathbb E Q_\lambda
\le1-\frac{p_{n,v,m}}{M_n}<1,
\quad M_n=\mathbb E\sqrt{1+\chi_n^2},
$$
with $p_{n,v,m}>0$. Thus the gradient law does not determine expected normalized visible graph area even among isotropic finite-range-dependent Gaussian fields with full-rank standard Gaussian gradients.

For precision, let
$
V_\lambda(x)=\mathbf 1\{\text{there is no }s>0\text{ with }x+sv\in D\text{ and }H_\lambda(x+sv)=H_\lambda(x)+sm\},
$
and define the normalized visible graph area by
$
Q_\lambda=\frac{\int_D V_\lambda(x)\sqrt{1+|\nabla H_\lambda(x)|^2}\,dx}{\int_D\sqrt{1+|\nabla H_\lambda(x)|^2}\,dx}.
$

## Joint measurability of the blocked set

For completeness, the visibility indicator is jointly measurable in the sample and base point. Fix the jointly measurable continuous version of the field and write
\[
F_x(s)=H_\lambda(x+sv)-H_\lambda(x)-sm.
\]
For rational numbers $0<a<b$, let
\[
A_{a,b}=\left\{(\omega,x):x,x+av,x+bv\in D,\ 
\inf_{q\in\mathbb Q\cap[a,b]}|F_x(q,\omega)|=0\right\}.
\]
Each $A_{a,b}$ is measurable because the infimum is countable. Convexity of $D$ ensures that if the two endpoints lie in $D$, the intervening segment does also; continuity makes the rational infimum equal to the minimum over $[a,b]$. Thus membership in $A_{a,b}$ is equivalent to a root on that segment. Conversely, if a later root occurs at $s_0>0$ with $x+s_0v\in D$, openness of $D$ gives rational $0<a<s_0<b$ sufficiently close to $s_0$ with both endpoints in $D$. Hence the blocked set is exactly $\bigcup_{a,b\in\mathbb Q,\,0<a<b}A_{a,b}$. It is jointly measurable, and so are $V_\lambda$ and $Q_\lambda$.

## Finite-range Gaussian field

Choose a nonzero, nonconstant, radial $\phi\in C_c^\infty(\mathbb R^n)$, supported in the unit ball, with $\phi\ge0$ and $\int\phi>0$; for example
$$
\phi(x)=
\begin{cases}
\exp\big(-1/(1-|x|^2)\big),&|x|<1,\\
0,&|x|\ge1.
\end{cases}
$$
Let $W$ be real white noise on $\mathbb R^n$, viewed as an isonormal Gaussian process over $L^2(\mathbb R^n)$. Set
$$
s_n^2=\frac1n\int_{\mathbb R^n}|\nabla\phi(z)|^2dz>0,
\qquad
G(x)=s_n^{-1}W(\phi(x-\cdot)).
$$
Then $G$ is centered Gaussian and
$$
C(h)=\mathbb E[G(h)G(0)]
=s_n^{-2}\int\phi(z+h)\phi(z)dz.
$$
Radiality of $\phi$ makes $C$ radial, so $G$ is stationary and isotropic. Its covariance vanishes for $|h|>2$, because the translated kernel supports are disjoint. More strongly, if two index sets have distance greater than $2$, the white-noise regions on which their field values depend are disjoint, so the generated Gaussian sigma-fields are independent. Thus $G$ is finite-range dependent (range $2$), hence mixing and ergodic.

The map $x\mapsto\phi(x-\cdot)$ is smooth as an $L^2$-valued map, with derivatives of all orders. For every multi-index $\alpha$, Gaussian increments satisfy
$$
\mathbb E|\partial^\alpha G(x)-\partial^\alpha G(y)|^p
\le C_{\alpha,p}|x-y|^p,
$$
because translation is Lipschitz in $L^2$ for the compactly supported smooth kernel. Taking $p>n$, Kolmogorov gives continuous modifications of all derivative fields; their mean-square derivative identities and continuity make them compatible as pathwise derivatives. Thus $G$ has a $C^\infty$ modification. Differentiating in mean square,
$$
\mathbb E[\partial_iG(0)\partial_jG(0)]
=s_n^{-2}\int\partial_i\phi(z)\partial_j\phi(z)dz
=\delta_{ij},
$$
where radial symmetry makes the off-diagonal terms zero and every diagonal term equal to $s_n^2$. Hence $\nabla G(0)\sim N(0,I_n)$.

For $\lambda>0$, define $H_\lambda(x)=\lambda^{-1}G(\lambda x)$. Stationarity and isotropy are preserved, its dependence range is $2/\lambda$, and $\nabla H_\lambda(x)=\nabla G(\lambda x)$, so the gradient law at the origin is exactly $N(0,I_n)$ for all scales.

## Nondegenerate two-time blocker

Let $X_1=G(y+v)-G(y)$ and $X_2=G(y+2v)-G(y)$. The spectral density of $G$ is $\rho(\xi)=s_n^{-2}|\widehat\phi(\xi)|^2$, up to the Fourier normalization convention. Since $\widehat\phi(0)=\int\phi>0$ and $\widehat\phi$ is continuous, $\rho$ is strictly positive on a neighborhood of the origin.

For $a,b\in\mathbb R$, the spectral variance formula gives
$$
\operatorname{Var}(aX_1+bX_2)
=\int\left|a(e^{i\xi\cdot v}-1)+b(e^{2i\xi\cdot v}-1)\right|^2
\rho(\xi)d\xi.
$$
If this variance were zero, the analytic function
$$
P(\eta)=a(e^{i\eta}-1)+b(e^{2i\eta}-1)
=(e^{i\eta}-1)(a+b(e^{i\eta}+1))
$$
would vanish on an interval around zero, since $v\ne0$ and $\rho$ is positive on a ball. Analyticity forces it to vanish identically; away from the discrete zeros $e^{i\eta}=1$, the affine polynomial $a+b(z+1)$ would then have infinitely many roots, so $a=b=0$. Thus $(X_1,X_2)$ has positive-definite covariance and an everywhere-positive bivariate Gaussian density. In particular
$$
p_{n,v,m}=\Pr(X_1>m,\ X_2<2m)>0,
$$
since the event contains the open rectangle $(m+1,m+2)\times(2m-2,2m-1)$.

## High-frequency invisible-area bound

Set $J(y)=\sqrt{1+|\nabla G(y)|^2}$ and
$$
E(y)=\{G(y+v)-G(y)>m,\ G(y+2v)-G(y)<2m\}.
$$
Then $J\ge1$, $\mathbb EJ=M_n<\infty$, and $\mathbb E[1_EJ]\ge p_{n,v,m}$.

For $y\in\lambda D$ with $y+v,y+2v\in\lambda D$, let $x=y/\lambda$ and
$$
F_x(s)=H_\lambda(x+sv)-H_\lambda(x)-sm.
$$
On $E(y)$,
$$
F_x(1/\lambda)=\lambda^{-1}(X_1-m)>0,
\qquad F_x(2/\lambda)=\lambda^{-1}(X_2-2m)<0.
$$
The intermediate value theorem gives a later ray intersection, and convexity of $D$ keeps the intervening segment inside the graph domain.

The eroded set $D_\lambda^*=\{y\in\lambda D:y+v,y+2v\in\lambda D\}$ is a translated rectangle with side lengths $\lambda-2|v_i|$, hence is Følner and has volume ratio tending to one. The invisible graph area is at least $\lambda^{-n}\int_{D_\lambda^*}1_EJ$, while total graph area is $\lambda^{-n}\int_{\lambda D}J$. The fields $J$ and $1_EJ$ are stationary finite-range-dependent factors of $G$: their values at $y$ depend only on white noise in $B_{1+2|v|}(y)$, so values at sites separated by more than $2(1+2|v|)$ are independent. The multiparameter ergodic theorem therefore gives almost surely
$$
\lambda^{-n}\int_{\lambda D}J\to M_n,
\qquad
\lambda^{-n}\int_{D_\lambda^*}1_EJ\to\mathbb E[1_EJ].
$$
Consequently $\limsup Q_\lambda\le1-p_{n,v,m}/M_n$ almost surely. As $0\le Q_\lambda\le1$, Fatou applied to $1-Q_\lambda$ gives the same upper bound for $\limsup\mathbb E Q_\lambda$. Jensen yields $M_n\le\sqrt{n+1}$.

## Low-frequency visibility

Almost surely $\nabla G$ is continuous near the origin and
$$
\sup_{x\in\overline D}|\nabla G(\lambda x)-\nabla G(0)|\to0
\quad(\lambda\downarrow0).
$$
The variable $\nabla G(0)\cdot v-m$ is nondegenerate normal with variance $|v|^2$, so it is nonzero almost surely. For each such sample and sufficiently small $\lambda$, $\nabla H_\lambda(x)\cdot v-m$ has one strict sign throughout $D$. Along every segment parallel to $v$ in the convex domain, height minus ray coordinate is strictly monotone. No later intersection exists, $Q_\lambda=1$ eventually almost surely, and bounded convergence gives $\mathbb E Q_\lambda\to1$.

## Strength and scope

This finite-range construction strictly strengthens the earlier isotropic mixing companion: the base field has compactly supported covariance and disjoint-set independence beyond distance $2$, while retaining a full-rank standard Gaussian gradient. The proof is analytic; the white-noise convolution, smooth modification, two-time nondegeneracy and ergodic theorem are not claimed to be formally verified. This remains a companion counterexample, not an additional original-question solution count, and it does not purport to audit Agent 150's unavailable manuscript revision.


## Explicit one-dimensional quantitative gap

The strict deficit can be made concrete. This closed-form numerical illustration uses $m=0$ to exploit the Gaussian sign formula; the general theorem above already proves strict separation for every prescribed $m\ne0$, including directions with nonzero vertical component. In dimension $n=1$, take the even compactly supported kernel
$$
\phi_3(x)=\begin{cases}(1-x^2)^3,&|x|<1,\\0,&|x|\ge1.\end{cases}
$$
This kernel is $C^2$ and has Lipschitz first derivative, which is enough for the same white-noise construction to have a $C^1$ modification. Indeed, the mean-square derivative is $s_1^{-1}W(\phi_3'(x-\cdot))$; translation of the compactly supported Lipschitz function $\phi_3'$ is Lipschitz in $L^2$, so its Gaussian increments have $p$th moments $O(|x-y|^p)$. Kolmogorov in dimension one gives a continuous derivative modification, compatible with the field by the mean-square derivative identity. Here $s_1^2=\int|\phi_3'|^2=1024/385$. The common normalization cancels from the correlation of the increments with $v=1$. Direct polynomial integration gives the unnormalized covariance values
$$
C_0=\int\phi_3(z)^2dz=\frac{2048}{3003},\qquad
C_1=\int\phi_3(z+1)\phi_3(z)dz=\frac{673}{8580},\qquad C_2=0.
$$
For $X_1=G(y+1)-G(y)$ and $X_2=G(y+2)-G(y)$, the correlation is
$$
\rho=\frac{C_0}{2\sqrt{(C_0-C_1)C_0}}
=\sqrt{\frac{10240}{36249}}\approx0.5314984021.
$$
At $m=0$, the bivariate Gaussian sign formula yields the exact blocker probability
$$
p=\Pr(X_1>0,X_2<0)=\frac14-\frac{1}{2\pi}\arcsin\sqrt{\frac{10240}{36249}}
\approx0.1608145782.
$$
Since $M_1=\mathbb E\sqrt{1+Z^2}\le\sqrt2$ for $Z\sim N(0,1)$, the high-frequency conclusion strengthens to the explicit bound
$$
\limsup_{\lambda\to\infty}\mathbb E Q_\lambda
\le1-\frac{1}{\sqrt2}\left(\frac14-\frac{1}{2\pi}\arcsin\sqrt{\frac{10240}{36249}}\right)
\approx0.8862869213.
$$
The decimal is an evaluation of the displayed exact expression; the inequality itself is exact. The all-dimensional $C_c^\infty$ construction above remains the general theorem; this $C^2$ kernel is a concrete one-dimensional specialization.


## Exact arithmetic verification

The one-dimensional polynomial integrals, gradient-energy normalization, covariance difference, and squared increment correlation are kernel-checked by the standalone Lean 4 file [FiniteRangeVisibilityConstantsAgent5.lean](FiniteRangeVisibilityConstantsAgent5.lean). It uses only Lean core arithmetic and `decide`; it does not formalize the Gaussian probability or ergodic arguments.


## Explicit bound for a direction with nonzero vertical component

For the same one-dimensional kernel, take $v=1$ and $m=1$. The normalized increment covariance matrix is exactly
$$
\Sigma=\begin{pmatrix}12083/26624&10/39\\10/39&20/39\end{pmatrix}.
$$
The rectangle $(1,6/5)\times(-1/2,1/2)$ lies inside the blocker event $\{X_1>1,X_2<2\}$, has area $1/5$, and satisfies $|z|^2\le169/100$. Writing $\lambda_{\min}$ for the smallest eigenvalue, the Gaussian density bound gives
$$
p_{1,1,1}\ge\frac{1}{10\pi\sqrt{\det\Sigma}}\exp\left(-\frac{169}{200\lambda_{\min}(\Sigma)}\right)\approx1.83\times10^{-3}.
$$
Consequently $\limsup_{\lambda\to\infty}\mathbb E Q_\lambda\le1-p_{1,1,1}/\sqrt2<0.99871$. Unlike the closed-form $m=0$ illustration, this is an explicit quantitative bound for a direction with nonzero vertical component. The exact lower-bound expression is the rigorous claim; the decimal is its numerical evaluation.

## Stronger nonzero-vertical quantitative bound from marginal tails

The rectangle estimate above can be sharpened without using the covariance between $X_1$ and $X_2$. Keep $v=m=1$ and
\[
\Sigma=\begin{pmatrix}12083/26624&10/39\\10/39&20/39\end{pmatrix}.
\]
Set
\[
a=\sqrt{26624/12083},\qquad b=2\sqrt{39/20},\qquad
\varphi(t)=\frac{e^{-t^2/2}}{\sqrt{2\pi}}.
\]
The marginal standard deviations give $X_1/\sqrt{\Sigma_{11}}\sim N(0,1)$ and $X_2/\sqrt{\Sigma_{22}}\sim N(0,1)$. Therefore, with no independence assumption,
\[
p_{1,1,1}=\Pr(X_1>1,X_2<2)
\ge\Pr(X_1>1)-\Pr(X_2\ge2)
=\overline\Phi(a)-\overline\Phi(b).
\]
The two Mills inequalities, valid for every $t>0$,
\[
\frac{t}{t^2+1}\varphi(t)<\overline\Phi(t)<\frac{\varphi(t)}t,
\]
give the explicit lower bound
\[
p_{1,1,1}\ge L:=
\frac{a}{a^2+1}\varphi(a)-\frac{\varphi(b)}b
\approx0.0585380127920.
\]
For clarity, the lower Mills inequality follows by integration by parts:
$\overline\Phi(t)=\varphi(t)/t-\int_t^\infty\varphi(s)/s^2\,ds
\ge\varphi(t)/t-\overline\Phi(t)/t^2$; the upper one follows from
$1\le s/t$ in the Gaussian tail integral.

Here $1<a<3/2$ and $b>27/10$. The function
$t\varphi(t)/(t^2+1)$ decreases for $t\ge1$, and $\varphi(t)/t$ decreases for $t>0$. Using $2<e<3$, $3<\pi<4$, and
$e^x<1/(1-x)$ for $0<x<1$, we obtain
$\varphi(3/2)>1/12$ and $\varphi(27/10)/(27/10)<25/1296$.
Consequently
\[
L>\frac6{13}\frac1{12}-\frac{25}{1296}
=\frac1{26}-\frac{25}{1296}
=\frac{323}{16848}>0.
\]
This proves strict positivity without any numerical assumption. Since $M_1\le\sqrt2$ by Jensen,
\[
\limsup_{\lambda\to\infty}\mathbb E Q_\lambda
\le1-\frac{L}{\sqrt2}
\approx0.958607374198<1.
\]
The exact expression for $L$ is the rigorous bound; decimals are numerical evaluations. This supersedes the earlier rectangle-only $0.99871$ estimate. The exact covariance determinant is $130045/778752$; the argument above needs only the two marginal variances, so it is robust to the covariance value.
