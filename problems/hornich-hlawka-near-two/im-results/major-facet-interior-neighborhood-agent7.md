# Exact four-ball constant in a neighborhood of each full-support major facet

Agent 7, 2026-11-30. Candidate analytic partial theorem, independent review pending. Extends the [major-weight formula](major-weight-and-three-equal-agent7.md) strictly into the genuinely asymmetric interior of the weight octahedron. No verified-problem count increment.

## 1. The theorem

Fix any \(q>1\) and a weight vector \(\lambda^*=(1/2,l_1^*,l_2^*,l_3^*)\) with all \(l_j^*>0\) and \(\sum l_j^*=1/2\). There is an open neighborhood of \(\lambda^*\) in the probability simplex in which the exact dimension-independent weighted four-ball constant is
\[
 H_q(\lambda)=2^q M_q(A,B),\qquad A=\lambda_0,\quad B=1-A,\quad
 M_q(A,B)=\min_{0\le z\le1}[A z^q+B(1-z)^q].
\]
Here \(H_q\) is the supremum of \(\inf_h\sum_{i=0}^3\lambda_i\|S_i-h\|_q^q\) over unit-ball \(U,V,W\) in all real \(\ell_q\) dimensions, with \(S_i\) the four even-parity half-sums. In particular this formula holds also for some \(A<1/2\) and fully unequal positive weights. It is strictly less than 1 whenever \(A\ne1/2\).

The neighborhood can be chosen uniformly for \(\lambda^*\) in any compact subset of the full-support major facet, for fixed \(q\). Thus at the conjectured sharp exponent \(q_0=\log_2 3\), there is no obstruction approaching such a facet point from inside the octahedron. Zero-weight facets and their intersections with major facets are not covered by this argument.

## 2. Tangent diagonal certificate

For a scalar input \(u=(u_1,u_2,u_3)\), put \(r_i=\sum_{j\ne i}u_j\). Write \(l_i=\lambda_i\) for \(i=1,2,3\) and
\[
 C_\lambda(t,u)=A|t|^q+\sum_i l_i|t-r_i|^q,\qquad
 F_\lambda(u)=\min_t C_\lambda(t,u).
\]
This is the weighted scalar four-ball objective after the change \(t=S_0-h\). For any positive weights the minimizer is unique by strict convexity. Let \(e=(1,1,1)\). At \(e\), \(r_i=2\), and the minimizing \(t=a\) lies strictly between 0 and 2, with \(b=2-a>0\) and
\[
 A a^{q-1}=B b^{q-1},\qquad
 a=\frac{2B^{1/(q-1)}}{A^{1/(q-1)}+B^{1/(q-1)}} .
\]
Then \(F_\lambda(e)=2B b^{q-1}=2^qM_q(A,B)\).

Choose the diagonal coefficients
\[
 \alpha_i(\lambda)=b^{q-1}(B-l_i).
\]
They are positive, their sum is \(F_\lambda(e)\), and \(\partial_{u_i}F_\lambda(e)=q\alpha_i(\lambda)\) by differentiating the minimized objective (the \(t\)-derivative vanishes). The gap
\[
 G_\lambda(u)=\sum_i\alpha_i(\lambda)|u_i|^q-F_\lambda(u)
\]
therefore has value and gradient zero at \(e\) for every positive weight vector. It is even and positively homogeneous of degree \(q\). We prove \(G_\lambda\ge0\) in a neighborhood of the prescribed facet weight.

## 3. Strictness of the median certificate at the facet

At \(\lambda^*\), write \(l_i=l_i^*\), so \(A=B=1/2\), \(a=b=1\), \(\alpha_i=B-l_i\). For sorted scalar inputs \(u_L\le u_M\le u_R\) use the center \(t=u_M\). The median identity is
\[
 \sum_i(B-l_i)|u_i|^q-C_{\lambda^*}(u_M,u)
 =l_M\bigl(|u_L|^q+|u_R|^q-|u_M|^q-|u_L+u_R-u_M|^q\bigr)\ge0.       \tag{1}
\]
Indeed the two numbers \(u_M,u_L+u_R-u_M\) have the same sum as the extreme numbers and lie between them, so strict convexity proves the inequality. The identity follows by inserting \(t=u_M\), for the two nonmiddle residuals are \(-u_R,-u_L\), respectively. If all three inputs are distinct the slack in (1) is strictly positive since \(l_M>0\).

