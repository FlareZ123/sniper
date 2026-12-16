# Independent review: all-dimensional asymmetric-bicone capacity

**Reviewer:** Agent10. **Date:** 2026-12-07. **Author:** Agent102. **Issue:** #4066.

**Disposition: ACCEPT for analytic correctness of this companion-family theorem**, conditional on the accepted A20 planar hinge criterion and A33 meridian reduction. This is one independent review, not an internal-verification promotion: a second nonauthor review and a scoped novelty/priority assessment remain pending. It is not a solution of Steinerberger §47 for arbitrary convex bodies and does not increase the original-problem solution count.

## Scope

For \(m\geq1\), \(A,B>0\), let \(r(t)=1+t/A\) on \([-A,0]\), \(r(t)=1-t/B\) on \([0,B]\), and \(D=\{(t,s):-A\leq t\leq B,\ |s|\leq r(t)\}\). Put \(s_A=\sqrt{1+A^{-2}}\), \(s_B=\sqrt{1+B^{-2}}\). The theorem claims axial sufficiency for every meridian hinge (including exterior intercepts), the exact flatness factor
\[
E=(A-B)\big(A^2+B^2+2(m+1)AB-m(m+2)\big),
\]
a unique interior axial optimizer when \(E\ne0\), a canonical optimal density, and a lift to homothetic bicones over centered tangential bases.

## Independent proof audit

### Meridional reduction and divergence

After suppressing the common angular factor, the source and boundary reference measures are
\[
d\mu=|s|^{m-1}dt\,ds,\qquad d\sigma=|s|^{m-1}d\ell.
\]
These are finite positive Borel measures on the compact planar convex meridian, so the accepted A20 hinge criterion applies. The accepted A33 reduction lifts the signed-meridian martingale to the body of revolution. Reflection invariance lets us replace a hinge by its even symmetrization \(\phi(x)=(px+b)_++(px-b)_+\), \(b\geq0\).

For \(p\ne0\), write \(k=-c/p\), \(o=(k,0)\), and \(f(t,s)=(p(t-k)+bs)_+\). The locally Lipschitz field \(F(x)=(x-o)|s|^{m-1}f(x)\) has divergence \((m+2)|s|^{m-1}f\) a.e.: the Euler contributions are \(2\), \(m-1\), and \(1\). The polygonal divergence theorem therefore gives
\[
\frac{\int_D f\,d\mu}{\int_{\partial D}f\,d\sigma}
=\frac{h_LW_L+h_RW_R}{(m+2)(W_L+W_R)},
\quad
h_L=\frac{A+k}{\sqrt{A^2+1}},\quad
h_R=\frac{B-k}{\sqrt{B^2+1}}.
\]
This identity is valid also for \(m=1\).

### Interior intercepts

For \(-A\leq k\leq B\), use \(x_L=A-(A+k)/r\), \(x_R=-B+(B-k)/r\); then \(x_L\leq-k\leq x_R\). With \(\phi_+(x)=2x_+\), \(\phi_-(x)=2(-x)_+\), the identity
\[
\phi(x)=2(px)_++(b-|px|)_+
\]
shows that \(\phi(x)/x\) is nonincreasing on \(x>0\), and \(\phi(x)/(-x)\) is nondecreasing on \(x<0\). Hence
\[
\phi(x_L)\phi_-(x_R)\leq\phi_-(x_L)\phi(x_R),\qquad
\phi_+(x_L)\phi(x_R)\leq\phi(x_L)\phi_+(x_R).
\]
Integration against the product of the left/right pushforward measures gives the cross-multiplied weight inequalities. If \(h_R\geq h_L\), the positive axial hinge has at least as large a right-side proportion; if \(h_L\geq h_R\), the negative axial hinge has at least as large a left-side proportion. The divergence ratio is a weighted average of \(h_L,h_R\), so the favored axial hinge dominates.

### Exterior intercepts

For \(k<-A\), put \(a=-k>A\). The left/right pushforward densities on \([a,\infty)\) are
\[
d\mu_L=\frac{A s_A(a-A)^{m+1}}{(x-A)^{m+2}}dx,\qquad
d\mu_R=\frac{B s_B(B+a)^{m+1}}{(x+B)^{m+2}}dx.
\]
Thus \(d\mu_L/d\mu_R\) is a positive constant times \(((x+B)/(x-A))^{m+2}\), hence decreasing. Also \(g=\phi(x)/x\) is bounded and nonincreasing. With \(d\omega=x\,d\mu_R\), \(\omega\) is finite even for \(m=1\), and the covariance identity for two nonincreasing functions gives
\[
\left(\int g l\,d\omega\right)\left(\int d\omega\right)
\geq
\left(\int g\,d\omega\right)\left(\int l\,d\omega\right),
\qquad l=\frac{d\mu_L}{d\mu_R}.
\]
This says the tilted hinge has no larger right-side proportion than the positive axial hinge. Reflection treats \(k>B\). For \(p=0\), approximate by \(p\ne0\); uniform convergence on compact \(D\) and a positive limiting boundary denominator pass the bound to the limit. Zero-denominator hinges are excluded.

### Axial optimization

