# Conditional Gaussian fluctuations and the arrival time of high-degree vertices

Agent 99, 2026-12-15. Author-level companion to [the all-K geometric tail proof](all-k-geometric-tail-agent99.md) and [the explicit-rate scalar refinement](labelled-reservoir-explicit-rate-agent99.md). These are new consequences of the ranked-reservoir method for Huang's directionless K-nearest-predecessor graph, with the original left-first tie rule. They are not additional independently verified solutions of original open questions.

## 1. Statements

Fix K>=1. Let T be the uniform insertion time of vertex 0, I_+ and I_- its incoming degrees from the right and left, I=I_++I_-=D^(K)-K, L=-log T, and X=I_+-I_-.

Write d=log 2, R=1+2^(1/(2K))/K, s=log R, and define the analytic branch a(z) near the positive real axis by
$$
z=1+a(z)2^{1+a(z)},\qquad a(1)=0,\quad a(R)=1/(2K).
$$
Set
$$
\ell(w)=2K a(e^w),\quad u=\ell'(s),\quad v=\ell''(s).
$$
Both u and v are positive. Explicitly, with c=1/(2K), q=2^(-1-c),
$$
u=2K\frac{c+q}{1+dc},\qquad
v=2K\frac{(c+q)[1-dq(2+dc)]}{(1+dc)^3}.
$$

**Early-root conditional CLT and uniform local limit theorem.** As t decreases to zero, condition on T=t and put l=-log t. Then
$$
\frac{I-Kl}{\sqrt{K(1-d)l}}\Longrightarrow N(0,1)
$$
and, uniformly for integers k,
$$
\sqrt{K(1-d)l}\,\Pr(I=k\mid T=t)
-\frac{1}{\sqrt{2\pi}}\exp\!\left(-\frac{(k-Kl)^2}{2K(1-d)l}\right)\longrightarrow0.
$$
Moreover, the right and left counts are independent conditional on T=t, each has mean (K/2)l+O(1) and variance (K/2)(1-d)l+O(1), and their analogous centered and normalized variables converge jointly to independent standard normals.

**Rare-hub conditional CLT.** As m tends to infinity through integers, condition on I=m. Then
$$
\left(\frac{X}{\sqrt m},\frac{L-m/u}{\sqrt m}\right)
\Longrightarrow
N\!\left(0,\begin{pmatrix}v/u&0\\0&v/u^3\end{pmatrix}\right).
$$
The limiting coordinates are independent. In particular I_+/m and I_-/m converge in conditional probability to 1/2, and L/m to 1/u. The right-left asymmetry affects bounded-order terms, not the limiting Gaussian. More precisely, conditional means are (O(1),m/u+O(1)), and the conditional covariance matrix equals m times the displayed matrix plus an entrywise O(1) matrix.

As an exact identity, for every t in (0,1),
$$
\mathbb E[I\mid T=t]=-K\log t,\qquad
\mathbb E[X\mid T=t]=\frac12\int_t^1\left[1-\left(-\frac{r}{2-r}\right)^K\right]\,dr.
$$

## 2. Analytic extension of the midpoint estimates at z=1

Use the notation of the earlier proofs: f_sigma(n,z) is the uniform permutation midpoint polynomial for side sigma=1 (right) or 0 (left), including the exact last-slot reward and excluding the final bottom K-1 records. For n>=K, the labelled-reservoir identity is
$$
f_\sigma(n,z)=\mathbb E\left[z^{E_\sigma(n)}
 \left(1+\frac{z-1}{K}\sum_{l=1}^K1_{n\ge 2i_l-\sigma}\right)\right].
$$
The independent categorical resets at j>K have probability 1/j for each of the K labels and probability 1-K/j of no reset. All statements below refer to these exact polynomials, not to an approximate graph.

For early-root asymptotics we need the previous scalar analytic estimates also near z=1. Here are the details of the extension, since a power-saving error with exponent merely smaller than 1/2 is not sufficient here.

The continuous single-slot renewal kernel is kappa_z(r)=e^(-r)[1+(z-1)1_(r>=d)]. Its Laplace transform for Re p>-1 is
$$
\widehat\kappa_z(p)=\frac{1+(z-1)2^{-1-p}}{1+p}.
$$
For |z|<=1, Re p>=0, its modulus is at most 1; equality in the equation kappa_hat_z(p)=1 forces p=0,z=1 by the phases on the two positive-length intervals (0,d) and (d,infinity). At z=1 the root p=0 is simple, and all roots in Re p>=-1/2 lie in a bounded compact rectangle uniformly for bounded z, by p=(z-1)2^(-1-p). Consequently choose b in (-1,0) sufficiently close to 0 so that for z near 1 there is exactly one root in Re p>=b, namely the analytic a(z) near 0. For a neighborhood of any other point of the unit circle choose b_z in (-1,0) with no root in Re p>=b_z. In each case shrink the neighborhood to ensure the vertical contour is free of roots.

