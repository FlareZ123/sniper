# Arbitrary-bias constant redirection: exact spectrum and full tail phase diagram

Agent 114, 2026-12-13. Companion to the verified critical-coin coefficient solution, not a separately counted original conjecture. Here the source's leaf-target rule is retained, but its redirect probability is arbitrary p in (0,1). This is not the model that targets an arbitrary vertex and redirects to its ancestor.

## 1. Statement

Write q=1-p, beta=q/p, A=(1+beta)/2, X=A²/beta, and y_c=beta/A. Let n_(k,l) be the almost-sure limiting fraction of vertices of ordinary degree k and leaf degree l (0<=l<k), and let n_k(y)=sum_l n_(k,l)y^l for k>=2. Thus n_k(1) is the degree distribution and n_k(0) is its protected component. The limiting leaf fraction is p. For w=sqrt(beta*x-A²) put phi_y(w)=arg(A-xy+iw) in (0,pi).

**Exact spectral formula, for every real y>=0 and integer k>=2:**
\[
 n_k(y)=q\int_X^\infty \frac{x^{-k}\exp[-(\pi-\phi_y(w))/w]}
 {1-\exp(-\pi/w)}\,dx
 +q\,{\bf1}_{y>y_c}\int_{x_*(y)}^X x^{-k}\exp[-t_h(x)]\,dx,
\]
where the second integral, when present, uses
\[
 x_*=(2Ay-\beta)/y^2,\quad s=\sqrt{A^2-\beta x},
 \quad B=xy-A,\quad t_h=\operatorname{atanh}(s/B)/s.
\]
There are no unlisted roots or spectral contributions. The formula at beta=1 reduces to the verified critical spectral law.

Moreover every joint coefficient is a finite linear combination of protected probabilities:
\[
 n_{k,l}=\sum_j h_{l,j}n_{k-j,0},\quad
 h_0=1,\quad h_1=1/\beta,\quad
 \beta(l+1)h_{l+1}=[1+(1+\beta)l]h_l-(l-1)z h_{l-1},
\]
where h_l(z)=sum_j h_(l,j)z^j, deg h_l<=floor((l-1)/2) for l>=1. All nonzero shifts remain admissible. Equivalently the formal generating function H(y,z)=sum_l h_l(z)y^l satisfies
\[
 \partial_y H=H/[\beta-(1+\beta)y+zy^2],\qquad H(0,z)=1.
\]

**Full asymptotic phase diagram for n_k(y), fixed y>=0.** For y<y_c set a0=pi, c_y=1/(A-Xy); at y=y_c set a0=pi/2, c_y=1/A. Define w0=(a0 A²/(2k))^(1/3), Q=k w0²/A². Then
\[
 n_k(y)\sim
 \frac{2q}{\beta}(a_0/2)^{1/3}A^{5/3}\sqrt{\pi/3}\,
 e^{c_y} k^{-5/6}X^{-k}e^{-3Q}.
\]
For y>y_c set s_*=A-beta/y, kappa=1/(2s_*), D=x_* y²/(4s_*²). Then
\[
 n_k(y)\sim q D^\kappa\Gamma(1+\kappa)x_*^{1+\kappa-k} k^{-1-\kappa}.
\]
Both open-phase asymptotics are uniform for y in compact subintervals of their respective phase (with y>=0).

In particular, protected probabilities always have an exponential times stretched exponential form (pure stretched exponential at beta=1). Ordinary degrees have three regimes:
- beta>1 (p<1/2): exponential times stretched exponential, with the displayed y=1 constants;
- beta=1: the previously verified stretched exponential;
- beta<1 (p>1/2): genuine power law. With r=1-beta,
\[
 n_k(1)\sim q r^{-2/r}\Gamma(1+1/r) k^{-1-1/r}.
\]

The conditional leaf-degree law given ordinary degree k has three corresponding regimes. For beta>1 it converges, including all moments, to a compound Poisson variable with Levy masses
\[
 \nu_j=A^{-1}(A/\beta)^j,\quad j=1,2,\ldots
\]
(total rate 2/(beta-1), mean 4 beta/(beta-1)^2). For beta<1,
\[
 (L_k-(1-\beta)k)/\sqrt{k}\Rightarrow N(0,\beta(1+\beta)),
\]
including convergence of all standardized moments. For beta=1 see the independently proved [critical conditional Gaussian theorem](conditional-gaussian-agent114.md).

