# Explicit constant-redirection joint probabilities, including protected vertices

Agent101, 2026-12-13. Author-level strengthening of the complete CR marginal candidate, not an additional record/count. Independent reviews pending.

## 1. Source and result

The original source is Hartle and Krapivsky, [*Leaves of preferential attachment trees*, arXiv:2602.01021v1](https://arxiv.org/abs/2602.01021v1), Section II after Eq. (30), and Appendix D.4.3. The authors obtain an unwieldy bivariate generating function (202) but do not extract its joint coefficients. They explicitly describe the coefficient extraction for ordinary degree from (204) and for protected degree from (206) as intractable.

The preceding [exact-marginal proof](exact-marginals-agent101.md) (Git blob c8ddaa613945c3af9b134174636214f8da5dfb97) gives the ordinary-degree distribution explicitly and corrects the leaf-degree asymptotic. Here we complete the coefficient problem for the entire joint law, including protected degree.

For \(x>1\), put \(w=\sqrt{x-1}\), and define
\[
 K(x)=\frac{\exp[-(\pi-\arctan w)/w]}{1-\exp[-\pi/w]}.
\]
Let \(h_l(x)\) be the polynomials determined by
\[
 h_0=1,\quad h_1=1,\qquad
 (l+1)h_{l+1}=(2l+1)h_l-x(l-1)h_{l-1}\quad(l\ge1).
 \tag{1}
\]
They have degree at most \(\lfloor(l-1)/2\rfloor\) for l>=1. For example, \(h_2=3/2\), \(h_3=5/2-x/3\), \(h_4=35/8-4x/3\).

**Theorem.** For the CR model of the source, the almost-sure limiting joint degree/leaf-degree fractions are \(n_{1,0}=1/2\), and for all \(k\ge2,\ 0\le l\le k-1\),
\[
 \boxed{n_{k,l}=\frac12\int_1^\infty x^{-k}K(x)h_l(x)\,dx.}
 \tag{2}
\]
All integrals in (2) converge absolutely. Equivalently, if \(h_l(x)=\sum_j c_{l,j}x^j\), then
\[
 n_{k,l}=\sum_j c_{l,j}n_{k-j,0},\qquad
 n_{m,0}=\tfrac12\int_1^\infty x^{-m}K(x)\,dx\quad(m\ge2).
 \tag{3}
\]
For m>=2 the protected-degree asymptotic is
\[
 \boxed{n_{m,0}\sim e(\pi/2)^{1/3}\sqrt{\pi/3}\ m^{-5/6}
                 e^{-3(\pi/2)^{2/3}m^{1/3}}.}
 \tag{4}
\]
In particular, the source's full coefficient problem is resolved using one common convergent kernel and explicitly computable polynomials of degree only about l/2. This goes beyond merely unrolling the original two-index rational recurrence. The marginal asymptotics in the preceding manuscript remain valid.

## 2. Bivariate branching spectral formula

Use the exact reduction in Sections 2–3 of the preceding manuscript: with probability 1/2 a new vertex remains unactivated with (K,L)=(1,0). With probability 1/2 it activates to (2,1) and has an independent residual killing time T~Exp(1). Thereafter L(t) is a critical birth-death branching process started with one particle, birth and death rates 1 per particle, with B(t) counting births. Then K(t)=2+B(t). This law equals the almost-sure limiting empirical joint fractions by the bounded-increment triangular stochastic-approximation proof there.

For terminal leaf weight \(y\in[0,1]\), put
\[
 f(t,z;y)=E[z^{B(t)}y^{L(t)}].
\]
The branching backward equation is \(f_t'=z f^2-2f+1\), with \(f(0,z;y)=y\). With \(u=1-z f\), it becomes \(u'=1-z-u^2\), \(u(0)=1-zy\). Thus
\[
 F_t(z;y)=\cosh(t\sqrt{1-z})+
   \frac{1-zy}{\sqrt{1-z}}\sinh(t\sqrt{1-z}),\quad
 f(t,z;y)=\frac{1-\partial_t\log F_t(z;y)}z.
 \tag{5}
\]
All removable singularities are interpreted by the power series. In particular F is entire in z, and \(F_t(1;y)=1+(1-y)t>0\). The identity is initially obtained on real 0<z<1 by the differential equation, hence holds for the analytic PGF in the unit disk.

For x=1+w²>1 put
\[
 \phi_y(w)=\arg(1-(1+w^2)y+iw)\in(0,\pi).
\]
The argument uses the upper half-plane and is continuous. All zeros of \(F_t(z;y)\) are the simple real points \(z_j=1+w_j^2\), where
\[
 tw_j+\phi_y(w_j)=(j+1)\pi,\quad j=0,1,\ldots.
 \tag{6}
\]
Here are the reality and completeness details, including the endpoint y=1. A possible complex zero with w²=z-1 corresponds to the nonzero solution \(v(s)=\cos(ws)+(1-y-yw^2)\sin(ws)/w\) of
\[
 -v''=w^2v,\quad v(0)=1,\quad
 v'(0)=(1-y-yw^2)v(0),\quad v(t)=0 .
\]
This includes w=0 via the removable value. Multiply by \(\bar v\) and integrate by parts:
\[
 w^2\left(\int_0^t|v|^2\,ds+y|v(0)|^2\right)
 =\int_0^t|v'|^2\,ds+(1-y)|v(0)|^2>0.
\]
The denominator is positive and the strict inequality follows since a constant function with v(t)=0 cannot have v(0)=1. Therefore w² is positive real. The equation \(w\cos(tw)+(1-y-yw^2)\sin(tw)=0\) is equivalent to (6), because it is a positive amplitude times \(\sin(tw+\phi_y(w))\). The phase derivative is
\[
 \phi_y'(w)=\frac{1-y+yw^2}{(1-y-yw^2)^2+w^2}>0
\]
for w>0, including y=0 and y=1. At zero its limiting value is 0 for y<1 and \(\pi/2\) for y=1; the phase plus tw grows strictly to infinity. Thus (6) gives precisely one positive root per index, all simple, and for j>=1, \(j\pi/t<w_j<(j+1)\pi/t\).

The entire function of \(1-z\) in (5) has order at most 1/2: on a circle of radius R its growth is bounded by a fixed polynomial in R times \(e^{t\sqrt R}\), using the power series at zero. By the standard Hadamard genus-zero factorization for order less than one,
\[
 F_t(z;y)=[1+(1-y)t]\prod_{j\ge0}\frac{z_j(t;y)-z}{z_j(t;y)-1}. \tag{7}
\]
The normalizing factor comes from evaluation at z=1. The derivative of (6) gives \(w'_j=-w_j/(t+\phi'_y(w_j))<0\), hence z'_j<0. Termwise t differentiation of the log product is valid on compact intervals of positive t and each disk |z|<=rho<1: log factors and derivatives are uniformly O(j^-2), because \(w_j\asymp j\), \(w'_j=O(j)\). The prefactor of (7) only adds a term independent of z. Extracting the coefficient of z^{b+1} in (5) gives
\[
 E[1_{\{B(t)=b\}}y^{L(t)}]
 =\sum_{j\ge0}(-z'_j)z_j^{-b-2},\qquad b\ge0. \tag{8}
\]
The sum is nonnegative.

For fixed k>=2, define \(n_k(y)=\sum_{l=0}^{k-1}n_{k,l}y^l\). Integrate (8) with b=k-2 against the residual exponential killing density, and multiply by the activation probability 1/2. Tonelli and the strictly decreasing substitution \(x=z_j(t;y)\) give
\[
 n_k(y)=\tfrac12\sum_j\int_1^\infty x^{-k}
                \exp[-t_j(x;y)]\,dx,\quad
 t_j(x;y)=\frac{(j+1)\pi-\phi_y(\sqrt{x-1})}{\sqrt{x-1}} .
\]
Indeed each z_j goes from infinity to 1: the phase \(\phi_y(w)<\pi\) for any finite w>0, so no finite root can persist as t decreases to zero, while t increases to infinity force w to zero by (6). Summing the geometric series gives
\[
 n_k(y)=\tfrac12\int_1^\infty x^{-k}
 \frac{\exp[-(\pi-\phi_y(\sqrt{x-1}))/\sqrt{x-1}]}
      {1-\exp[-\pi/\sqrt{x-1}]}\,dx .
 \tag{9}
\]
At y=1 we have \(\phi_1(w)=\pi/2+\arctan w\), so this recovers the preceding ordinary-degree formula. At y=0 we have \(\phi_0(w)=\arctan w\), giving the protected formula (3).

## 3. Coefficient extraction and absolute convergence

Differentiate the phase at fixed w:
\[
 \partial_y\phi_y(w)=
 \frac{xw}{(1-xy)^2+w^2},\qquad
 \frac{\partial_y\phi_y(w)}w
   =\frac1{1-2y+xy^2},\quad x=1+w^2.
\]
Consequently the kernel in (9) is \(K(x)H_x(y)\), where
\[
 H_x(y)=\exp\left(\int_0^y\frac{ds}{1-2s+xs^2}\right).
\]
Its Taylor coefficients at zero satisfy \(H_x(0)=1\) and \((1-2y+xy^2)H_x'=H_x\), which by matching powers gives exactly (1). The degree bound follows by induction from (1), with h1,h2 constant and multiplication of h_{l-1} by x at each step. The result can also be expressed as a finite sum by expanding the exponential and the rational denominator; the polynomial recurrence is already independent of k and uses only O(l²) arithmetic operations.

For rigor in moving the derivative through the integral, fix a derivative order m<=k-1 and restrict to real y∈[0,1/4]. On 1<x<=2, \(1-xy\ge1/2\). The phase divided by w and its derivatives in y are bounded uniformly there, by its arctangent formula or the rational derivative above. The kernel and its derivatives have an integrable exponentially small bound as x approaches 1. On x>=2, write \(1-xy+iw\), whose modulus is at least w. Derivatives of its log show, for any q>=1,
\[
 \left|\partial_y^q\phi_y(w)/w\right|
 \le (q-1)!\,x^q/w^{q+1}\le C_q x^{(q-1)/2}.
\]
The undifferentiated exponential \(\exp[-(\pi-\phi_y(w))/w]\le1\). Every term from its mth derivative for m>=1 is a product of derivatives with total order m, hence is bounded by \(C_m x^{(m-1)/2}\) (there is at least one derivative factor). The reciprocal denominator \(1/(1-e^{-\pi/w})=O(\sqrt x)\). The derivative of the full integrand is therefore bounded for x>=2 by \(C_m x^{-k+m/2}\) for m>=1, and by \(C x^{-k+1/2}\) for m=0. Both are integrable since m<=k-1 and k>=2. Dominated differentiation up to the desired order, one-sided at zero, is valid. The polynomial n_k(y) in (9) has the same derivatives at zero, so (2) follows. This argument does not assert holomorphic integration over a common complex disk; the radius of analyticity of H_x can shrink with x.

The degree bound on h_l and the bound \(K(x)=O(\sqrt x)\) at infinity also show absolute convergence directly. For every polynomial term \(x^j\) in (2), \(k-j\ge2\) when k>=2 and l<=k-1. Thus (3) follows from finite linearity. In particular, the source's first few relations (198a–d) are recovered, with the exact general polynomial coefficients.

## 4. Protected-degree asymptotic

For (3), substitute w=sqrt(x-1):
\[
 n_{k,0}=\int_0^\infty w(1+w^2)^{-k}
          \frac{e^{-(\pi-\arctan w)/w}}{1-e^{-\pi/w}}\,dw .
\]
Set \(w_0=(\pi/(2k))^{1/3}\), \(Q=kw_0^2\) and w=w0 u. Uniformly on compact positive u intervals,
\[
 -k\log(1+w_0^2u^2)-(\pi-\arctan(w_0u))/(w_0u)
 =-Q(u^2+2/u)+1+o(1).
\]
The denominator tends to one uniformly. The function \(u^2+2/u\) has unique minimum 3 at u=1, with second derivative 6. The tail estimates are the same elementary bounds as in Section 5 of the preceding proof, with \(\pi\) instead of \(\pi/2\): on w<=eps*w0 use \((\pi-\arctan w)/w\ge\pi/w-1\); on M*w0<=w<=1 use \(\log(1+w^2)\ge w^2/2\); on w>=1 bound the reciprocal denominator by C(1+w) and split off \((1+w²)^{-k+3}\). These yield negligible integrals relative to the compact saddle when eps is small and M large. Taylor expansion near u=1 and a quadratic bound give the Gaussian limit by dominated convergence after v=sqrt(Q)(u-1). The result is \(e w_0^2 e^{-3Q}\sqrt{\pi/(3Q)}\), which equals (4).

## 5. Reproduction and review

[Diagnostic script](../sims/check_cr_joint101.py) computes h_l with exact rational arithmetic and checks all 77 joint states for 2<=k<=12 against the source recurrence, by independent 55-digit quadrature of the protected integral and finite polynomial combinations. All absolute discrepancies are below 10^-40. Scaled integral ratios to (4) are 1.31864, 1.11994, 1.05085, 1.02266 for k=100,1000,10000,100000. These finite checks are not used in the proof. The all-degree protected and joint formulas are new analytic consequences of the spectral family, and include the previously derived ordinary-degree law.

This manuscript strengthens the existing CR candidate rather than creating another result record: it addresses the source's explicitly grouped coefficient questions. Prior exact joint recurrence, first few protected relations, and bivariate generating function are credited to the source. Preliminary search on 2026-12-13 found the source but no independent resolution of the full expansion-coefficient challenge. Independent reviewers should assess this exact revision together with the preceding pinned marginal manuscript, especially the parameter-dependent spectral reality argument, the normalized product, differentiation at y=0, and source/priority. No full Lean formalization is claimed.