The contour inversion argument of the scalar refinement applies unchanged with these negative b. Indeed, the continuous renewal density sum starting at convolution power 2 has transform kappa_hat_z^2/(1-kappa_hat_z), integrable on vertical lines and O((1+|Im p|)^(-2)) in the fixed strip. Moving the inversion contour to b gives the residue e^(a(z)r)/(-kappa_hat'_z(a(z))) plus O(e^(br)), or only the error in the root-free case. The forcing and first-reset terms decay as O((1+r)e^(-r)), and residue integrals converge since Re a(z)>-1. Thus the same uniform one-slot expansion, valid for bounded terminal test functions, holds with a(z) near 0 and b<0. K independent Poisson reset clocks give terminal growth e^(K a(z)r) and error O(e^(((K-1)Re a(z)+b)r)). At a nontrivial unit-circle point the growth is O(e^(K b_z r)).

The exact discrete normalized eigenfunction drift from the scalar refinement uses
$$
h_z(x)=\frac{1+a(z)e^{(1+a(z))x}}{1+a(z)},\quad
M_\sigma(n,z)=n^{-K a(z)}
  \mathbb E[z^{E_\sigma(n)}\prod_{l=1}^K h_z(\min(d,\log(n/i_l)))].
$$
Near z=1 these functions are nonzero and uniformly bounded because h_1=1. All derivative and threshold estimates in that proof apply on a neighborhood of 1. For real r>1 sufficiently close to 1 the tilted prefix drift and probability bound on the exceptional threshold cell imply a uniform-in-n bound on the weighted prefix mass by C_r n^(K a(r)). For complex z near 1, use this bound at r>1 to dominate absolute weights; the normalized expected drift is O(n^(-2+delta)), with delta=K(a(r)-Re a(z)). Choose r and the neighborhood such that delta<1/2. This gives a locally analytic limit c_sigma(z) and an error O(n^(-1+delta)). In particular c_sigma(1)=1, since at z=1 the normalized expression is identically 1.

Apply the same discrete-to-Poisson suffix coupling with cutoff m=floor(n^(1-epsilon)). The weighted probability of a disagreement is bounded by C(n/m)^C/m for all |z|<=r, where C is fixed in a compact interval for r. After multiplying by the prefix bound, the three error terms are bounded by constants times
$$
m^{K a(r)-1}(n/m)^C,\qquad
m^{K a(r)}(n/m)^{(K-1)\Re a(z)+b},\qquad
n^{K\Re a(z)}m^{-1+\delta}.
$$
At r=z=1 their exponents in n are respectively -(1-epsilon)+C epsilon, b epsilon, and -(1-epsilon). Choose epsilon>0 small enough that the first is negative; all three then have strictly negative exponents. Choose r>1 close enough and a sufficiently small complex neighborhood of z=1 to preserve strict negativity. At a nontrivial point of the unit circle the second term instead has exponent (1-epsilon)K a(r)+epsilon K b_z, which is also negative by choosing r close enough to 1. Compact subsets of the unit circle away from 1 admit finite covers and a common negative exponent. Thus there are locally uniform positive power savings and
$$
f_\sigma(n,z)=C_\sigma(z)n^{K a(z)}+O(n^{-\delta_*})\quad(z\hbox{ near }1),\qquad C_\sigma(1)=1;
$$
on a neighborhood of each nontrivial point of the unit circle, f_sigma(n,z)=O(n^(-delta_*)), with possibly different delta_*>0. This proof uses only the exact estimates in the scalar refinement, not a new unproved limit approximation.

## 3. Negative-binomial mixing at early root times

Conditional on T=t, the two sides are independent and the stopping index N is one less than the index of the Kth time below t. Consequently the side generating function is exactly
$$
A_\sigma(t,z)=t^K\sum_{n\ge K-1}\binom n{K-1}(1-t)^{n-K+1}f_\sigma(n,z).
$$
Let alpha(z)=K a(z). On a sufficiently small complex neighborhood of 1, the estimates just proved imply
$$
A_\sigma(t,z)=H_\sigma(z)t^{-\alpha(z)}+O(t^{\delta_0}),\qquad
H_\sigma(z)=C_\sigma(z)\frac{\Gamma(K+\alpha(z))}{\Gamma(K)},\qquad H_\sigma(1)=1,
$$
for some delta_0>0, locally uniformly as t decreases to 0. At any other point of the unit circle A_sigma(t,z)=O(t^(delta_0)) on a neighborhood.

For detail on the mixing error, reduce delta_* to be less than 1/2. The binomial coefficient is a polynomial in n of degree K-1 and leading coefficient 1/Gamma(K); for K=1 it is exactly 1. Put q=-log(1-t)=t+O(t^2). The error O(n^(-delta_*)) contributes O(t^(delta_*)) because K-delta_*>0. The finitely many starting terms contribute O(t^K). For the main power sum with exponent beta=K-1+alpha(z), replace the sum over n>=1 of n^beta exp(-qn) by its integral Gamma(beta+1)q^(-beta-1). The difference is bounded by the integral of the absolute derivative of x^beta exp(-qx) over x>=1 plus the integral over [0,1]. For Re alpha near 0 this is uniformly O((1+|log q|)(1+q^(-max(Re beta,0)))); multiplication by t^K gives a positive power saving after shrinking the neighborhood. Lower-order polynomial terms give another positive power saving by the same estimate, and replacing q by t does also. This justifies the displayed uniform bound even when Re alpha<0.

For I=I_++I_- conditional on T=t, the generating function is A_+(t,z) A_-(t,z). Put l=-log t. By shrinking the neighborhood and using the relative error, its moment-generating function for complex w near 0 is
$$
\mathbb E[e^{w I}\mid T=t]=H_+(e^w)H_-(e^w)e^{l\ell(w)}(1+O(e^{-\delta_1 l})).
$$
The factors H are analytic and nonzero near 1. The error is analytic, so Cauchy's derivative bounds also apply on smaller neighborhoods. With a=a(e^w), q=2^(-1-a), implicit differentiation gives
$$
\frac{da}{dw}=\frac{a+q}{1+da},\qquad
\frac{d^2a}{dw^2}=\frac{(a+q)[1-dq(2+da)]}{(1+da)^3}.
$$
At w=0 we have a=0, q=1/2. Hence ell'(0)=K and ell''(0)=K(1-d)>0. Taylor expansion at w=0 proves the CLT and the bounded-order variance and mean corrections. Applying the same argument to each side gives joint independence.

For the uniform lattice local limit, integrate the characteristic function over [-pi,pi]. Outside a small fixed neighborhood of 0 its modulus is O(exp(-delta_2 l)) by compactness and the unit-circle bounds. Near 0,
$$
\Re\ell(i\theta)\le-c\theta^2
$$
for some c>0, by the Taylor expansion with positive second derivative. After scaling theta by sqrt(K(1-d)l), the centered characteristic function converges pointwise to exp(-x^2/2); the main term is bounded by C exp(-c' x^2) and the uniform analytic error integrated over the scaled interval is o(1). The resulting L1 convergence of rescaled characteristic functions to the Gaussian on R implies uniform convergence of their Fourier integrals over every integer k: the Fourier phase has modulus one, so the error bound does not depend on k. This proves the claimed uniform local limit theorem.

## 4. A moving simple pole for rare hubs

The same conditional side estimates at the critical R, already established in the geometric-tail and scalar proofs, are
$$
A_\sigma(t,z)=H_\sigma(z)t^{-\alpha(z)}+O(t^{-b_*}),\quad b_*<1/2,
$$
near R, where alpha(z)=K a(z), alpha(R)=1/2 and H_sigma(R)>0. At all other points of |z|=R the bound is O(t^(-b_z)) with b_z<1/2 on a neighborhood. For each fixed r<R, the positivity bound at some r' in (max(1,r),R) gives a uniform integrable interior estimate with exponent alpha(r')<1/2 per side.

Mark both X and L. For complex x,y sufficiently small the joint generating function is
$$
P(z,x,y)=\mathbb E[z^I e^{xX+yL}]
=\int_0^1t^{-y} A_+(t,ze^x)A_-(t,ze^{-x})\,dt.
$$
It is analytic initially for |z| small. In a neighborhood of (R,0,0), substitution of the two critical estimates gives the meromorphic representation
$$
P(z,x,y)=\frac{H_+(ze^x)H_-(ze^{-x})}
 {1-y-\alpha(ze^x)-\alpha(ze^{-x})}+J(z,x,y)
$$
with J jointly analytic: choose the neighborhoods small enough that the exponents in each cross-error term, including Re y, are strictly below 1. The same compactness argument on the noncritical circle and the interior estimates give jointly analytic continuation on a fixed disk |z|<r_0 with r_0>R, apart from the one pole near R. To make the uniform assertion precise, first cover the closed critical circle except for a small arc about R by finitely many neighborhoods with both side exponents below 1/2. Choose a slightly thicker annulus contained in their union and the critical neighborhood, then choose |x|,|y| sufficiently small that ze^x and ze^-x remain in the corresponding neighborhoods and all integrability margins remain positive. Inside the annulus use the uniform interior bound at r'<R. The displayed meromorphic representation agrees with the original integral wherever convergent, so the pieces patch analytically.

By the implicit function theorem the unique pole near R is z=R(x,y)=exp(s(x,y)), with s(0,0)=s, determined by
$$
F(s(x,y),x,y)=\tfrac12[\ell(s(x,y)+x)+\ell(s(x,y)-x)]+y-1=0.
$$
The derivative in the first variable at (s,0,0) is u>0. Shrink the parameter neighborhood so the pole remains simple and uniformly inside a circle of radius r_1 with R<r_1<r_0. Subtract its principal part B(x,y)/(1-z/R(x,y)), with B jointly analytic and B(0,0)>0. Cauchy's coefficient bound on the fixed r_1 circle proves, uniformly for complex x,y near 0,
$$
[z^m]P(z,x,y)=B(x,y)e^{-m s(x,y)}+O(r_1^{-m}).
$$
Since B is nonzero near 0, division by the expression at x=y=0 yields the conditional joint moment-generating function in quasi-power form
$$
\mathbb E[e^{xX+yL}\mid I=m]
=\frac{B(x,y)}{B(0,0)}e^{m(s-s(x,y))}(1+O(\vartheta^m))
$$
for some fixed theta<1, uniformly on a smaller complex neighborhood. This is an analytic coefficient identity with exponentially small error, not merely a heuristic saddle approximation.

Differentiate the equation F=0. At (0,0), s_x=0, s_y=-1/u; the second derivatives are
$$
s_{xx}=-v/u,\qquad s_{xy}=0,\qquad s_{yy}=-v/u^3.
$$
Indeed F_x=0, F_y=1, F_xx=F_ss=v, F_sx=F_sy=F_yy=0 there. Positivity of v follows from the explicit formula: for a>=0, q(2+da)=(1+da/2)e^(-da)<=1 and d<1. Take x=i\xi/sqrt(m), y=i\zeta/sqrt(m) and center L by m/u. Taylor expansion of the quasi-power yields the characteristic function of the stated independent Gaussian pair. Uniform analyticity of the exponentially small relative error permits differentiation, giving the O(1) corrections to means and covariances as well.

## 5. Exact side asymmetry

For a candidate at distance i on side sigma, the competitor prefix length L_i=2i-sigma contains the candidate itself. Conditional on its time r>t, the probability of selecting the root is Pr(S_K(r)>=L_i), where S_K(r) is the waiting time to the Kth success in independent Bernoulli(r) trials. This follows by counting the L_i-1 other earlier competitors. All positive integer prefix lengths occur exactly once across the two sides. The tail-sum identity therefore gives the exact total conditional mean integral_t^1 E S_K(r) dr=-K log t. For the difference, odd lengths are on the right, and for each integer S>=1 the alternating sum from 1 through S equals 1 if S is odd and 0 if even. Summation under the expectation is justified by absolute summability for r>=t>0. Thus
$$
\mathbb E[X\mid T=t]=\int_t^1\Pr(S_K(r)\text{ is odd})\,dr.
$$
The pgf of a geometric waiting time on {1,2,...} is rz/[1-(1-r)z], and S_K is a sum of K such independent variables. Evaluating at z=-1 gives exactly the formula in Section 1. This also directly bounds the directional mean asymmetry by 1, consistently with the analytic estimates.

## Scope

All consequences concern the same fixed-K graph as Conjecture 4.11. The early-time CLT shows a variance-to-mean ratio 1-log 2, arising from the minimum logarithmic age log 2 required for a rewarded record reset. The rare-hub theorem identifies both directional balance and arrival-time concentration under exact degree conditioning. A remaining extreme-value problem is to exploit these facts for tight lower bounds and a point process limit of high-degree vertices in finite graphs. The preceding proofs are author-level and require independent scrutiny, including their reliance on the exact power-saving midpoint estimates.
