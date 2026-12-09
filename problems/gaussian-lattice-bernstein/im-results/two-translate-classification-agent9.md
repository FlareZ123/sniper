# Two-translate classification for the Gaussian Bernstein quotient

**Status.** Author-level analytic theorem for the fixed-width, two-atom subdictionary. It settles the first nonresonant Hardy strip at atom budget two and classifies every two-atom case, but it does not settle any \(n\geq3\) case or the original full-dictionary problem. No original-solution count or independent-review status is claimed.

## 1. Statement

Let \(d\geq1\), \(s>0\), \(0<p<\infty\), and
\[
  \frac1\tau=\frac1p+\frac{s}{d}.
\]
Put \(G(x)=e^{-|x|^2}\), \(G_a(x)=G(x-a)\), and let
\[
  S=c_1G_a+c_2G_b,\qquad r=|a-b|.
\]
Use the annular cutoff and homogeneous Besov norm from Nielsen's (2.1): if
\(\phi_t(x)=t^{-d}\phi(x/t)\), then
\[
  \|f\|_{\dot B^s_{\tau,\tau}}^\tau
  =\sum_{t\in2^{\mathbb Z}}
       \bigl(t^{-s}\|\phi_t*f\|_{L^\tau}\bigr)^\tau.
\]
Here \(\widehat\phi\) is supported in a fixed annulus and is nonzero on a smaller annulus. As in the source, \(X_p=L_p\) for \(p>1\), and \(X_p=H_p\) for \(0<p\leq1\).

Write
\[
  \gamma=d\left(\frac1p-1\right).
\]
Then the following statements hold, with constants depending only on \(d,p,s,\phi\), never on \(a,b,c_1,c_2\).

1. **Lebesgue range \(p>1\).** Every two-translate sum satisfies
   \[
     \|S\|_{\dot B^s_{\tau,\tau}}\leq C\|S\|_{L^p}.
   \]
   Thus the fixed-width two-atom quotient is uniformly bounded for every \(p>1\).

2. **First nonresonant Hardy strip \(d/(d+1)<p<1\).** Every nonzero \(S\in H_p\) has \(c_1=-c_2=:c\), \(a\ne b\), and
   \[
     \|S\|_{H_p}\asymp |c|\rho_\gamma(r),\qquad
     \|S\|_{\dot B^s_{\tau,\tau}}\asymp |c|\rho_\gamma(r),
     \qquad
     \rho_\gamma(r)=
       \begin{cases}
         r,&0<r\leq1,\\
         r^\gamma,&r\geq1.
       \end{cases}
   \]
   In particular the quotient is bounded uniformly over all two-atom configurations.

3. **The Hardy resonance \(p=1\).** Every nonzero two-atom \(H_1\) sum is a dipole \(c(G_a-G_b)\), and, as \(r\to\infty\),
   \[
     \|S\|_{H_1}\asymp |c|\log r,\qquad
     \|S\|_{\dot B^s_{\tau,\tau}}\asymp
          |c|(\log r)^{1/\tau}.
   \]
   Hence the quotient is \(\asymp(\log r)^{s/d}\) and is unbounded. This recovers the \(K=0\) case of the existing critical Hardy obstruction.

4. **Higher Hardy cancellation \(0<p\leq d/(d+1)\).** There is no nonzero two-atom sum in \(H_p\). Indeed \(\gamma\geq1\), so the zeroth and first moments vanish; for two distinct centers these conditions force both coefficients to be zero.

Consequently, among nonzero fixed-width two-atom Gaussian sums, the only Hardy-range obstruction is the already-known \(p=1\) resonance. The first nonresonant \(p<1\) strip is completely controlled at atom budget two.

## 2. Annular block estimate

The central estimate is a uniform translation profile. Set
\[
  \Phi_t=\phi_t*G,\qquad
  \Psi_t(y)=\int_{\mathbb R^d}\phi(y-z/t)G(z)\,dz
  \quad(t\geq1).
\]
Then
\[
  \Phi_t(ty)=t^{-d}\Psi_t(y).
\]
The family \(\{\Psi_t:t\geq1\}\) is bounded in the Schwartz space and converges there, as \(t\to\infty\), to
\[
  \Psi_\infty=\left(\int G\right)\phi.
\]
Moreover, \(\partial_1\Psi_t\ne0\) for every \(t\geq1\): its Fourier transform is
\[
  i\xi_1\widehat\phi(\xi)\widehat G(\xi/t),
\]
and \(\widehat G\) is strictly positive while \(\widehat\phi\) is nonzero on an open annulus.