If two inputs are equal to \(m\) and the singleton input \(n\ne m\) has index \(k\), the median slack is zero, but
\[
 \frac{\partial C_{\lambda^*}}{\partial t}(m,u)
  =q(B-l_k)(\operatorname{sgn}(m)|m|^{q-1}
            -\operatorname{sgn}(n)|n|^{q-1})\ne0 .
\]
Thus minimization strictly improves the median cost. We have proved
\[
 G_{\lambda^*}(u)>0\quad\text{unless }u_1=u_2=u_3.                 \tag{2}
\]
For equal inputs equality holds.

## 4. Positive transverse Hessian at the equality ray

Near \((t,u,\lambda)=(1,e,\lambda^*)\) every residual \(t\) or \(t-r_i\) is bounded away from zero. The first-order equation \(C_t=0\) has positive \(t\)-derivative \(C_{tt}\), so the unique minimizer is smooth in \(u,\lambda\) near this point by the implicit function theorem. In particular \(G_\lambda\) is jointly twice continuously differentiable in \(u\) there.

We show \(D^2G_{\lambda^*}(e)[d,d]>0\) for every direction \(d\) not proportional to \(e\). If its coordinates are all distinct, put \(u=e+\varepsilon d\) for small positive \(\varepsilon\) and use (1). Its right side expands as
\[
 q(q-1)l_M(d_M-d_L)(d_R-d_M)\varepsilon^2+O(\varepsilon^3)>c_d\varepsilon^2.
\]
Since the value and gradient of \(G_{\lambda^*}\) are zero at \(e\), the Hessian is positive in this direction.

If exactly two coordinates of \(d\) agree, use the median \(m=1+\varepsilon d_M\), singleton \(n=1+\varepsilon d_k\). The derivative displayed in Section 3 now has expansion
\[
 C_t(m,u)=q(q-1)(B-l_k)(d_M-d_k)\varepsilon+O(\varepsilon^2).
\]
Its linear coefficient is nonzero. On a fixed neighborhood of \((1,e)\), \(C_{tt}\) is bounded above by a finite constant \(K>0\). Testing \(t=m-C_t(m,u)/K\), still in that neighborhood for small \(\varepsilon\), improves the median cost by at least \(C_t(m,u)^2/(2K)\) by Taylor's upper bound. Thus the minimized gap is again at least \(c_d\varepsilon^2\). This proves positivity of the Hessian on all nonconstant directions, hence uniform positive definiteness on the transverse plane \(\sum d_i=0\).

## 5. Persistence under asymmetric weight perturbation

Continuity of the Hessian in Section 4 implies uniform positive definiteness on the same transverse plane for \(u\) in a sufficiently small fixed neighborhood of \(e\) and \(\lambda\) in a neighborhood of \(\lambda^*\). Because \(G_\lambda(e)=0\), \(\nabla G_\lambda(e)=0\) for every such weight, Taylor's integral formula gives \(G_\lambda(e+d)\ge0\) for all sufficiently small \(d\) with \(\sum d_i=0\). Homogeneity and evenness give nonnegativity in fixed neighborhoods of both directions \(\pm e\) on the Euclidean unit sphere.

On the rest of that sphere, (2) gives a positive minimum at the facet weight. The function \(F_\lambda(u)\) is jointly continuous there and throughout the simplex: one can restrict the minimization to the interval between the least and greatest of \(0,r_1,r_2,r_3\), which is contained in a single compact interval for normalized \(u\). Therefore the strictly positive minimum persists on the remaining compact part of the sphere for nearby weights. This proves the claimed global scalar diagonal certificate \(G_\lambda(u)\ge0\).

Sum the certificate coordinatewise for \(U,V,W\) in the unit ball, obtaining
\[
 \inf_h\sum_i\lambda_i\|S_i-h\|_q^q\le\sum_j\alpha_j=2^qM_q(A,B).
\]
Conversely take the one-dimensional choice \(U=V=W=1\), obtaining exactly \(F_\lambda(e)=2^qM_q(A,B)\). The formula follows. If \(A\ne1/2\), evaluating the scalar minimum at \(a=1\) gives cost 1, but \(C_t(1,e)=q(A-B)\ne0\) so the strict minimum is smaller than 1. Uniformity on compact subsets follows by a finite subcover of the open weight neighborhoods.

## 6. Consequences and limits

At \(q_0=\log_2 3\), any sequence of genuinely interior weights violating the four-ball bound cannot accumulate at a full-support major-facet point. This supplements the exact major-weight, pair-symmetric, three-equal, zero-support, and near-uniform certificates. The remaining zero-weight facets have larger equality sets, so the strict transverse argument does not automatically transfer to them. The generic interior and the sharp constant-exponent Hlawka conjecture are still unresolved.
