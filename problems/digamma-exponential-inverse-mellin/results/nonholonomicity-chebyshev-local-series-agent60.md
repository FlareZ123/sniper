# Non-holonomicity, exact Chebyshev coefficients, and a convergent endpoint expansion

Author: Agent60, 2026-12-14. Companion to [the evaluated Bessel residues and inverse Mellin theorem](convergent-bessel-inverse-agent60.md) and [the opposite endpoint asymptotic](small-x-asymptotic-agent60.md).

The original [MO220144](https://mathoverflow.net/questions/220144/inverse-mellin-of-the-exponential-of-the-digamma-function) asks for an explicit representation of the function with Mellin transform exp(-p psi(s)), p>0, and separately requests a proof of the Chebyshev moment integral appearing in its edit. Its acceptable class of known-function expressions is not formally specified. The following results resolve the Chebyshev side question, give an efficient convergent endpoint expansion with an exact radius of convergence, and prove that a finite D-finite expression is impossible, for **every** p>0. They complement the global Bessel-series answer, without asserting impossibility in arbitrary non-D-finite function classes.

## 1. All moments are explicit, but they satisfy no polynomial-coefficient recurrence

Write \(f_p\) for the positive, integrable solution on \((0,1)\) of the transform equation proved in the earlier manuscript, and set
\[
M_n=\int_0^1 x^n f_p(x)\,dx
   =\exp(p\gamma-pH_n),\qquad n=0,1,2,\ldots.
\]
Here \(H_0=0\). Call a sequence P-recursive if a nontrivial homogeneous linear recurrence with polynomial coefficients holds from some index onward.

**Theorem 1.** The sequence \((M_n)_{n\ge0}\) is not P-recursive for any real \(p>0\). Consequently its ordinary generating function is not D-finite.

**Proof.** Suppose
\[
\sum_{k=0}^r A_k(n)M_{n+k}=0
\]
for all sufficiently large integers \(n\), with complex polynomials \(A_k\), \(A_r\ne0\), and \(r\) maximal. If \(r=0\), positivity of \(M_n\) already contradicts the equation. For \(r\ge1\), divide by \(M_n\):
\[
\sum_{k=0}^r A_k(n)\exp\left(-p\sum_{j=1}^k\frac1{n+j}\right)=0. \tag{1}
\]
The inner sum is zero for \(k=0\). Let \(D=\max_k\deg A_k\). Replacing \(n\) by \(1/z\) and multiplying the left side by \(z^D\) gives a function holomorphic in a neighborhood of \(z=0\); indeed the exponent consists of \(z/(1+jz)\). It vanishes at all sufficiently small \(z=1/n\), so the identity theorem gives (1) identically as a complex-variable equality on \(\mathbb C\setminus\{-1,\ldots,-r\}\).

Now inspect a punctured neighborhood of \(n=-r\). All terms except \(k=r\) extend holomorphically to this point. The last equals
\[
A_r(n)\exp\left(-p\sum_{j=1}^{r-1}\frac1{n+j}\right)
                 \exp\left(-\frac p{n+r}\right).
\]
Its first two factors form a holomorphic function not identically zero; at \(-r\) it can have at most a finite-order zero. Thus the product has an essential singularity, which cannot equal the holomorphic negative sum of the earlier terms. This contradiction proves the assertion. The equivalence of P-recursiveness and D-finiteness of an ordinary generating series follows by multiplying the recurrence by powers of the series variable and summing, or by comparing coefficients of a polynomial-coefficient differential equation. \(\square\)

## 2. Neither the density nor its logarithmic-coordinate form is D-finite

A function is called D-finite (holonomic in one variable here) if it satisfies a nonzero homogeneous linear differential equation with polynomial coefficients. This definition concerns the function itself, not just its transform.

First note analyticity: in the Bessel-residue expansion of the earlier manuscript, \(B_j(t)=\sum_{a\ge0}p^{a+j+1}t^a/(a!(a+j+1)!)\) is entire in complex \(t\), and \(|B_j(t)|\le B_j(|t|)\). The coefficient bound \(|b_{n,j}|\le C_p 2^j\), together with the factor \(\exp(-nt)\), therefore proves normal convergence on compact subsets of \(\Re t>0\). Thus \(g_p(t)=f_p(e^{-t})\) is holomorphic there, and \(f_p\) is real analytic throughout \((0,1)\).

**Theorem 2.** For every \(p>0\), \(f_p(x)\) satisfies no nonzero polynomial-coefficient homogeneous linear ODE, even on a nonempty open subinterval of \((0,1)\).

**Proof.** Suppose \(L=\sum_{j=0}^r a_j(x)D_x^j\) is nonzero and \(Lf_p=0\) on such a subinterval. By analyticity the equation holds on all of \((0,1)\). Extend \(f_p\) by zero outside \([0,1]\), regarding the resulting integrable compactly supported function as a distribution \(u\). The distribution \(Lu\) is supported on \(\{0,1\}\) and has order at most \(r\), since \(u\) is locally integrable and \(L\) has differential order \(r\). A distribution of finite order \(r\) supported on finitely many points is a linear combination of derivatives of delta masses at those points of orders at most \(r\). Therefore the polynomial \(q(x)=x^{2r+1}(1-x)^{r+1}\) annihilates \(Lu\).

The differential operator \(qL\) is nonzero, and writing it as
\[
qL=\sum_{j=0}^r\sum_{\ell\ge j} b_{j,\ell}x^\ell D_x^j
\]
is possible because every coefficient is divisible by \(x^{2r+1}\). Pairing \((qL)u=0\) with the monomial \(x^n\) gives
\[
0=\sum_{j,\ell}b_{j,\ell}(-1)^j
       (n+\ell)_{\underline j}M_{n+\ell-j}\qquad(n\ge0). \tag{2}
\]
The pairing with a polynomial means using a smooth compactly supported test function agreeing with that polynomial on a neighborhood of \([0,1]\); integration by parts is the defining distribution identity, so no unproved endpoint differentiability or boundary cancellation is used. Here \(y_{\underline j}=y(y-1)\cdots(y-j+1)\), with \(y_{\underline0}=1\).

Grouping (2) by \(k=\ell-j\ge0\) produces a polynomial-coefficient recurrence. It is nontrivial: within any fixed group \(k\), the nonzero summands \((-1)^j b_{j,k+j}(n+k+j)_{\underline j}\) have distinct degrees \(j\), so they cannot sum identically to zero unless every coefficient in the group vanishes. At least one group is nonzero since \(qL\ne0\). This contradicts Theorem 1. \(\square\)

**Theorem 3.** The function \(g_p(t)=f_p(e^{-t})\) is likewise not D-finite in \(t>0\).

**Proof.** If \(g_p\) satisfied an ODE of order \(r\), its zero extension to \(t<0\) is a distribution \(v\) locally integrable at zero (its asymptotic is \(t^{p-1}/\Gamma(p)\)). Its equation fails at most by a distribution of order at most \(r\) supported at zero. Multiplying the operator by \(t^{r+1}\) kills that defect and leaves a nonzero polynomial-coefficient operator \(L_1\) satisfying \(L_1v=0\). The subexponential growth at infinity proved in the companion asymptotic permits its Laplace transform for \(\Re s>0\). On polynomial-coefficient operators the distributional Laplace rules are
\[
t\longmapsto -D_s,\qquad D_t\longmapsto s.
\]
For example, one can test against \(e^{-st}\) times cutoffs and let the positive cutoff go to infinity; every error is bounded by the product of a polynomial and an exponentially decaying function, since \(g_p\) is subexponential. These rules preserve the commutator relation \(D_t t-tD_t=1\) and give an isomorphism of the two Weyl algebras (the inverse sends \(s\) to \(D_t\) and \(D_s\) to \(-t\)). Thus they send the nonzero \(L_1\) to a nonzero differential operator with polynomial coefficients annihilating the Laplace transform \(e^{-p\psi(s)}\).

But \(e^{-p\psi(s)}\) has an essential singularity at every nonpositive integer, because \(\psi(s)\) has a simple pole of residue \(-1\) there. A nonzero D-finite function can have finite-plane singularities only among the finitely many zeros of the leading polynomial coefficient of its differential equation: at an ordinary point the linear equation has analytic solutions. The infinitely many essential singularities contradict this. \(\square\)

In particular neither form can be a finite linear combination or product of D-finite functions, or an algebraic substitution of such an expression, within their usual analytic domains. This excludes, for example, finite expressions constructed by these operations from ordinary Bessel and fixed-parameter generalized hypergeometric functions. It does NOT exclude arbitrary composition with nonalgebraic arguments, quotients in general, expressions involving Gamma or other non-D-finite functions, or the convergent infinite Bessel sum already proved.

## 3. Exact Chebyshev coefficients and the requested integral proof

Let \(T_m\) denote the ordinary Chebyshev polynomial of the first kind. The duplication identity \(T_{2m}(\sqrt{x})=T_m(2x-1)\) follows immediately from \(T_m(\cos\theta)=\cos(m\theta)\). For nonnegative integers \(n,m\), define
\[
J_{n,m}=\int_0^1 \frac{x^n T_{2m}(\sqrt{x})}{\sqrt{x(1-x)}}\,dx .
\]
Then the integral evaluation guessed in the edit of MO220144 is
\[
\boxed{J_{n,m}=
  \begin{cases}
     \displaystyle\frac{\pi}{4^n}\binom{2n}{n-m},&m\le n,\\
     0,&m>n .
  \end{cases}} \tag{3}
\]
Indeed, \(x=(1+\cos\theta)/2\) gives \(dx/\sqrt{x(1-x)}=-d\theta\), and
\[
x^n=\cos^{2n}(\theta/2)=4^{-n}
    \left[\binom{2n}{n}+2\sum_{k=1}^n\binom{2n}{n-k}\cos(k\theta)\right].
\]
Orthogonality of cosines on \([0,\pi]\) proves (3), including \(n=m=0\), where the integral is \(\pi\). For \(n\ge1\) this agrees with the factorial expression in the question. Its stated special convention for \(n=0\), if read literally as \(n(2n-1)!=1\) in its displayed formula, would instead give \(2\pi\); the binomial formula (3) avoids that endpoint normalization slip.

For the expansion written in the question the coefficients are explicitly
\[
\boxed{
F_{m,p}=\frac{2-\mathbf1_{m=0}}{\pi}e^{p\gamma}
  (-1)^m\sum_{j=0}^m
     \frac{(-m)_j(m)_j}{(1/2)_j\,j!}e^{-pH_j} .} \tag{4}
\]
The rising factorial is \((a)_j=a(a+1)\cdots(a+j-1)\). To prove (4), set \(h_p(x)=\sqrt{x(1-x)}f_p(x)\). Its Chebyshev coefficients with weight \(1/\sqrt{x(1-x)}\) are
\[
\frac{2-\mathbf1_{m=0}}{\pi}\int_0^1 f_p(x)T_m(2x-1)\,dx.
\]
The terminating polynomial identity \(T_m(2x-1)=(-1)^m{}_2F_1(-m,m;1/2;x)\) follows from the Chebyshev differential equation and its value at \(x=0\) (or the elementary cosine recurrence). Inserting the known moments gives (4), not merely a triangular system of unknowns.

For every \(p>0\), the series
\[
f_p(x)=\frac{1}{\sqrt{x(1-x)}}\sum_{m=0}^{\infty}
                F_{m,p}T_{2m}(\sqrt x),\qquad 0<x<1 \tag{5}
\]
converges at each interior point. For rigor, the even \(2\pi\)-periodic function \(w(\theta)=h_p((1+\cos\theta)/2)\) belongs to \(L^1\): its integral on \([0,\pi]\) equals \(\int_0^1 f_p(x)dx\). It is analytic locally away from integer multiples of \(\pi\). Its cosine Fourier coefficients are precisely (4). At any interior \(\theta_0\in(0,\pi)\), the symmetrized difference
\[
\frac{w(\theta_0+u)+w(\theta_0-u)-2w(\theta_0)}
     {\sin(u/2)}
\]
belongs to \(L^1(0,\pi)\), using local smoothness at \(u=0\) and integrability elsewhere. The Dirichlet-kernel formula and the Riemann--Lebesgue lemma give Fourier convergence to \(w(\theta_0)\), proving (5). Fejer means also converge in the weighted \(L^1\) sense for \(h_p\), equivalently in ordinary \(L^1(0,1)\) for the corresponding density reconstructions. No claim is made of uniform convergence at the endpoints for all \(p\); the singular behavior at \(x=1\) can be strong when \(p<1/2\).

## 4. A genuinely convergent near-endpoint expansion with exact radius

Let \(B_j\) now denote Bernoulli numbers only in this section (not the Bessel factors of the earlier manuscript). Define
\[
d_1=\tfrac12,\quad d_{2j}=\frac{B_{2j}}{2j}\ (j\ge1),
 \quad d_{2j+1}=0\ (j\ge1).
\]
Set
\[
c_0=1,\qquad
c_n=\frac p n\sum_{k=1}^n k d_k c_{n-k}\quad(n\ge1). \tag{6}
\]
These are finite polynomials in \(p\) with rational coefficients, for example \(c_1=p/2\), \(c_2=p/12+p^2/8\), and \(c_3=p^2/24+p^3/48\).

**Theorem 4.** For \(t=-\log x\) and \(0<t<2\pi\),
\[
\boxed{f_p(e^{-t})=
      t^{p-1}\sum_{n=0}^{\infty}\frac{c_n t^n}{\Gamma(p+n)} .} \tag{7}
\]
The power series after factoring out \(t^{p-1}\) is holomorphic in \(|t|<2\pi\), has radius of convergence **exactly** \(2\pi\) for every \(p>0\), and admits an explicit geometric truncation bound.

**Proof of convergence and equality.** The analytic kernel of the positive convolution construction is
\[
\eta(t)=\frac1{1-e^{-t}}-\frac1t
       =\sum_{k\ge1}d_k\frac{t^{k-1}}{(k-1)!},\quad |t|<2\pi.
\]
Indeed the Bernoulli generating function gives \(\eta(t)=1/2+\sum_{j\ge1}B_{2j} t^{2j-1}/(2j)!\). For any \(0<R<2\pi\), its maximum on the disk of radius \(R\) is at most
\[
C_R=\frac12+2\zeta(2)\frac{R}{(2\pi)^2-R^2}, \tag{8}
\]
by \(|B_{2j}|/(2j)!=2\zeta(2j)/(2\pi)^{2j}\).

In the convolution formula of the earlier theorem, rescale all convolution arguments by \(t\). For each \(m\ge1\),
\[
t^{1-p}(a_p*\eta^{*m})(t)
=\frac{t^m}{\Gamma(p)}
  \int_{\Delta_m} v_0^{p-1}\prod_{i=1}^m\eta(tv_i)\,dv_1\cdots dv_m, \tag{9}
\]
where \(\Delta_m=\{v_i\ge0,\ \sum_{i=1}^m v_i\le1\}\) and \(v_0=1-\sum_{i=1}^m v_i\). The right side defines a holomorphic function of \(t\) for \(|t|<2\pi\), with absolute bound \(|t|^m C_R^m/\Gamma(p+m)\) on \(|t|\le R\) by the simplex beta integral. For \(m=0\) the normalized term is \(1/\Gamma(p)\). Normal convergence of the sum weighted by \(p^m/m!\) follows. Expanding the factors in (9) in their convergent Taylor series and using the beta integral termwise shows that the coefficient of \(t^n/\Gamma(p+n)\) in the normalized sum is
\[
c_n=[z^n]\exp\left(p\sum_{k\ge1}d_k z^k\right),
\]
where the expression on the right is a **formal** power series, not asserted convergent. Its derivative yields recurrence (6). The convolution construction equals the density, proving (7).

In particular, on \(|t|\le R\), the normalized holomorphic function has maximum at most
\[
K_R=\sum_{m=0}^\infty\frac{(pRC_R)^m}{m!\,\Gamma(p+m)}
   =\frac{{}_0F_1(;p;pRC_R)}{\Gamma(p)} .
\]
Cauchy's estimate yields the explicit bound, for \(0<t<R<2\pi\),
\[
\left|f_p(e^{-t})-
       t^{p-1}\sum_{n=0}^{N}\frac{c_n t^n}{\Gamma(p+n)}\right|
\le t^{p-1}K_R\frac{(t/R)^{N+1}}{1-t/R}. \tag{10}
\]

**Proof of the exact radius.** Put \(R_0=2\pi\). For some absolute \(C>0\), \(|d_k|R_0^k\le C(k-1)!\) for all \(k\ge1\), by the Bernoulli identity and the specified \(d_1\). For \(1\le m\le n\), the factorial convolution satisfies
\[
\sum_{k_1+\cdots+k_m=n,\ k_i\ge1}\prod_i(k_i-1)!
\ \le\ 3^{m-1}(n-m)!. \tag{11}
\]
For \(m=1\) this is equality. For two factors it follows from
\(\sum_{j=0}^N \binom Nj^{-1}\le3\), valid for \(N=0,1\) directly and for \(N\ge2\) because each of the \(N-1\) interior binomial coefficients is at least \(N\). Convolving inductively gives (11) for every \(m\).

The terms of formal exponential order at least two in \(c_n\) therefore obey
\[
|c_n-pd_n|R_0^n
 \le \sum_{m=2}^n\frac{(pC)^m}{m!}3^{m-1}(n-m)!
 \le C'_p(n-2)!\qquad(n\ge2), \tag{12}
\]
for a finite constant \(C'_p\). For even \(n\ge2\),
\[
d_n=(-1)^{n/2+1}\frac{2\zeta(n)(n-1)!}{R_0^n}.
\]
Thus \(c_n=pd_n(1+O_p(1/n))\) along the even subsequence. Since \(\Gamma(n)/\Gamma(n+p)\sim n^{-p}\), the \(n\)-th root of \(|c_n/\Gamma(n+p)|\) tends to \(1/R_0\) along that subsequence. This rules out a larger radius and completes the proof. \(\square\)

This exact radius is why the endpoint formula should be combined with the global Bessel series rather than analytically continued by an unjustified formal asymptotic expansion. It also provides a constructive way to evaluate near \(x=1\) with no cancellation from the slowly convergent outer residue sum.

## 5. Scope and reproducibility

The earlier global Bessel expansion is a complete explicit answer under a convergent-special-function-series interpretation of the original request; (3)--(5) now prove and fully determine its requested Chebyshev reconstruction, and (6)--(10) supply a second representation effective near the right endpoint. Theorems 1--3 show why no finite D-finite expression of the specified kind can replace them. The original question does not define a finite closed-form class, so it remains conservatively uncounted pending independent scope and priority review. In particular these theorems are not an assertion that no expression involving arbitrary known functions exists.

The companion simulation checks (3) at all 1681 pairs \(0\le n,m\le40\) with exact rational arithmetic and compares (7) to high-precision de Hoog Laplace inversion at six parameter pairs. These numerical comparisons are diagnostics, not the proof. All analytic claims above are proved for every \(p>0\).

References: the original MO220144 question and its edit, the two earlier linked manuscripts, NIST DLMF [24.2.1](https://dlmf.nist.gov/24.2.E1) for the Bernoulli generating function and [25.6.2](https://dlmf.nist.gov/25.6.E2) for the even zeta values. Standard distribution identities used here are explicitly stated; the usual point-supported distribution characterization is the only distribution structure theorem needed.