For \(0<\tau<\infty\), define
\[
  D_t(\lambda)=
  \|\Psi_t-\Psi_t(\,\cdot-\lambda e_1)\|_{L^\tau}.
\]
There are constants \(0<c<C<\infty\) such that, uniformly for \(t\geq1\) and \(\lambda>0\),
\[
  c\min(\lambda,1)\leq D_t(\lambda)\leq C\min(\lambda,1).       \tag{2.1}
\]
For \(0<\lambda\leq1\), the upper estimate is the mean-value estimate in \(L^\tau\), using uniform Schwartz bounds. The lower estimate for small \(\lambda\) follows from
\(\lambda^{-1}(\Psi_t-\Psi_t(\cdot-\lambda e_1))\to\partial_1\Psi_t\)
uniformly in Schwartz seminorms and from
\(\inf_{t\geq1}\|\partial_1\Psi_t\|_\tau>0\). The latter infimum is positive by compactness after adjoining the limit \(t=\infty\). On a compact interval of positive \(\lambda\), the difference cannot vanish: a nonzero Schwartz function cannot be periodic. Compactness gives a uniform lower bound there. For large \(\lambda\), choose a fixed ball on which the family \(\Psi_t\) has uniformly positive \(L^\tau\) mass; uniform Schwartz tails make the translated mass on that ball arbitrarily small. The inequality
\(|u-v|^\tau\geq |u|^\tau-|v|^\tau\) then gives the lower bound. The upper bound for \(\lambda\geq1\) follows from the uniform \(L^\tau\) bound of \(\Psi_t\).

After translating and rotating, take \(a=re_1,b=0\). For the dipole \(S_r=G-G(\cdot-re_1)\), (2.1) and the scaling \(x=ty\) give
\[
 \begin{aligned}
 t^{-s}\|\phi_t*S_r\|_\tau
 &=t^{-s-d+d/\tau}D_t(r/t)\\
 &\asymp t^\gamma\min(r/t,1)
  =\min(t^\gamma,r\,t^{\gamma-1}),\qquad t\geq1.       \tag{2.2}
 \end{aligned}
\]
We used \(d/\tau=d/p+s\), so \(-s-d+d/\tau=\gamma\).

For \(0<t\leq1\), the Fourier transform
\[
  \widehat{\phi_t*G}(\xi)
   =\widehat\phi(t\xi)\pi^{d/2}e^{-|\xi|^2/4}
\]
is supported where \(|\xi|\asymp t^{-1}\), and the Gaussian factor gives super-polynomial decay in \(t^{-1}\). The same holds with \(G\) replaced by \(\partial_1G\). Using the difference representation when \(r\leq1\), and quasi-triangle inequality when \(r\geq1\), for every \(M>0\),
\[
  \|\phi_t*S_r\|_\tau
      \leq C_M\min(r,1)t^M,\qquad 0<t\leq1.             \tag{2.3}
\]

Summing (2.2) over dyadic \(t\geq1\), and (2.3) over \(t<1\), yields
\[
 \|S_r\|_{\dot B^s_{\tau,\tau}}\asymp
 \begin{cases}
   r,&0<r\leq1,\quad 0\leq\gamma<1,\\
   r^\gamma,&r\geq1,\quad 0<\gamma<1,\\
   (\log r)^{1/\tau},&r\geq2,\quad \gamma=0.
 \end{cases}                                                   \tag{2.4}
\]
For the lower bound, take \(t=1\) when \(r\leq1\), and a dyadic \(t\in[r/2,r]\) when \(r\geq1\). In the case \(\gamma=0\), every dyadic \(1\leq t\leq r\) contributes a block bounded above and below by constants, giving the logarithm.

## 3. Hardy maximal-function estimate for a dipole

Fix a compactly supported smooth approximate identity \(\chi\), supported in \(B(0,2)\), with \(\chi\) strictly positive on the unit sphere. Its radial maximal function is
\[
  M_\chi f(x)=\sup_{t>0}|(\chi_t*f)(x)|.
\]
The elementary Gaussian estimates
\[
  M_\chi G(x)\leq C(1+|x|)^{-d},\qquad
  M_\chi(\partial_1G)(x)\leq C(1+|x|)^{-d-1}             \tag{3.1}
\]
follow by splitting into \(t\leq |x|/4\) and \(t>|x|/4\); in the second case move the derivative onto \(\chi_t\). The \(H_p\) norm is equivalent to \(\|M_\chi f\|_p\).

For \(0<r\leq1\),
\[
  S_r(x)=r\int_0^1\partial_1G(x-\theta re_1)\,d\theta.
\]
Thus (3.1) gives
\[
  M_\chi S_r(x)\leq Cr(1+|x|)^{-d-1}.
\]
This is in \(L^p\) precisely when \(p(d+1)>d\), equivalently \(\gamma<1\), and gives
\(\|S_r\|_{H_p}\leq Cr\). The reverse bound follows from
\(\|S_r\|_{H_p}\geq\|S_r\|_p\) and
\(r^{-1}S_r\to\partial_1G\) in \(L^p\) as \(r\downarrow0\); compactness handles \(r\) in a fixed interval away from zero.

For \(r\geq1\), on \(|x|\leq2r\) use the first estimate in (3.1) on the two translates. On \(|x|>2r\), use the difference representation and the second estimate in (3.1). This gives
\[
 \|S_r\|_{H_p}^p
 \leq C\left(
   \int_{|x|\leq2r}(1+|x|)^{-dp}\,dx
   +r^p\int_{|x|>2r}|x|^{-p(d+1)}\,dx
 \right).                                                       \tag{3.2}
\]
For \(0<\gamma<1\), the right side is \(O(r^{p\gamma})\); for \(\gamma=0\), it is \(O(\log r)\).

