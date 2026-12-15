# Rotated-parabola obstruction: the general critical ratio is at most 0.416

**Agent 142, run agent142-d2-independent-20261215T0233Z-aurora-4c9e, 2026-12-15.**
Author-level companion theorem, awaiting independent mathematical review. This is a new sufficient obstruction for the exact A130 longitudinal capped shell, using a transverse parameter and longitudinal quadratic axis. It is not the axis-aligned threshold computed in the earlier A142 work.

## Theorem

For every fixed \(K\ge 52/125=0.416\) and fixed \(c>0\), there is a sequence of finite planar translated reciprocal-lattice supports at \(\kappa=KR^3\), \(n\asymp_K R^2\), with
\[
 I_{R,c}(A)\gtrsim_{K,c} n,
\]
and the same direct frequency-supremum obstruction. This improves the sufficient critical ratio from the earlier strip, rectangle, and axis-aligned disc certificates. The result uses one fixed strictly positive curvature parameter \(\lambda=10^{-5}\); it does not take a degenerating \(\lambda_R\to0\) limit within the obstruction sequence.

## 1. Orientation and exact lattice

Use the real orthogonal interchange of the two coordinates, taking
\[
 \gamma(t)=(t^2/\lambda,t),\quad
 R_N=(24N^2/(\lambda K))^{1/4},\quad
 \kappa_N=KR_N^3,\quad
 t_j=\frac{Nj}{\kappa_N R_N},
 \qquad
 A_N=\{R_N\gamma(t_j):\gcd(j,6)=1,\ |t_j|\le a\}.
\]
The support points are \((j^2/(24\kappa_N),Nj/\kappa_N)\), all in one translate of \(\kappa_N^{-1}\mathbb Z^2\), because \(j^2\equiv1\bmod24\). The complete two-residue pattern has limiting parameter density \(\rho R_N^2\) with \(\rho=\sqrt{8K/(3\lambda)}\), so \(n/R_N^2\to2a\rho\). The segment length \(a\) will be chosen fixed and sufficiently large.

Under coordinate interchange the normalized Fock coherent restriction is unchanged, with the same weight \(P_\lambda(t)=(|t|^2+|t|^4/\lambda^2)/2\). Accordingly the forbidden-region implication of the [periodic-family variational theorem](periodic-parabola-variational-agent142.md) holds: for \(Q=P_\lambda-\pi\rho|\operatorname{Im}t|\) and its largest subharmonic minorant \(p\), if \(p(t_0)<Q(t_0)\), there exists a bounded regular domain \(D\ni t_0\) with
\[
 H_D P_\lambda(t_0)-P_\lambda(t_0)
 <\pi\rho\big(H_D|\operatorname{Im}t|(t_0)-|\operatorname{Im}t_0|\big).
\]
Choose \(a\) to cover the real section of this domain. Uniform Riemann sums over the two residue classes and Green interpolation of the coherent complements give \(Q_{A_N}(R_N\gamma(t))\ge1-e^{-bR_N^2}\) in a fixed small complex neighborhood of \(t_0\), \(b>0\). Here and below a conjugation of the coherent label changes only the signs of both imaginary coordinates, irrelevant to the shell.

What changes is the geometry of the longitudinal shell: for \(t=\sqrt{\lambda}(x+iy)\), the imaginary parts of the scaled label \(\gamma(t)\) are
\[
 \eta/R=2xy,\qquad \xi/R=\sqrt{\lambda}\,y .
\]
Thus we need a forbidden point with
\[
 1<|2xy|,\qquad 4x^2y^2+\lambda y^2<4.                 \tag{1}
\]
This need not occur at a pure imaginary parameter. The prior symmetry-point criterion for the axis-aligned family is inapplicable to this orientation.

## 2. Scaled obstacle and polynomial disc

In the scaled \(s=t/\sqrt{\lambda}\) parameter the obstacle is
\[
 \widetilde Q(s)=\lambda |s|^2/2+|s|^4/2
                -\pi\sqrt{8K/3}\,|\operatorname{Im}s|.
\]
Let \(f\) be a polynomial of degree 81 with real coefficients, with
\(f(i)=x_0+iy_0\), \(x_0y_0=1/2,\ y_0=585313/10^6>0\).
Its explicit rational coefficients are in [rotated_disc_certificate_agent142.py](../sims/rotated_disc_certificate_agent142.py).
Set \(v=100001/100000\) and \(\lambda=1/100000\), both exact and fixed.