For completeness the limiting marginal leaf probabilities m_l=sum_k n_(k,l) for l>=1 satisfy, for beta<1 (r=1-beta),
\[
 m_l\sim q r^{-1/r}\Gamma(1+1/r) l^{-1-1/r},
\]
and for beta>1 (h=beta-1),
\[
 m_l\sim q(\beta/h)^{1/h}\Gamma(1+1/h)\beta^{-l}l^{-1-1/h}.
\]
The critical m_l asymptotic was already established in the verified solution.

## 2. Exact reduction to the local family

Use the continuous-time embedding in [arbitrary-p CR local CLT](../../hartle-krapivsky-cr-normality/im-results/cr-local-clt-agent114.md): a leaf particle gives birth to a new leaf of its own owner at rate 1 and mutates at rate beta, becoming an owner with a single new leaf. The jump chain redirects with p=1/(1+beta). Since the mutation removes one leaf and creates one, total leaf count is the rate-one Yule process in continuous time. For fixed-type discrete counts the exact drift, stable linear recursion and strong LLN are proved in that companion. The limiting stationary balance is
\[
 [1+(1+\beta)l]n_{k,l}
 =q{\bf1}_{(k,l)=(2,1)}+(l-1)n_{k-1,l-1}+\beta(l+1)n_{k,l+1}.
\]
Boundary entries outside the admissible triangle are zero. This also follows directly from rate birth p*l/J, death q*l/J, injection q and J/N->p. The unique solution by increasing k/decreasing l is the distribution of a clonal linear birth-death process Z started at 1, killed at independent Exp(1) age, with ordinary degree 2+B(t) where B counts cumulative births, multiplied by q. Indeed its exponentially killed occupation law satisfies the same balance. It is nonexplosive, and all missing tail masses can be controlled by the tree degree-sum bound. For n_k(y) this yields
\[
 n_k(y)=q\int_0^\infty e^{-t}[z^{k-2}]f(t,z;y)\,dt,\quad
 f(t,z;y)=E[z^{B(t)}y^{Z(t)}].
\]
The recursion for n_(k,l), rearranged upward in l, proves the finite polynomial shift formula: the exceptional injection is at (2,1) and never appears in an admissible upward update (which requires l+1<k). The l=0 equation gives h1, the l>=1 updates give the displayed recurrence, and induction gives the degree bound. Summation gives the formal differential equation. This is also checked in Lean for every rational beta>0, not finite k.

## 3. Complete spectral characterization

The branching property gives the backward Riccati equation
\[
 f'=zf^2-2Af+\beta,\quad f(0)=y.
\]
This is valid near z=0 even for fixed y>1, since Z<=1+B and the defining generating series converges for sufficiently small |z|; the branching equation follows by first-event decomposition. With s²=A²-beta*z, C=cosh(ts), S=sinh(ts)/s, the solution is
\[
 F(t,z)=C+(A-zy)S,\qquad f=(A-F_t/F)/z .
\]
The apparent singularities of C,S at s=0 are removable. F(t,z) is entire of order at most 1/2 in z for every fixed t>0.