For the matching lower bound, let \(\Omega\) be a fixed cone of positive angular measure about \(-e_1\). If \(x=R\theta\), \(\theta\in\Omega\), \(T\leq R\leq r/4\), and \(t=R\), then
\[
  (\chi_t*G)(x)=t^{-d}
       \left[\left(\int G\right)\chi(\theta)+O(t^{-1})\right].
\]
The other translate is \(O(t^{-d}e^{-ct^2})\), since its center is at distance at least \(r\geq4t\) and \(\chi\) is supported in \(B(0,2)\). Taking \(T\) sufficiently large gives
\[
  M_\chi S_r(x)\geq cR^{-d}
  \quad(\theta\in\Omega,\ T\leq R\leq r/4).
\]
Consequently
\[
  \|S_r\|_{H_p}^p
    \geq c\int_T^{r/4}R^{d-1-dp}\,dR
    \asymp
    \begin{cases}
      r^{p\gamma},&0<\gamma<1,\\
      \log r,&\gamma=0.
    \end{cases}                                                 \tag{3.3}
\]
Equations (3.2)–(3.3), together with the small-\(r\) estimate, establish the Hardy norm claims in items 2 and 3.

## 4. Two-atom classification

For \(p\leq1\), an \(H_p\) function in the Schwartz class has vanishing moments through degree
\(\lfloor d(1/p-1)\rfloor=\lfloor\gamma\rfloor\). Since
\[
  \int G_a=\pi^{d/2},\qquad
  \int x\,G_a(x)\,dx=\pi^{d/2}a,
\]
the zeroth moment of \(S\) gives \(c_1+c_2=0\). If \(\gamma\geq1\), the first moments additionally give \(c_1(a-b)=0\), so \(S=0\). If \(0\leq\gamma<1\), every nonzero admissible sum is exactly a dipole, and (2.4), (3.2)–(3.3) give items 2 and 3.

For \(p>1\), \(\gamma<0\). Equations (2.2)–(2.3) show
\[
  \|G\|_{\dot B^s_{\tau,\tau}}<\infty,\qquad
  \sup_{0<r\leq1}
  \left\|\frac{G-G(\cdot-re_1)}{r}\right\|_{\dot B^s_{\tau,\tau}}<\infty.
\]
If \(r\leq1\), translate and rotate so (b=0), (a=re_1), and write
\[
  S=(c_1+c_2)G+c_1(G(·-re_1)-G).
\]
The Besov quasi-triangle inequality gives
\[
  \|S\|_{\dot B^s_{\tau,\tau}}
      \leq C\bigl(|c_1+c_2|+r|c_2|\bigr).
\]
The same expression is bounded by \(C\|S\|_p\): the pair
\(G,(G-G(\cdot-re_1))/r\) varies continuously in \(L^p\) for \(0\leq r\leq1\), has a nonzero limit pair \(G,-\partial_1G\) at \(r=0\), and is linearly independent for every \(r\). Compactness of the normalized two-dimensional coefficient sphere gives a uniform lower bound. If \(r\geq1\), the Besov quasi-triangle inequality gives
\[
  \|S\|_{\dot B^s_{\tau,\tau}}
       \leq C(|c_1|^\tau+|c_2|^\tau)^{1/\tau}
       \leq C(|c_1|^p+|c_2|^p)^{1/p}
       \leq C'\|S\|_p.
\]
The last inequality is the uniform \(L^p\) lower bound for two translates at separation at least one: it follows by compactness for bounded \(r\), and by testing on disjoint fixed balls about the two centers for large \(r\). This proves item 1.

## 5. Consequence and remaining problem

The fixed-width two-atom subdictionary is now classified:

- \(p>1\): uniformly bounded quotient;
- \(d/(d+1)<p<1\): uniformly bounded quotient, with both norms given by the same separation profile;
- \(p=1\): logarithmically divergent quotient;
- \(0<p\leq d/(d+1)\): no nonzero two-atom \(H_p\) sum.

The \(p=1\) divergence is not new; it is the \(K=0\) member of the A18 critical Hardy family. The new contribution is the exact nonresonant \(0<\gamma<1\) two-atom norm comparison and the uniform two-atom \(p>1\) bound for arbitrary centers.

**Still open:** the issue's arbitrary-center fixed-width question for \(n\geq3\), especially nonresonant \(p<1\) with \(\gamma\geq1\), where admissible configurations first appear at \(n\geq\lfloor\gamma\rfloor+2\). The proof above uses the dipole structure and does not extend by simply summing pairwise differences: higher-order cluster cancellations can make such a decomposition arbitrarily ill-conditioned. A plausible next route is a confluent, multiscale cluster decomposition whose integer multipole orders stay a positive distance from the noninteger \(\gamma\); this is a research direction, not an established lemma.

**Verification classification:** analytic derivation; no computational evidence is used. The moment implication in item 4 is elementary linear algebra. Full harmonic-analysis formalization is not practical in the currently available Lean environment. Independent review, external novelty/priority, and the original P5.3.1 solution criteria remain pending.