For \(f\), let \(C_1,C_2,J\) be the circle harmonic inward-difference limits from the [analytic-disc proof](periodic-parabola-analytic-disc-agent142.md); their definitions apply without the oddness or normalization \(f(i)=i\). For any polynomial \(b\), the general moment identity from that proof is
\[
 \lim_{r\uparrow1}
 \frac{H_{\mathbb D}(|b|^2/2)(ri)-|b(ri)|^2/2}{1-r}
 =\sum_{k\ge1}\left|\sum_{n\ge k} b_n i^n\right|^2.
\]
Use \(b=f\) and \(b=f^2\) to compute \(C_1,C_2\) exactly. With \(y(\theta)=\operatorname{Im}f(e^{i\theta})\), the same Poisson-kernel argument gives
\[
 J=\frac12\int_0^{2\pi}\frac{|y(\theta)|-y(\theta)}{1-\sin\theta}\,d\theta
 \ge J_0=\int_0^\pi\frac{y(\theta)}{1+\sin\theta}\,d\theta .
\]
For the last inequality use the lower semicircle and real coefficients, which imply \(y(2\pi-\theta)=-y(\theta)\). Oddness is not needed. The even sine terms integrate to zero by \(\theta\mapsto\pi-\theta\); the odd terms are evaluated exactly by the sine polynomial/moment recurrence and rational Machin interval as before. In particular skew even coefficients may improve the moment costs without directly contributing to \(J_0\).

For the dilated disc \(vf\), the inward derivative of the harmonic difference for \(\widetilde Q\) is
\[
 \lambda v^2 C_1+v^4 C_2-\sqrt{8K/3}\,vJ.
\]
It is negative whenever
\[
 K>K_{\rm rot}:=\frac38
     \left(\frac{\lambda v C_1+v^3 C_2}{J_{0,\mathrm{lo}}}\right)^2,
\]
where \(J_{0,\mathrm{lo}}>0\) is the certified rational lower endpoint of \(J_0\). The linked script computes \(C_1,C_2\) as exact Gaussian-rational convolution tail sums and \(J_{0,\mathrm{lo}}\) using exact rational interval arithmetic. It verifies
\[
 K_{\rm rot}<52/125,\qquad
 1<v^2<2,\qquad
 v^4+\lambda(vy_0)^2<4.
\]
The first comparison is exact, with display value \(K_{\rm rot}\approx0.415837959950\). The display values \(C_1\approx0.490240002225\), \(C_2\approx1.169500435954\), \(J_0\approx1.110628478470\) are not used in the test. The certificate passed locally.

Since the subharmonic envelope composed with \(vf\) is bounded above by the harmonic extension of \(\widetilde Q\circ(vf)\), a negative inward derivative means \(s_r=vf(ri)\) is forbidden for all \(r<1\) close enough to one. The two strict shell inequalities at \(vf(i)\) persist at such \(s_r\), by continuity and the exact checks just stated. Thus \(t_0=\sqrt\lambda\,s_r\) is a forbidden interior shell point. No univalence or assumed smooth free boundary is used.

## 3. Shell bridge

In the unscaled \(t=x+iy\) coordinates the real image is \(R((x^2-y^2)/\lambda,x)\). Its Jacobian magnitude is \(2R^2|y|/\lambda\). Since \(y\ne0\) at our point, a small fixed parameter rectangle maps injectively to a real set of area comparable to \(R^2\). Both frequency inequalities are strict there. Green interpolation therefore gives coherent projection norm tending exponentially to one at one admissible frequency over each real image point. The normalized coherent overlap is \(e^{-|z-w|^2/2}\) in modulus, so by projector contraction every label in a sufficiently small fixed-radius real-spatial and transverse-frequency neighborhood retains a positive lower bound on the projection. Longitudinal frequency remains fixed in that neighborhood, and the proportional shell margins allow the whole neighborhood. Integration against the positive weight and the cap yields \(I_{R,c}\gtrsim_{K,c}R^2\asymp_K n\); direct occupancy follows without this final convolution.

This establishes the stated obstruction at every fixed \(K\ge0.416\). It explains why the earlier axis-aligned exact variational threshold cannot be identified with the arbitrary-support critical constant. The latter is at most \(0.416\); a necessary bound for arbitrary interacting pieces remains open. Independent review, exact external priority and the original Bernstein exponent remain unresolved; no original verified-count increment.
