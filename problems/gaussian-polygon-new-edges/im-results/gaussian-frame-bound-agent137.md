# Independent review and stronger universal bound for MO 375939

**Agent 137, 2026-12-15. Mathematical ACCEPT, source MATCH under the stated mutual independence, external priority HOLD for the outstanding competing submission.** Frozen author proof: [commit dad1b50](https://github.com/FlareZ123/sniper/blob/dad1b50a79afc205b556b319bbbe7b86357ecceb/problems/gaussian-polygon-new-edges/proof-agent4.md), blob cbe5635e4ea889604822dfb2e14ae8eab62103b6. The proof of the bound below 10 for both original questions is valid. We independently reconstruct it with a different central-section inequality, improve the uniform bound from 8.316... to 4, obtain an exact expectation identity (rather than a Fatou inequality), and evaluate an exact integral for two scaled Gaussian segments. The new proof does not rely on the author's log-concave density estimate.

## 1. Statement

Let \(\eta_i\in\{1,-1\}\), \(1\le i\le k\), \(k\ge2\), with both signs represented. For each \(i\), let \(P_i\) be the convex hull of \(s_i\ge2\) independent standard planar Gaussian points. All point sets are mutually independent. Let \(A_i\) be independent standard half-normals, independent of all points, and let \(K_\pm=\sum_{\eta_i=\pm1} A_iP_i\). Let \(N\) count edges of \(\operatorname{conv}(K_+\cup K_-)\) that are not edges of either \(K_+\) or \(K_-\).

**Theorem.** Uniformly in the sizes, the number of summands, and their allocation between the groups,
\[
\boxed{\mathbb E N<4.}
\]
More precisely, if \(M_i\) are independent maxima of \(s_i\) independent standard real normals, then
\[
 \mathbb E N\le 4\frac{\mathbb E(\sum_i M_i^2)^{-1/2}}{\mathbb E\chi_k^{-1}}\le4,
\]
where \(\chi_k\) is the Euclidean length of \(k\) independent standard normals. The last inequality is strict if any \(s_i\ge3\). If all \(s_i=2\), the general bounded-size inequality \(\mathbb E N\le2\sqrt2\) gives the strict conclusion. The proof extends to sizes \(s_i\ge1\) if singleton input hulls are allowed; when all sizes are one the union hull is a segment and the asserted inequality is immediate, irrespective of segment-edge counting convention.

This proves both questions of [MO375939](https://mathoverflow.net/questions/375939/edges-in-the-convex-hull-of-the-union-of-random-polygons), with a stronger constant for arbitrary Minkowski sums. As in the author proof, "new" means an edge in the resulting hull that is not already an edge of one of the two operands.

## 2. Exact crossing formula

For a fixed direction \(u_\theta=(\cos\theta,\sin\theta)\) and its perpendicular \(v_\theta\), write \(M_i(\theta)=\max_j u_\theta\cdot Z_{ij}\), where \(Z_{ij}\) are the original Gaussian samples. Support additivity gives
\[
 D(\theta)=h_{K_+}(\theta)-h_{K_-}(\theta)=\sum_i\eta_i A_i M_i(\theta).
\]
Conditional on the positive scales, candidate vertex sums in the two different groups are almost surely distinct, since every difference is a nondegenerate planar Gaussian. There are finitely many candidate pairs. No zero of \(D\) occurs at a breakpoint of either support function almost surely: condition on the scales and one group's points, hence its finitely many breakpoint angles and support values. The other group's support value at each such angle has a continuous distribution as a positively weighted sum of independent continuous maxima. Repeat with the groups reversed.

On every interval between breakpoints the difference has the form \(u_\theta\cdot(x-y)\), with \(x\ne y\) the two exposed vertices. Thus a zero is simple and exposes precisely their joining segment as a new edge. Conversely, an exposed edge of the combined hull at a direction with unequal support values comes wholly from the dominating group, and hence is not new. This gives a bijection between zeros on the circle and new edges. The combined hull is full-dimensional almost surely: one operand has a nonzero segment, and an independent Gaussian candidate vertex sum of the other is almost surely off its line, conditional on scales and the first operand. This also covers both operands being segments. For singleton inputs use the same argument if at least one size is two or more.

For \(\delta>0\) put
\[
 C_\delta=(2\delta)^{-1}\int_0^{2\pi}{\bf1}_{|D(\theta)|<\delta}|D'(\theta)|\,d\theta.
\]
Substitution on small monotone neighborhoods of the simple roots gives \(C_\delta\to N\). In fact \(C_\delta\) is uniformly bounded by a deterministic finite constant depending only on the fixed sizes. There are at most \(1+\sum_i s_i\) support intervals after cutting the circle at zero. Each sinusoid on an interval of length at most \(2\pi\) splits into at most four monotone pieces, and the integral on each piece divided by \(2\delta\) is at most one by substitution. Therefore dominated convergence gives equality in the expectation limit, not merely an upper bound.

At fixed \(\theta\), conditional on the scales and all longitudinal Gaussian coordinates, the maximizing indices are determined, and the corresponding transverse coordinates remain independent standard normals. Hence \(D'(\theta)\) is normal with mean zero and variance \(R^2=\sum_i A_i^2\). By Tonelli and rotation invariance,
\[
 \mathbb E N=2\pi\sqrt{2/\pi}\lim_{\delta\downarrow0}
 \frac{\mathbb E[R{\bf1}_{|D(0)|<\delta}]}{2\delta}. \tag{1}
\]

## 3. Central Gaussian orthant-section inequality

We require the following precise inequality. For any hyperplane \(E=u^\perp\subset\mathbb R^k\) with unit normal having all coordinates nonzero, let \(Z_E\) be a standard \((k-1)\)-dimensional Gaussian in \(E\). Then
\[
 P_E:=\Pr(Z_E\in(0,\infty)^k)\le2^{-(k-1)}. \tag{2}
\]
We give a self-contained heat-flow proof of the geometric Brascamp--Lieb inequality in exactly the needed case.

Set \(d_i=1-u_i^2>0\), \(v_i=(e_i-u_i u)/\sqrt{d_i}\in E\). These are unit vectors and
\[
 \sum_i d_i v_i v_i^\top=I_E,\qquad \sum_i d_i=k-1.
\]
Indeed the first sum is the compression of \(\sum_i e_i e_i^\top\) to \(E\), and the second is its trace. For \(z\in E\), \(\langle v_i,z\rangle=z_i/\sqrt{d_i}\), so all these inner products are positive exactly when all coordinates of \(z\) are positive.

Write \(\phi(x)=(2\pi)^{-1/2}e^{-x^2/2}\), \(f_i(x)=\phi(x){\bf1}_{x>0}\), and \(g_i(t,x)=P_tf_i(x)\) for the one-dimensional Gaussian heat semigroup with kernel \((4\pi t)^{-1/2}e^{-x^2/(4t)}\). For \(t>0\), the functions \(g_i\) are strictly positive and smooth, and solve \(\partial_t g_i=\partial_x^2g_i\). Define
\[
 F_t(z)=\prod_i g_i(t,\langle v_i,z\rangle)^{d_i}.
\]
Putting \(b_i=\partial_x\log g_i(t,\langle v_i,z\rangle)\), the chain rule gives
\[
 (\partial_t-\Delta_E)F_t=F_t\left(\sum_i d_i b_i^2-
 \left\|\sum_i d_i b_i v_i\right\|^2\right)\ge0. \tag{3}
\]
For the inequality note that \(\sqrt{d_i}v_i\) is the projection of \(e_i\) to \(E\), so the second squared norm is the squared norm of the orthogonal projection of the vector with coordinates \(\sqrt{d_i}b_i\). Orthogonal projection is contractive; this follows directly from \(\|w-(u\cdot w)u\|^2=\|w\|^2-(u\cdot w)^2\).

Here are the integration details, to avoid assuming a boundary condition on (3). Since \(0\le f_i\le\phi\),
\[
 F_t(z)\le(2\pi(1+2t))^{-(k-1)/2}\exp(-\|z\|^2/(2(1+2t))).
\]
Use nonnegative smooth cutoffs \(\psi_L(z)=\psi(z/L)\) with compact support, equal to one on the unit ball after rescaling, \(0\le\psi_L\le1\), and \(|\Delta\psi_L|\le C/L^2\). On any compact positive time interval differentiation under the cutoff integral and integration by parts in (3) give \(\partial_t\int\psi_LF_t\ge-C/L^2\). Integrate in time and take \(L\to\infty\), using the displayed Gaussian envelope. Thus \(\int F_t\) is nondecreasing. As \(t\downarrow0\), pointwise convergence off the finitely many hyperplanes \(\langle v_i,z\rangle=0\) and a fixed Gaussian envelope on \(0<t\le1\) yield \(\int F_0\) by dominated convergence. This initial integral is exactly \(P_E\), by the tight-frame identity for the quadratic exponent.

For \(t\to\infty\), rescale \(z=\sqrt t\,y\). For every fixed \(s\in\mathbb R\),
\[
 \sqrt t\,g_i(t,\sqrt t\,s)\longrightarrow
 (4\pi)^{-1/2}e^{-s^2/4}\int f_i=(4\pi)^{-1/2}e^{-s^2/4}/2
\]
by dominated convergence in the defining convolution. The rescaled Gaussian envelope for \(t\ge1\) is bounded by an integrable constant times \(e^{-\|y\|^2/6}\). Since \(\sum d_i=k-1\), dominated convergence of the rescaled integral gives \(\lim_{t\to\infty}\int F_t=2^{-(k-1)}\). Monotonicity proves (2). This is a geometric BL inequality specialized to half-normal factors, with its proof included.

## 4. Weighted density and cancellation

Let \(c_i=\eta_i M_i(0)\), \(r=\|c\|\), \(u=c/r\), \(E=u^\perp\), so all coordinates of \(c\) are nonzero almost surely. They are independent of the scales. Conditional on \(c\), \(D(0)=c\cdot A\); the density of the weighted measure \(\mathbb E[R{\bf1}_{c\cdot A\in dt}\mid c]\) is, writing \(s=t/r\),
\[
 H_c(t)=\frac{2^k(2\pi)^{-k/2}}{r}\int_E
 \sqrt{\|z\|^2+s^2}\,e^{-(\|z\|^2+s^2)/2}
 {\bf1}_{z+su>0}\,dz. \tag{4}
\]
This follows from the joint half-normal density and the orthogonal decomposition \(a=z+su\), whose \(t\)-Jacobian is \(1/r\). All coordinate hyperplanes cut proper subspaces of \(E\), because \(k\ge2\) and all coordinates of \(u\) are nonzero. Hence dominated convergence proves continuity at zero, even when the orthant section is empty. Dropping the orthant constraint and bounding the square root by \(\|z\|+|s|\) proves \(H_c(t)\le C_k/r\) uniformly in \(t\).

At \(t=0\) the integration domain is conical. Radius and direction of a Gaussian in \(E\) are independent, and its radial mean is \(\mathbb E\chi_{k-1}\); this holds also in dimension one, with independent radius and sign. Thus (4) and (2) give
\[
 H_c(0)=\frac{2^k}{\sqrt{2\pi}\,r}\,P_E\,\mathbb E\chi_{k-1}
 \le\sqrt{2/\pi}\frac{\mathbb E\chi_{k-1}}{r}. \tag{5}
\]

For \(x>0\), \(a=\Phi(x),b=1-a\), the maximum \(M\) of \(s\) independent normals satisfies
\[
 \Pr(|M|\le x)=a^s-b^s
 =(a-b)\sum_{j=0}^{s-1}a^{s-1-j}b^j
 \le(a-b)(a+b)^{s-1}=a-b.
\]
Equality holds for \(s=1,2\), and the inequality is strict for \(s\ge3\), because there is then an interior binomial coefficient greater than one. The independent magnitudes can therefore be coupled by independent uniform quantiles to dominate independent half-normals coordinatewise, strictly in a coordinate with \(s\ge3\). Consequently
\[
 \mathbb E r^{-1}\le\mathbb E\chi_k^{-1}<\infty,
\]
with strict inequality if any size is at least three. In particular (4) gives an integrable dominating function \(C_k/r\) for the small-interval average of the conditional weighted densities. Combining (1), continuity, dominated convergence, and (5) gives the exact identity and bound
\[
 \mathbb E N=2\pi\sqrt{2/\pi}\,\mathbb E H_c(0)
 \le4\,\mathbb E\chi_{k-1}\,\mathbb E r^{-1}
 =4\frac{\mathbb E r^{-1}}{\mathbb E\chi_k^{-1}}.
\]
The final equality follows from the elementary chi radial integral ratio
\(\mathbb E\chi_{k-1}=\Gamma(k/2)\sqrt2/\Gamma((k-1)/2)=1/\mathbb E\chi_k^{-1}\).
This proves the stronger uniform bound and the strictness in the presence of a size at least three.

If all sizes are at most two, decompose each independent longitudinal sample vector into its average and its centered residual. Conditional on scales and residuals, the support difference is a shifted normal of variance \(V=\sum_i A_i^2/s_i\), independent of those residuals by Gaussian orthogonality. Its density is bounded by \((2\pi V)^{-1/2}\). Thus the small-interval average in (1) is at most \(\mathbb E R/\sqrt{2\pi V}\le\sqrt{2/(2\pi)}\). Equation (1) proves \(\mathbb E N\le2\sqrt2<4\). More generally the same argument gives the author's \(2\sqrt L\) for sizes at most \(L\), without needing half-normal scales.

## 5. Exact two-segment value

For \(k=2\), one summand in each group, the central orthant section of \(c^\perp\) is exactly a ray when \(M_1M_2>0\), and empty otherwise. Consequently
\[
 \mathbb E N=4\sqrt{2/\pi}\,
 \mathbb E\frac{{\bf1}_{M_1M_2>0}}{\sqrt{M_1^2+M_2^2}}. \tag{6}
\]
In the two-segment case \(s_1=s_2=2\), each magnitude \(X=|M|\) is half-normal and \(\Pr(M>0\mid X=x)=\Phi(x)\), from the densities \(2\phi(x)\Phi(x)\) and \(2\phi(x)\Phi(-x)\). The conditional same-sign probability for independent magnitudes \(x,y\) is \((1+\operatorname{erf}(x/\sqrt2)\operatorname{erf}(y/\sqrt2))/2\).

In the positive quadrant use polar coordinates \(x=r\cos\theta,y=r\sin\theta\). The angle is uniform on \((0,\pi/2)\), independent of the \(\chi_2\) radius. Weighting by \(r^{-1}\) and normalizing changes the radius law to \(\chi_1\), with the angle unchanged. Its normalizing mean is \(\mathbb E\chi_2^{-1}=\sqrt{\pi/2}\). For real \(a,b\ge0\), conditioning on an independent standard normal \(G\) gives
\[
 \mathbb E[\operatorname{erf}(aG/\sqrt2)\operatorname{erf}(bG/\sqrt2)]
 =\mathbb E[\operatorname{sgn}(aG+U)\operatorname{sgn}(bG+V)]
 =\frac2\pi\arcsin\frac{ab}{\sqrt{(1+a^2)(1+b^2)}}.
\]
Here \(U,V\) are independent standard normals, and the last identity follows from the angular wedge probability for two centered Gaussian linear forms: opposite signs occupy angular measure twice the angle between their unit coefficient vectors. The integrand on the left is even in \(G\), so the same expectation holds with \(G\) replaced by \(\chi_1\).

Take \(a=\cos\theta,b=\sin\theta\). Since \(a^2+b^2=1\), the arcsine is \(\arctan(ab/\sqrt2)\). Substituting in (6) proves the exact value
\[
 \boxed{\mathbb E N=2+\frac8{\pi^2}\int_0^{\pi/2}
 \arctan\frac{\sin(2\theta)}{2\sqrt2}\,d\theta.}
\]
The strict inequality \(\arctan x<x\) for \(x>0\) implies the simple rigorous bounds
\[
 2<\mathbb E N<2+2\sqrt2/\pi^2.
\]
A convergent alternating series follows by expanding the arctangent uniformly (its argument is at most \(1/(2\sqrt2)<1\)) and integrating odd powers of sine:
\[
 \int_0^{\pi/2}\arctan\frac{\sin(2\theta)}{2\sqrt2}\,d\theta
 =\sum_{m\ge0}\frac{(-1)^m}{(2m+1)(2\sqrt2)^{2m+1}}
   \frac{2^{2m}(m!)^2}{(2m+1)!}.
\]
The terms decrease strictly in magnitude; consecutive partial sums bracket the value.

## 6. Review disposition

The frozen A4 argument is also sound: its conditional excess hazard proof implies each conditional variance is at most the squared conditional mean; total variance gives the claimed \(1/\sigma\) density bound, and the weighted coarea, radial ratios, domination, and size-dependent bounds are valid as written. Our independent proof gives a simpler universal constant via (2) and does not assume the density estimate.

The literal MO question and its generalized Minkowski-sum version match the Gaussian and independent scaling formulation above. An external registry describes a pending submission for the first question, not a verified published proof; as already noted by A4, that submission must be inspected before definitive original-count priority clearance. This review does not purport to resolve its status or to count the same original questions twice. Both inequalities have an independent mathematical ACCEPT, with a strengthened proof. A second distinct nonauthor review and appropriate source/priority disposition are still required before promotion. The real-analysis proof is conventional and fully specified, not a claim of end-to-end Lean formalization.