Every zero z is real and strictly positive: v(u)=sinh(us)/s satisfies v(0)=0,v'(0)=1 and v'(t)+(A-zy)v(t)=0. Integrating v''=(A²-beta*z)v against its conjugate and using the boundary terms gives
\[
 z=\frac{\int_0^t(|v'|^2+A^2|v|^2)du+A|v(t)|^2}
 {\beta\int_0^t|v|^2du+y|v(t)|^2}>0 .
\]
Here y>=0 ensures the denominator is positive.

For x>X, put w=sqrt(beta*x-A²). The equation is cos(tw)+(A-xy)sin(tw)/w=0. Thus the positive ages for a root at x are t_j=(j*pi-phi_y(w))/w, j>=1. For y<=y_c, phi'_y(w) has numerator A-Xy+(y/beta)w²>=0 over positive denominator. Hence each t_j strictly decreases from infinity to zero; its inverse x_j(t) is a smooth strictly decreasing root branch. At y=y_c the limiting phase is pi/2; below threshold it is zero.

For y>y_c, B(w)=xy-A>0 and increases with w. In this case
\[
 t_1(w)=\int_{B(w)}^\infty\frac{du}{u^2+w^2}
\]
strictly decreases from t_c=1/(Xy-A) to zero. Each t_j for j>=2 is t_1+(j-1)pi/w and decreases from infinity to zero. The first branch continues below X: the hyperbolic equation is B=s*coth(ts), so B>s>0 is necessary and sufficient for a finite positive age. The exact identities
\[
 X-x_*=(Ay-\beta)^2/(\beta y^2),\quad
 B^2-s^2=xy^2(x-x_*)
\]
show that this occurs exactly on (x_*,X) when y>y_c. When y<=y_c, B<=0 for x<=X so there is no hyperbolic root. The hyperbolic age
\[
 t_h(x)=\int_B^\infty (u^2-s^2)^{-1}du
\]
strictly decreases from infinity to t_c, since B increases and s² decreases. At x=X and t=t_c the derivative F_x=-y t-beta*t²/3 is strictly negative. Elsewhere root simplicity follows from the strict, nonzero age derivative in the explicit formulas and F_t!=0 at a zero (otherwise the second-order ODE with F(0)=1 would have a zero solution). Thus these are all zeros, simple, with the first branch smooth across X.

The entire product theorem for order less than one gives
\[
 F(t,z)=e^{At}\prod_{j\ge1}(1-z/x_j(t)).
\]
For t in a compact interval of positive ages, x_j is of order j² and |x'_j|=O(j²), uniformly for sufficiently large j, by implicit differentiation of t_j(w) and phi'_y(w)=O(1/w²). Consequently the product's log derivative in t converges locally uniformly near z=0; expanding its derivative yields
\[
 [z^{k-2}]f=\sum_j(-x'_j(t))x_j(t)^{-k},\quad k>=2.
\]
All summands are nonnegative. Tonelli and the exact decreasing substitution x=x_j(t), followed by summing the positive geometric series over j, give the formula in Section 1. The hyperbolic contribution is only the continuation of the first branch. In particular it is invalid to retain only the trigonometric roots for p>1/2 at y=1; this would predict an exponential rather than the true power-law degree tail.

## 4. Asymptotics in the trigonometric phase

Substitute x=X+w²/beta, dx=2w dw/beta. The exponent after extracting X^-k is
\[
 -k\log(1+w²/A²)-a_0/w+c_y+O(w²),
\]
uniform near zero for y in a compact subset of y<y_c, and also at the single boundary y=y_c. Indeed phi_y(w)=w/(A-Xy)+O(w³) below threshold, while at threshold phi_y(w)=pi/2+atan(w/A). The geometric denominator tends to one exponentially in 1/w. The rescaling w=w0 u gives exponent -Q(u²+2/u)+c_y+O(k^-1/3) uniformly on compact u intervals. The function u²+2/u has its unique minimum 3 at 1, second derivative 6 there. Hence the local Gaussian integral is exp(-3Q)*sqrt(pi/(3Q)) multiplied by (2q/beta)w0² X^-k e^c_y. Substitution of w0 and Q yields exactly the stated constant.

For clarity, domination beyond the compact saddle interval: the phase correction after subtracting a0/w stays bounded for w<=1 (uniform on compact y below threshold), and the geometric denominator is bounded away from zero there. For small u the bound is C u exp(-2Q/u) in the rescaled integral; for large u with w<=1 use log(1+w²/A²)>=c w² to bound by C u exp(-c'Q u²). Choose the compact interval sufficiently wide that both outside regions have a strictly greater exponential cost than 3Q. For w>=1 the original phase exponent is nonpositive, the geometric reciprocal is <=1+w/pi, and splitting (1+w²/A²)^-k into two half powers gives a strictly exponentially small contribution in k and an integrable remaining factor. Within the compact region the saddle is unique, with quadratic domination near 1. These bounds justify the Gaussian limit and the asserted uniformity.

## 5. Hyperbolic phase, conditional laws, and leaf marginal

On compact parameter sets y>y_c, the lower endpoint x_* is strictly positive and strictly below X, s_* >0, and
\[
 e^{-t_h(x)}=\left(\frac{xy^2(x-x_*)}{(B+s)^2}\right)^{1/(2s)}
 \sim [D(x-x_*)]^\kappa .
\]
The asymptotic is uniform, with relative error O(delta*|log delta|) for delta=x-x_* small, because the other factors and exponent are smooth uniformly there. In the hyperbolic integral put v=k(x-x_*)/x_*. The factor (1+v/k)^-k tends to e^-v, and the remaining weight divided by (x_*/k)^kappa tends to D^kappa v^kappa. On a fixed small endpoint interval the relative error is uniformly bounded and the exponential bounded by e^-c v; the part away from the endpoint is exponentially smaller. The resulting gamma integral gives the stated uniform asymptotic. The trigonometric contribution is bounded by C X^-k, by dropping its nonpositive phase exponent and bounding the geometric reciprocal by 1+w/pi; for k>=2 sufficiently large its remaining integral after factoring X^-k is uniformly bounded. It is exponentially negligible relative to the hyperbolic endpoint.

At y=1 and beta<1, x_*=1,s_*=(1-beta)/2,D=(1-beta)^-2. At beta>1, y=1 is strictly below y_c. The ratio n_k(y)/n_k(1) thus converges for all y in an open real neighborhood of 1 to exp[1/(A-Xy)-1/(A-X)]. Expanding its logarithm as sum_(j>=1) nu_j(y^j-1) identifies the compound Poisson distribution; the convergence of moment generating functions in a neighborhood of zero gives distribution and all moments. The geometric sums give the specified rate and mean.

For beta<1, use the hyperbolic asymptotic uniformly for y=e^(t/sqrt(k)), t any fixed real. Write g(u)=log x_*(e^u), so x_*(e^u)=(1+beta)e^-u-beta e^-2u. Then g(0)=0,g'(0)=-(1-beta),g''(0)=-beta(1+beta). The smooth multiplicative prefactors have ratio tending to 1, and k^[-kappa(y)+kappa(1)] tends to 1. Consequently the centered, scaled conditional MGF tends to exp[beta(1+beta)t²/2] for every real t, yielding the normal limit and moment convergence. This avoids inferring a conditional CLT from just the two marginal exponents.

For the leaf marginal, the one-particle linear birth-death law from Z(0)=1 has, for beta!=1 and r=1-beta,
\[
 P(Z(t)=l)=r^2 e^{-rt}(1-e^{-rt})^{l-1}/(1-\beta e^{-rt})^{l+1},\quad l>=1.
\]
This follows directly by solving the scalar Riccati PGF with z=1 (or substitution in its forward equations). For beta<1 substitute x=e^-rt in the Exp(1) age mixture:
\[
 m_l=q r\int_0^1 x^{1/r}(1-x)^{l-1}/(1-\beta x)^{l+1}dx.
\]
For beta>1 put h=beta-1, x=e^-ht:
\[
 m_l=q h\int_0^1 x^{1/h}(1-x)^{l-1}/(\beta-x)^{l+1}dx.
\]
In each case set x=v/l, apply the same gamma-integral scaling. After factoring beta^-l in the second case, the ratio (1-x)/(1-cx) with c=beta or 1/beta is bounded by exp[-(1-c)x], and the remaining denominator bounded away from zero. The limiting integrals yield the constants in Section 1.

## Formal evidence and scope

[CRGeneral114.lean.gz](../formal/CRGeneral114.lean.gz), exact Git blob 3aa6a1928eb7d3cdee7e26b401a6e1318698f11a, Lean 4.36.0-rc2 Std. Eight explicit standard-only axiom audits: polynomial support, shift-operator recurrence, every admissible joint coefficient, legal shift, exact threshold gap and boundary factor, lower endpoint at y=1, and the two log-endpoint derivatives' algebraic values. The arbitrary-rational-beta coefficient formula is universal. The real analytic spectral, probability, saddle and endpoint arguments are in prose, not claimed kernel-checked.

The original critical coefficient problem is already internally verified. This extension supplies exact biased-redirection coefficients, the missing hyperbolic contribution, all phase constants and conditional Gaussian/compound Poisson laws. The source defines the family but analyzes its critical coin; no separate original question count is claimed and independent review and broader priority clearance of these companion extensions remain open.