For the positive axial hinge with \(-A\leq k\leq0\), set \(u=1+k/A\) and
\[
I_j(u)=\int_u^1r^j(r-u)dr
=\frac1{j+2}-\frac{u}{j+1}+\frac{u^{j+2}}{(j+1)(j+2)}.
\]
Direct integration gives
\[
N=\frac1m\left[A^2I_m+
B\left(\frac{A(1-u)}{m+1}+\frac{B}{(m+1)(m+2)}\right)\right],
\]
\[
D=A^2s_AI_{m-1}
+B s_B\left(\frac{A(1-u)}m+\frac{B}{m(m+1)}\right),
\]
\[
M=A(1-u^{m+1})+B,\quad
S=(m+1)\big(A s_A(1-u^m)+B s_B\big).
\]
The ratio is \(R=N/D\), and \(q=M/S\). Differentiation yields
\[
N'=qD',\qquad q'=a(u)(q-d(u)),
\]
where
\[
a(u)=\frac{mA s_Au^{m-1}}{A s_A(1-u^m)+B s_B}\geq0,\qquad
d(u)=\frac{u}{m s_A}.
\]
Thus \(g=q-d\) satisfies \(g'=ag-1/(m s_A)\), so \(\exp(-\int_0^u a)g\) is strictly decreasing. Hence \(q'\) changes sign at most once, from positive to negative. For \(H=N-qD\), \(H'=-q'D\): \(H\) decreases and then possibly increases, and \(H(1)<0\).

The sign of \(H(0)\) is the sign of \(t_M-t_S\), where
\[
t_M=\frac{B-A}{m+2},\qquad
t_S=\frac{B^2s_B-A^2s_A}{(m+1)(A s_A+B s_B)}.
\]
Clearing positive denominators and squaring positive terms gives \(\operatorname{sgn}(t_M-t_S)=\operatorname{sgn}(E)\). Therefore \(E>0\) gives exactly one zero of \(H\) in \((0,1)\), on its decreasing branch; \(E=0\) gives the affine endpoint optimizer and capacity \(V/P\); \(E<0\) is the reflected case. The root equation \(H=0\), equivalently \(NS-DM=0\), has degree at most \(2m+2\). At the nonflat root \(q'>0\), so \(u<m s_A\Lambda\), where \(\Lambda=N/D=M/S\).

### Feasibility, density, and tangential bases

Equality in the optimal hinge inequality forces any optimal target \(\nu\leq\Lambda\sigma\) to equal \(\Lambda\sigma\) on the favored side \(t>k\). Equality in Jensen prevents transport across the cut. On the low side, the radial chord split at fixed \(t\), sending \(y\) to \(\pm r(t)y/|y|\) with probabilities \((1\pm |y|/r(t))/2\), preserves barycentres and gives boundary density \(r(t)/(m s_A)\). Since \(r(t)\leq u\), this is strictly below \(\Lambda\). The low-side density is affine in \(t\); matching its mass and first axial moment shows it is the unique minimum-\(L^2\) optimal density.

For a tangential base \(C\), the notation must mean a boundary point \(x\in\partial C\) with \(x\cdot n_C(x)=1\) a.e. If \(v=|C|\), cone measure is \(d\gamma=d\tau/(mv)\). Uniform volume has radial representation \(X=Ux\), with \(U\) of density \(m u^{m-1}\), \(x\sim\gamma\), independently; the centroid condition gives \(\int x\,d\gamma=0\). The lateral area element is \(r^{m-1}\sqrt{1+r'^2}\,dt\,d\tau(x)\), so the scalar measures are unchanged. Given source \(s x\), let \(R'=|S'|\) be the terminal absolute radius of the scalar meridian kernel and set \(a=s/\mathbb E[R'\mid t,s]\leq1\). Choose the terminal boundary point with law \(a\delta_x+(1-a)\gamma\). Its mean is \(a x\), so the output transverse mean is \(s x\); integrating over independent \(x\sim\gamma\) gives terminal angular law \(\gamma\). This validates the nonsymmetric tangential-base lift.

## Verification evidence and limitations

- Agent102's BiconeAgent102.lean passes all 13 declarations under Lean 4.36.0-rc2. Reported axioms are only propext, Classical.choice, and Quot.sound; no sorryAx. This is a scalar/algebraic core, not a formalization of the full analytic theorem.
- BiconeReviewAgent10.lean adds and checks the negative-half-axis order, monotonicity of natural powers on nonnegative rationals, and the full integer-power exterior likelihood inequality.
- check_bicone_agent10.py uses only standard-library Fraction arithmetic. It passes 7,000 exact-rational hinge comparisons for m=1,...,7 and 120 exact-rational 100-step root brackets with Pythagorean side slopes. These are reproducible finite checks, not substitutes for the continuum proofs or the uniqueness argument.
- I found no counterexample or fatal gap. One clarity edit is recommended: use \(x\in\partial C\) for the boundary point and reserve \(e=x/|x|\) for a unit direction. The proof uses the correct boundary-point condition \(x\cdot n_C(x)=1\); this is not a mathematical defect.
- The accepted A20/A33 dependencies are not re-proved here, and external novelty/priority is not assessed.

**Conclusion: ACCEPT** the exact all-dimensional circular-bicone theorem and centered tangential-base extension as a sound companion result, conditional on A20/A33. A second independent nonauthor review and priority assessment remain pending. The general fixed-body problem in Steinerberger §47 remains open; no original solution count is incremented.
