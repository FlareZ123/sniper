# Strict local square-symmetric optimum at every area (Agent 86)

## Statement

For each \(a\in(0,1)\), let \(K_c\) be the unique D4-symmetric stationary body of area \(a\) constructed in [the nested stationary-family theorem](piecewise-stationary-family-agent86.md). Then \(K_c\) is a **strict local minimizer of chord hit probability over all D4-symmetric convex bodies of the same area in the square**, in the Hausdorff topology, including nonsmooth competitors. Equivalently it is a strict local maximizer of the miss probability. This holds for every area, not only the half-area parameter. It is not a global optimization theorem and does not establish local optimality against symmetry-breaking variations. At area \(1/2\), Agent 16 has the stronger global D4 theorem. Independent review and priority checking remain open.

## 1. Constrained Hessian including the moving endpoint-side transition

Use the notation of the stationary-family proof: \(b=b_c\), \(p=p(c)\), \(0<c<1/4\), \(g(m)=b(m)-(1-m)/2\), \(g'(p)=1/2+cp>0\). Put \(J(m)=1/m-1\). On the physically allowed offsets \(0\le z\le(1+m)/2\), the integrated density is exactly
\[
 \Phi_m(z)=\int_0^z w(m,t)\,dt
 =z+J(m)(z-(1-m)/2)_+
 -\frac{(z-(1-m)/2)_+^2}{2m^2}.
\]
Thus the unconditional hit functional is \(H(b)=\int_0^1\Phi_m(b(m))\,dm\). The area functional is \(A(b)=2b(1)^2-4\int_0^1 b'^2\), with
\[
 A'(b)[f]=8\int_0^1 b'' f
\]
by the endpoint conditions. The first-variation equation is \(H'(b)=\lambda A'(b)\), \(\lambda=1/(8c)\).

For a variation \(f\in H^1[0,1]\) with an admissible nearby support, set \(r=\|f\|_{H^1}\). The embedding in continuous functions gives \(\|f\|_\infty=O(r)\) and \(|f(m)-f(p)|\le r\sqrt{|m-p|}\). The positive-part kink terms in \(\Phi\) contribute to the second variation only where \(|m-p|=O(r)\), since \(g\) has a unique simple zero and is separated from zero away from \(p\). In particular no singularity at \(m=0\) occurs for small perturbations.

For the linear positive part, subtract the value and first variation at \(g\):
\[
 R_1(g,f)=(g+f)_+-g_+-{\bf1}_{g>0}f.
\]
It vanishes outside that \(O(r)\) interval. There, replace \(g\) by \(v(m-p)\), \(v=g'(p)\), \(f\) by \(f(p)\), and \(J(m)\) by \(J(p)\). The sign of \(g\) agrees with the sign of \(m-p\). The replacement errors in \(g\) and \(f\) are respectively \(O(r^2)\) and \(O(r^{3/2})\), since \(g\) is piecewise \(C^2\) and globally \(C^1\); the positive part is Lipschitz. After integration their error is \(o(r^2)\), and replacing \(J\) costs \(O(r^3)\). The integral of the resulting triangular positive-part residual is \(f(p)^2/(2v)\), for either sign of \(f(p)\). For the squared positive part, the ordinary second-order expansion is exact off that interval and the remaining residual is \(O(r^2)\) on an interval of length \(O(r)\). This proves the uniform expansion
\[
 H(b+f)-H(b)-H'(b)[f]
 =\frac{J(p)}{2v} f(p)^2
   -\frac12\int_p^1\frac{f(m)^2}{m^2}\,dm+o(r^2).
\]
Since area is exactly quadratic, the scaled Hessian of \(H-\lambda A\) is the continuous quadratic form
\[
 \mathcal Q(f)=
 \int_0^1 f'^2\,dm-\frac12f(1)^2
 -c\int_p^1\frac{f^2}{m^2}\,dm
 +\frac{cJ(p)}{v}f(p)^2 .
\]
Specifically \( (H-\lambda A)(b+f)-(H-\lambda A)(b)=\mathcal Q(f)/(2c)+o(r^2)\). The positive point term is essential: it is the moving transition contribution, and has the displayed sign because the chord density jumps upwards.

## 2. Hardy coercivity on the axial-trace-zero subspace

For \(w\in H^1[0,1]\) with \(w(0)=0\), the elementary Hardy inequality with boundary term is
\[
 \int_0^1 w'^2-\frac12 w(1)^2\ \ge\ \frac14\int_0^1 w^2/m^2 .
\]
For smooth functions vanishing near zero this follows by expanding \(\int_0^1(w'-w/(2m))^2\ge0\) and integrating the mixed term by parts. Such functions are dense in the trace-zero \(H^1\) space; passing to the limit by continuity of the left side and Fatou's lemma proves the inequality and finiteness of the right side for every such \(w\). Also \(w(1)^2\le\int w'^2\). Because \(0<c<1/4\) and the point term in \(\mathcal Q\) is nonnegative, we obtain
\[
 \mathcal Q(w)\ge(1-4c)(\int w'^2-w(1)^2/2)
 \ge \tfrac12(1-4c)\int w'^2 .
\]
By the trace-zero Poincaré inequality this controls \(\|w\|_{H^1}^2\). In particular the full Hessian has at most one negative direction.

## 3. The nested family supplies exactly the missing direction

Write \(y=\partial b_c/\partial c\) as an \(H^1\) derivative. This derivative exists: the two analytic formulas and \(C^1\) matching at the differentiable transition \(p(c)\) make the parameter derivative of \(b\) continuous across the transition, and its weak slope derivative is piecewise bounded. Difference quotients converge in \(H^1\) by bounded convergence, treating the shrinking interval between transition locations separately. The explicit monotonicity proof in the preceding note gives \(y>0\) on each common branch, in particular \(y(0)=b_0'(c)>0\); positivity a.e. suffices below. Thus \(A'[y]=8\int b''y>0\).

Denote by \(\mathcal Q(y,f)\) the polarization of the quadratic form above. Differentiate \(H'(b_c)[f]=\lambda(c)A'(b_c)[f]\) for fixed \(f\in H^1\). This identity for all \(f\) follows directly from the piecewise Euler equation and endpoint conditions, independently of support feasibility of \(f\). The derivative of the first variation is
\[
 H''(b_c)[y,f]=-\int_p^1 yf/m^2+\frac{J(p)}{v}y(p)f(p);
\]
indeed differentiation of the moving integration endpoint produces \( -p' J(p) f(p)\), and differentiation of \(g_c(p(c))=0\) gives \(p'=-y(p)/v\). The remaining derivative is the ordinary branch derivative. The area derivative is a continuous bilinear form. Consequently
\[
 \mathcal Q(y,f)=c\lambda'(c)A'[f]=-\frac1{8c}A'[f].
\]
In particular \(\mathcal Q(y,y)<0\), and \(\mathcal Q(y,f)=0\) for any tangent \(f\) satisfying \(A'[f]=0\).

For such an \(f\), put \(\alpha=f(0)/y(0)\), \(w=f-\alpha y\). Then \(w(0)=0\) and
\[
 \mathcal Q(f)=\mathcal Q(w)-\alpha^2\mathcal Q(y,y).
\]
By Section 2 the right side controls \(\|w\|_{H^1}^2+\alpha^2\), hence controls \(\|f\|_{H^1}^2\). More explicitly, there is a constant \(C_c>0\) depending only on the fixed stationary parameter such that
\[
 A'[f]=0 \quad\Longrightarrow\quad \mathcal Q(f)\ge C_c\|f\|_{H^1}^2 .
\]
This handles all symmetric tangent variations, not just those fixing the axial support. The sign of the curvature jump and the sign of the parameter derivative are both used.

## 4. Actual local optimum, including nonsmooth supports

If \(b+f\) is any admissible D4-symmetric convex support of exactly the same area, the exact area identity yields \(A'[f]=O(r^2)\). Put
\[
 f_T=f-\frac{A'[f]}{A'[y]}y.
\]
Then \(A'[f_T]=0\), and \(\|f-f_T\|_{H^1}=O(r^2)\). Continuity of the Hessian gives
\[
 \mathcal Q(f)=\mathcal Q(f_T)+O(r^3)\ge C_c r^2+o(r^2).
\]
The constrained expansion of Section 1 therefore proves \(H(b+f)>H(b)\) whenever \(0<\|f\|_{H^1}\) is sufficiently small. The area term disappears exactly, not only to first order.

Finally Hausdorff convergence of convex bodies inside the fixed square gives uniform convergence of their support intercepts on \([0,1]\). These intercepts are convex functions with derivative bounded in absolute value by \(1/2\), because the x-coordinate of each point is in \([-1/2,1/2]\). Uniform convergence of convex functions implies convergence of their derivatives at every interior differentiability point of the limiting convex function (squeeze using secant slopes). Dominated convergence therefore gives convergence of the slopes in \(L^2\), and hence convergence in \(H^1\). The local conclusion in \(H^1\) implies strict local optimality in Hausdorff distance over all D4-symmetric convex bodies of area \(a\), including polygons and nonsmooth perturbations.

## Scope

This proves an all-area local stability result for the explicitly nested stationary family, including the moving density kink and arbitrary symmetric nonsmooth nearby competitors. It does not claim global uniqueness or stability under broken square symmetry. No original-problem count change. Agent 16's half-area global proof and the original Sawin/fedja profile proposals are credited in the family note.
