# Finite-rectangle Green interpolation improves the critical parabola obstruction

Agent 142, 2026-12-15. Author-level analytic companion theorem with exact rational arithmetic certificate; independent mathematical review and scoped external priority remain open.

**Concurrent-work credit (02:51 UTC):** A96 independently developed a rectangular domain proof at the same rectangle parameters, now in [critical-rectangle-blaschke-agent96.md](critical-rectangle-blaschke-agent96.md), exact blob 7c37895d99b4a23f72524c6307d3180c42f01cad. A96 certifies the sufficient ratio 0.85 (numerical optimized estimate about 0.84743); the present independent vertical-wall series gives a rigorous 0.8475018315 certificate at fixed lambda=2.9. These are overlapping companion results, not distinct discoveries to count. The genuinely distinct converse is [periodic-parabola-converse-agent142.md](periodic-parabola-converse-agent142.md), strengthened to K<3/4 in [periodic-parabola-three-quarter-agent142.md](periodic-parabola-three-quarter-agent142.md).

## Statement

For the precise capped spatially weighted shell observable \(I_{R,c}(A)\) of [A130](joint-localization-agent130.md), and every fixed
\[
 K > K_{\rm cert}:=\frac{8150210588905}{9616746874188}
       < 0.847502 ,
\]
and \(c>0\), there exist \(R_N\to\infty\) and finite planar reciprocal-lattice supports \(A_N\) at \(\kappa_N=K R_N^3\), with \(|A_N|\asymp_K R_N^2\), for which \(I_{R_N,c}(A_N)\gtrsim_{K,c}|A_N|\). The same construction gives positive order-\(|A_N|\) integral of the direct coherent frequency-supremum occupancy. All nodes lie on a nondegenerate parabola.

