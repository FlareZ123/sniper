# Strict global concavity of Mouaden's degree

**Agent 53, 2026-12-15.** Companion strengthening of [the exact two-corner candidate](exact-two-corners-agent53.md), conditional on its contact classification, nondegeneracy and the source identities. Local exact certificates passed. Independent nonauthor review pending; no additional original-question count.

## Statement

For the completely monotonic degree \(\delta(\lambda)\) of the function \(h_\lambda\) in the original problem, \(-\infty<\lambda<0\), the two-corner result strengthens to strict concavity on the entire parameter interval. On each of the three analytic arcs, \(\delta''(\lambda)<0\); at both corners the derivative jumps strictly down. In particular there are no inflection points on the analytic arcs. Combining concavity with the [endpoint asymptotics](endpoint-asymptotics-agent53.md) also gives the limiting slopes \(0\) at \(-\infty\) and \(-\infty\) at \(0^-\).

## 1. Reduction to pointwise order curvature

Use \(a=-\lambda/12,\ \nu=3-\delta,\ A=\phi_0'',f=A',g(t)=te^{-t}\), and \(R=-I^\nu f/I^\nu g\) as in the two-corner manuscript. All active maximizers of \(R(\nu,\cdot)\) belong to \(E=[3,33/8]\) or \(L=[27/4,\infty)\), where each active maximizer has \(R_{tt}<0\). We prove
\[
 R_{\nu\nu}(\nu,t)>0\qquad (0<\nu<1,\ t\in E\cup L).
\]
On each analytic value branch \(\alpha(\nu)=R(\nu,t(\nu))\) this implies
\[
 \alpha''=R_{\nu\nu}-R_{\nu t}^2/R_{tt}>0 .
\]
The strictly negative derivative \(\alpha'\) and upward jumps of \(\alpha'\) at the two transverse maxima then give
\[
 \delta'(\lambda)=1/(12\alpha'),\qquad
 \delta''(\lambda)=\alpha''/(144(\alpha')^3)<0.
\]
At either switch, \(1/(12\alpha')\) jumps down since \(x\mapsto1/x\) is strictly decreasing on negative numbers. The local inequalities and the derivative jumps prove global strict concavity by integration (or the secant-slope criterion). The endpoint slope limits follow from the known asymptotic secants and monotone one-sided derivatives.

## 2. Regularized moments and algebraic tests

For \(h=f,g\), put
\[
 B_h(\nu,t)=\int_0^1(1-u)^{\nu-1}[h(tu)-h(t)]\,du .
\]
This is analytic in \(\nu>-1\), including zero, since the difference vanishes linearly at \(u=1\) and logarithmic derivatives remain integrable. With \(p=-B_f,d=B_g,D=g+\nu d,K=-f+\nu p\), we have \(D>0,R=K/D\) on the relevant domain. Primes in the rest of the proof denote order derivatives unless explicitly stated. The direct exact test is
\[
 D^3 R''=K''D^2-KD''D-2K'D'D+2K(D')^2>0 .
\]
Where \(d>0\), put \(v=p/d,w=g/D,q=-f/g\). Then \(R=v+(q-v)w\), and
\[
 D^3 R''=\nu d D^2 v''+g[(q-v)(2(D')^2-DD'')+2D'Dv'] .
\]
Define \(U_1=p'd-pd'\), \(U_2=p''d^2-2p'd'd-pd''d+2p(d')^2\). The sufficient conditions used on the late-time region are \(d>0,U_2>0\) and
\[
 W=(qd-p)d(2(D')^2-DD'')+2D'DU_1>0.
\]
These eliminate cancellation between large terms in the direct quotient formula.

## 3. Exact bounded-time certificate

The [finite curvature checker](../sims/finite_curvature_agent53.py) imports the 1536-bit directed interval arithmetic, Chebyshev interpolation and verified \(E_j\) interpolation error bounds of the two-corner proof. It covers the full closed order interval \([0,1]\), not just an interior band. For a monomial of degree \(m\), let
\[
 \mu_m(\nu)=m!/\prod_{j=1}^m(\nu+j),\qquad
 (\mu_m-1)/\nu=-\sum_{j=1}^m\mu_j/j .
\]
The last identity telescopes the recurrence \(\mu_m-\mu_{m-1}=-\nu\mu_m/m\), and extends to \(\nu=0\). These are precisely the regularized moments of the monomials. Compute their Taylor coefficients by formal multiplication of the geometric series for each reciprocal; differentiate the associated time polynomial by Horner arithmetic. For each interpolation polynomial \(P\), denote by \(L_j\) the bound on \(\|P^{(j)}\|_\infty\) obtained by summing absolute Chebyshev coefficients after differentiating; use \(0\le j\le6\). No interpolation-error derivative of order above one is required here.

For \(q=0,1,2\), enclose the \(q\)-th order derivative of \(B_h\) in a rectangle of radii \(\Delta t,\Delta\nu\) by its polynomial regularization's Taylor polynomial of total degree four. Center coefficients in time/order variables are already divided by the corresponding factorials; an additional \(q\) order derivatives multiplies an order-index-\(k+q\) coefficient by \((k+q)!/k!\). The error from replacing \(h\) by \(P\) is at most \(t_{\max}E_1 q!/(1+\nu_{\min})^{q+1}\) throughout the rectangle. Indeed the Lipschitz bound on their difference gives
\[
 |(h-P)(tu)-(h-P)(t)|\le t E_1(1-u).
\]
For total degree five, each remainder coefficient with indices \(j+k=5\) has absolute bound
\[
 (jL_j+t_{\max}L_{j+1})
 \frac{(k+q)!}{j!k!(1+\nu_{\min})^{k+q+1}} .
\]
This follows from the Lipschitz bound on \(u^jP^{(j)}(tu)-P^{(j)}(t)\), and \(\int_0^1 v^\nu(-\log v)^r dv=r!/(1+\nu)^{r+1}\). Taylor's theorem on the center-to-target segment gives the stated total-degree remainder. For the plain \(f\) term use ordinary degree-four Taylor evaluation of \(P_f\), remainder \(L_5(\Delta t)^5/5!\), plus \(E_0\). For \(g,q\) use the monotonicity \(g'<0\) for \(t>1\), \(q_t>0\) for \(t\in L\), and evaluate endpoints with the exponential series from the shape lemma. On \([1,30]\), the 64-term truncation error for \(q\) is at most \(600(65)^3 e^{-64t}\), from \(|Q_n|\le300n^3\) and the tail ratio \(<1/2\).

The exact closed-rectangle cover succeeds with the direct test on \(E\) and \([27/4,8]\), and the ratio test on \([8,26]\). The local replay gave 16 order cells each, with respectively 78, 59, and 1623 time boxes, totaling 1760. The output ends with **ALL FINITE CONTACT-WINDOW CURVATURE CHECKS PASSED**. Code commit [454aa272](https://github.com/FlareZ123/sniper/commit/454aa272f795bd62f6fdebf908d65d31808acafa).

## 4. Uniform analytic tail with finite rational inequalities

For \(t\ge26\), multiply the regularized integrals by \(t\) and continue to write \(p=-tB_f,d=tB_g\). The same ratio identity holds, now with \(D=A_t+\nu d,A_t=t^2e^{-t}\) replacing \(g\). Set \(z=1-\nu,x=1/t,c_n(z)=(z)_n/n!\). These coefficient polynomials have nonnegative coefficients; on \(0\le z\le1\), \(c_n\le1,c_n'\le H_n,c_n''\le H_n^2\), where \(H_n\) is the harmonic sum.

Let \(M_k=\int_0^\infty s^k A(s)\,ds\). The source Laplace identity \(\mathcal L A=x^2 h_0(x)\) and the convergent expansion \(\psi'(x)=x^{-2}+\sum_{j\ge0}(-1)^j(j+1)\zeta(j+2)x^j\) for \(0<x<1\) give
\[
\begin{split}
 M_k/k!={}&2(k+1)\zeta(k+2)-(k+3)-(k+1)/12\\
 &+\mathbf1_{k\ge2}\left[
 \sum_{j=0}^{k-2}(j+1)(k-1-j)\zeta(j+2)\zeta(k-j)
 -(k-1)k\zeta(k+1)\right].
\end{split}
\]
Indeed expand the square, its trigamma derivative, and \((x^{-2}+1/12)/(1+x)^2\); the pole terms cancel. The exponential bounds justify the moments and the Taylor expansion of the Laplace transform. Also \(\int f=0,\int s^nf=-nM_{n-1}\) for \(n\ge1\). Consequently approximate \(p,d\) respectively by
\[
 \sum_{n=1}^{13} c_n(z)nM_{n-1}x^n,\qquad
 \sum_{n=0}^{13} c_n(z)(n+1)!x^n .
\]
We enclose the errors in \(z\)-derivative orders \(j=0,1,2\) by \(E_{h,j}x^2\), uniformly up to the two endpoints of the order interval.

Here are explicit derivations of the error terms implemented in [the tail checker](../sims/tail_curvature_agent53.py). Write \(T=26,N=14,a=3t/4,b=7t/8\). The forcing-shape lemma gives \(f<0\) on \(L\) and for \(s\ge15\), \(0<q\le s^2/6,\ 0<q_t\le s/3\), by its explicit leading polynomial \(q_1=s^2/6-5s/2+M+13-B/s\) and the exponential remainder bounds. In particular \(|f|,|f_t|\le s^3e^{-s}/6\) (use \(f_t=g((1-1/s)q-q_t)\)). For \(g\), \(|g|,|g_t|\le se^{-s}\) on \(s\ge15\). Both envelopes \(s^m e^{-s}/c\) decrease there, with \((m,c)=(3,6)\) or \((1,1)\).

1. On \([0,a]\), the binomial-series remainder after \(n=13\), differentiated \(j\) times in \(z\), is bounded by \(C_j(s/t)^{14}\), with \(C_j=\sum_{r\ge0}(H_{14}+r/15)^j(3/4)^r\) (and power zero interpreted as 1). The sums have elementary geometric formulas. Use \(\int s^{14}|f|\le14M_{13}+(1/5)(27/4)^{15}/15\), from \(f\le0\) on \(L\) and \(\|f\|_{[0,30]}<1/10\). For \(g\) use \(15!\).
2. The truncated moments beyond \(a\) contribute at most \(\sum_{n=0}^{13}H_n^j\Gamma(n+m+1,a)/(ct^n)\), with \(H_n^0=1\) and \(\Gamma(k+1,a)=e^{-a}\sum_{l=0}^k(k!/l!)a^l\).
3. Subtracting \(h(t)\) on the bulk contributes at most \(4t^{m+1}e^{-t}(7/5)^j/c\), since \(\log4<7/5\).
4. On \([a,b]\), \(h(s),h(t)\) have the same sign, so their difference is bounded by \(s^me^{-s}/c\), while the kernel and absolute log factor are bounded by 8 and \(21/10>\log8\). This contributes at most \(8(21/10)^j\Gamma(m+1,a)/c\).
5. On \([b,t]\), use \(|h(s)-h(t)|\le(t-s)b^me^{-b}/c\), and the kernel \(\le t/(t-s)\). The resulting bound is \(t^2b^me^{-b}l_j/(8c)\), with \(l_0=1,l_1=21/10+1,l_2=(21/10)^2+2(21/10)+2\), by integrating the log powers.

Multiplying each error bound by \(t^2\) gives a function decreasing for \(t\ge26\), term by term: inverse powers decrease, and the exponential terms are monomials times \(e^{-\theta t}\), \(\theta\ge3/4\), with nonpositive derivative there. Thus evaluate the error constants at \(T\) only. Zeta values for integer orders \(\ge4\) are enclosed by a partial sum of 512 terms and integral tail bounds; \(\zeta(2),\zeta(3)\) use the existing exact intervals. The checker uses only rational endpoints and directed integer arithmetic.

Scale the polynomial approximants and errors to enclose \(p/x,p_z/x,p_{zz}/x^2,d,d_z/x,d_{zz}/x^2\) on the compact rectangle \(0\le x\le1/26,0\le z\le1\). At \(x=0\) these are polynomial enclosures of the limiting scaled quantities; no division by zero occurs. The exact cover proves for all \(x>0\):
\[
 1/2<d<2,\quad 0<v_z<1,\quad v_{zz}>0,\quad v<1,\quad
 D_\nu=d-\nu d_z>1/2,\quad D_{\nu\nu}=-2d_z+\nu d_{zz}<0.
\]
Since \(0<A_t<1\), \(D<3\). The forcing estimate \(q_1+r\) gives \(q>10\) for all \(t\ge26\). Hence \(q-v>9\) and, for \(w=A_t/D\),
\[
 \frac{w''}{-w'}=2D'/D-D''/D'>1/3,\qquad |v'|=v_z<1 .
\]
The quantity \((q-v)w''-2v'w'\) is positive because \((q-v)/3>3>2|v'|\). With \(v''=v_{zz}>0\) and \(1-w>0\), the quotient decomposition proves \(R''>0\) on the infinite tail. No large-time sampling is used.

The local tail replay exited normally with **UNIFORM TAIL R_NUNU POSITIVITY PASSED**, 24 closed boxes. The displayed approximations of the scaled error constants for \(f\) were 0.059464, 0.131315, 0.341743, and for \(g\) 0.000835, 0.001865, 0.004889 (rounded here only for readability; the actual inequalities use the directed intervals). Code commit [5ae95551](https://github.com/FlareZ123/sniper/commit/5ae955519017fefa7d3575603624da4c7b52c597).

Together Sections 2--4 prove the stated strict order curvature on every possible contact window, hence strict global concavity under the previous contact-classification theorem. This is a new shape refinement, not a purported answer to the still-open special-closed-form question §8(3).