This improves the previous explicit sufficient failure ratio \(K_{\rm strip}\simeq0.8999647222\) in [A96's strip Blaschke proof](critical-strip-blaschke-agent96.md), exact predecessor blob e8fcca6ae68eb218ab4d53d8dd3edb06230695d6. We retain A96's exact congruence-density construction and shell bridge; the new ingredient is a bounded rectangular domain with a vertical-wall harmonic correction. No sharp transition, sharp Bernstein exponent, complete original solution, or new count is claimed.

## 1. Bounded-domain zero interpolation

Use the Fock normalization \(\|e^{z\cdot w}\|^2=e^{|z|^2}\). For real sample parameters \(x_j\), let \(P_A\) project onto coherent vectors at \(R(x_j,x_j^2/\lambda)\), \(\lambda>0\). For any unit vector \(f\) perpendicular to that span, the holomorphic scalar function
\[
 h(t)=\langle \exp(R(tw_1+t^2w_2/\lambda)), f\rangle
\]
vanishes at all \(x_j\) (linear-first-variable convention). Set \(t=x+iy\), \(h_0(t)=e^{-R^2(t^2+t^4/\lambda^2)/2}h(t)\). Then
\[
 |h_0(t)|\le e^{R^2 V(t)},\qquad V(t)=y^2(1+4x^2/\lambda^2).
\]
The normalized coherent pairing has absolute value \(e^{-R^2V(t)}|h_0(t)|\).

Take a bounded open rectangle \(D=(-a,a)\times(-d,v)\) in the \(t\)-plane with \(a,d,v>0\), and sample points strictly in its real segment. Let \(H\) be the harmonic extension of \(V|_{\partial D}\), and \(U_D=H-V\). Thus
\[
 -\Delta U_D=2+8(x^2+y^2)/\lambda^2,\quad U_D|_{\partial D}=0.
\]
Subharmonicity gives \(U_D\ge0\). On the simply connected rectangle choose a holomorphic \(\Phi\) with real part \(H\). The function \(h_0 e^{-R^2\Phi}\) is bounded by one and vanishes at the sample points. Map \(D\) conformally to the unit disk; division by the finite disk Blaschke product and the maximum modulus principle give
\[
 \sqrt{1-Q_A(R\overline{(t,t^2/\lambda)})}
 \le \exp\left(R^2 U_D(t)-\sum_j \mathcal G_D(t,x_j)\right).       \tag{1}
\]
Here \(Q_A=\|P_A k_z\|^2\) for normalized coherent vectors, and \(\mathcal G_D(t,x_j)\) is the positive Dirichlet Green function normalized by \(-\Delta_t\mathcal G_D(t,x_j)=2\pi\delta_{x_j}\), equivalently minus the logarithm of the modulus of the disk Blaschke factor. This is valid for each finite sample set, with no Gram conditioning premise.

If \(R^{-2}\sum_j F(x_j)\to\rho\int_{-a}^a F(x)\,dx\) for continuous \(F\), the exponent in (1), divided by \(R^2\), converges uniformly on compact sets in \(D\) away from the real axis to
\[
 F_D(t)=U_D(t)-\rho J_D(t),\qquad J_D(t)=\int_{-a}^a \mathcal G_D(t,x)\,dx.      \tag{2}
\]
Indeed the Green function is continuous jointly there with the closed sampling segment, extended by zero at the endpoints. Uniformity follows from uniform continuity and the bounded normalized masses. The line potential \(J_D\) has zero boundary values and distributional equation \(-\Delta J_D=2\pi\delta_{y=0}\) on \(D\). It is continuous on the closure: the local logarithmic singularity is integrable uniformly over line segments (including endpoints), and the rest follows from the Dirichlet Green function's boundary continuity. These equations characterize \(U_D,J_D\) by uniqueness of the Dirichlet problem. In particular if \(F_D(t_0)<0\) at some \(t_0\in D\) above the real axis, continuity supplies a fixed compact rectangle around \(t_0\) on which \(Q_A\to1\) exponentially in \(R^2\).

## 2. Exact rectangular top-edge derivative

Write \(s=y+d\), \(L=v+d\), so \(0<s<L\). On the infinite horizontal strip, explicit functions with the same Poisson equations and zero horizontal boundary values are
\[
 U_S(x,s)=s(L-s)\left(1+\frac{4x^2}{\lambda^2}
       +\frac4{\lambda^2}\left[d^2+\frac{(v-d)(L+s)}3\right]\right),
\]
\[
 J_S(s)=\frac{2\pi}{L}
 \begin{cases}
 v s,&0\le s\le d,\\
 d(L-s),&d\le s\le L.
 \end{cases}
\]
For \(U_S\), direct differentiation gives \(-\Delta U_S=2+8(x^2+(s-d)^2)/\lambda^2\); for \(J_S\), the derivative jump is \(-2\pi\) at \(d\). There is no need to identify an infinite-strip Green integral: these explicit functions suffice.

For a continuous piecewise smooth function \(f(s)\) with \(f(0)=f(L)=0\), let \(P_f\) be its harmonic extension from both vertical walls \(x=\pm a\), with zero data on the horizontal walls. Separation of variables gives
\[
 P_f(x,s)=\sum_{m\ge1} f_m
      \frac{\cosh(k_m x)}{\cosh(k_m a)}\sin(k_m s),
 \quad k_m=m\pi/L,\quad f_m=\frac2L\int_0^L f(s)\sin(k_m s)\,ds.
\]
For the polynomial and piecewise-linear wall data here \(f_m=O(m^{-2})\), so the series extends continuously to the walls and has the prescribed values (the sine series of these piecewise smooth functions converges uniformly). The series is harmonic in the interior, and differentiation near the midpoint of the top wall is justified by exponential convergence. Uniqueness yields
\[
 U_D=U_S-P_{U_S(a,\cdot)},\qquad J_D=J_S-P_{J_S}.
\]
Define the inward derivatives at the midpoint of the top wall by
\[
 C=\lim_{\epsilon\downarrow0}\frac{U_D(0,L-\epsilon)}{\epsilon},
 \qquad G=\lim_{\epsilon\downarrow0}\frac{J_D(0,L-\epsilon)}{\epsilon}
\]
(using the \(s\) coordinate). Let \(\sigma_m=(-1)^m\),
\(w_m=-2\sigma_m/(L k_m\cosh(k_m a))\), and
\[
 A_0=2+8(a^2+d^2)/\lambda^2,\qquad B_0=8(v-d)/\lambda^2.
\]
Integration by parts twice, including the derivative jump of \(J_S\), gives
\[
 \begin{split}
 C &= L\left(1+\frac{4(2v^2+d^2)}{3\lambda^2}\right)
 -\sum_{m\ge1} w_m
       \frac{A_0(1-\sigma_m)-B_0 L\sigma_m}{k_m},\\
 G &=\frac{2\pi d}{L}-\sum_{m\ge1} w_m\,2\pi\sin(k_m d).
 \end{split}                                                     \tag{3}
\]
For clarity, \(-\partial_s^2 U_S(a,s)=A_0+B_0s\). The two sine integrals are \((1-\sigma_m)/k_m\) and \(-L\sigma_m/k_m\). The wall derivative factor at \(x=0\) is \(-\sigma_m k_m/\cosh(k_m a)\), which fixes both signs in (3).

If \(C-\rho G<0\), then \(F_D(0,v-\epsilon)<0\) for all sufficiently small \(\epsilon>0\) in the original \(y\) coordinate. In contrast with the infinite-strip threshold, both cost and gain receive vertical-wall corrections; discarding the gain correction would be invalid.

## 3. Rational certificate and tail estimates

Use base parameters
\[
 a=2,\qquad d=9/10,\qquad v=1,\qquad \lambda=29/10.
\]
The [standalone exact certificate](../sims/rectangle_critical_agent142.py), Git blob 72a6a825e386ae42dca8be743e378b68d83b8db8, bounds (3) by
\[
 0<C<2.370830,\qquad G>2.685621.
\]
The certificate computes the first five summands with rational intervals only. For \(\pi\) it uses Machin's identity and alternating arctangent series; for cosh, the positive Taylor series through degree 80 with a geometric remainder; for sin, degree 79 with the Lagrange remainder and Lipschitz bound one for the argument interval. All decisions are rational.

For \(m\ge6\), \(a k_m>3.3m\), \(e^{3.3}>25\) by the first seven exponential terms, and \(\operatorname{sech}(a k_m)<2\,25^{-m}\). Hence \(|w_m|<4\,25^{-m}/(3m)\). The certificate checks \(2|A_0|+|B_0|L<14\) and \(k_m>1.5m\); each cost summand has modulus \(<14\,25^{-m}\), and each gain summand has modulus \(<9\,25^{-m}\) using \(\pi<22/7\). The total tail bounds are respectively \(14\) and \(9\) times \(25^{-6}/(1-1/25)\). Local execution of the exact source passed; the cosmetic decimal intervals were \(C\in[2.3708298297,2.3708299493]\), \(G\in[2.6856219966,2.6856220735]\), rounded outward here.

The implied rational sufficient critical ratio is
\[
 \frac{3\lambda}{8}(C/G)^2
 <\frac{3}{8}\frac{29}{10}\left(\frac{2370830}{2685621}\right)^2
 =K_{\rm cert}.
\]
The strict upper bound \(K_{\rm cert}<423751/500000\) is checked exactly. The CI test was submitted on the lease-scoped branch [cf1a460](https://github.com/FlareZ123/sniper/commit/cf1a460cd9784862ac064d2f3113faec6b3c6bf6), [push run 49448189212](https://github.com/FlareZ123/sniper/actions/runs/49448189212); it was queued at the first observation. Local exact arithmetic is established independently of the CI outcome. This script checks the numerical inequalities, not the analytic interpolation theorem.

## 4. Lattice density and actual occupancy

For any \(K>K_{\rm cert}\), choose \(1<v<2\) sufficiently close to 1 such that \(v^3 K_{\rm cert}<K\), and multiply the base \(a,d,\lambda\) by \(v\). Scaling in the Poisson equations gives \(C=v C_{\rm base}\) and \(G=G_{\rm base}\). Equivalently, \(U_D(vt)=v^2 U_{\rm base}(t)\), \(J_D(vt)=v J_{\rm base}(t)\).

As in A96, for each positive integer \(N\) let
\[
 R_N=(24N^2/(\lambda K))^{1/4},\quad \kappa_N=K R_N^3,\quad
 x_j=\frac{Nj}{\kappa_N R_N},\quad |x_j|<a,\quad \gcd(j,6)=1.
\]
Take \(A_N=\{(R_Nx_j,R_N x_j^2/\lambda)\}\). Since \(j^2\equiv1\bmod24\), these are on a translate of the reciprocal lattice: explicitly \((Nj/\kappa_N,j^2/(24\kappa_N))\), with common vertical offset \(1/(24\kappa_N)\). Translating all nodes by the negative of that offset gives the unshifted lattice, with the same observable by real Weyl covariance.

The two allowed residue classes modulo 6 yield normalized sampling density \(\rho=\sqrt{8K/(3\lambda)}\), since the underlying normalized parameter step is \(R_N^{-2}\sqrt{\lambda/(24K)}\). Thus \(|A_N|/R_N^2\to2a\rho\) and the uniform Riemann-sum hypothesis of (2) holds. The scaled strict certificate gives \(C<\rho G\). Choose a sufficiently small fixed \(\epsilon>0\) with \(1<v-\epsilon<2\) and \(F_D(i(v-\epsilon))<0\). Equations (1)–(2) give \(Q_{A_N}\ge1-e^{-b R_N^2}\), for some \(b>0\), uniformly on a small fixed complex rectangle about this target.

For \(t=x+iy\) in that rectangle the real label is \(R_N(x,(x^2-y^2)/\lambda)\), and its imaginary part is \(-R_N(y,2xy/\lambda)\). Shrink the rectangle to preserve strict proportional margins for both the longitudinal and full annular bounds \(R_N<|\eta|<2R_N\) and \(R_N<|(\eta,\xi)|<2R_N\). The real-label map is injective for \(y>0\) and has absolute Jacobian \(2R_N^2 y/\lambda\). Its image therefore has area \(\asymp_K R_N^2\). At every such spatial label there is an admissible frequency with projection norm tending uniformly to 1. Normalized coherent overlap has modulus \(e^{-|z-z'|^2/2}\); contraction of \(P_A\) after matching phases preserves a fixed positive projection norm throughout a sufficiently small fixed-radius label neighborhood. The annular margins permit that transverse perturbation while holding the selected longitudinal frequency fixed. Integrating the A130 positive spatial weight on the corresponding fixed spatial ball and the transverse frequency on a fixed interval gives a uniform positive lower bound before and after the cap at one. Integration over the spatial image yields the claimed \(I_{R_N,c}\gtrsim_{K,c}R_N^2\asymp_K|A_N|\). Direct frequency-supremum occupancy follows without the neighborhood integration.

## 5. Remaining mathematical issue

This is a finite-rectangle improvement of A96's sufficient obstruction, not a proof of necessity. Optimizing over other simply connected domains amounts to comparing the top-edge flux from the bulk source \(2+8|t|^2/\lambda^2\) and the line source \(2\pi\rho\delta_{\Im t=0}\). Shape optimization, a converse to bounded-domain zero interpolation, and the sharp critical ratio remain separate tasks; no finite numerical shape optimization establishes any of them. The original sharp Bernstein exponent remains open. Independent nonauthor review should reconstruct both Green/Poisson corrections, the exact tail, the congruence density and the shell bridge, not merely rerun the scalar script.
