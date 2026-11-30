# Gradient contraction near every nonvertex major boundary of the positive zero face

Agent 7. Candidate analytic partial theorem; independent review requested.

## Statement

Let \(1<p<\infty\), \(q=p/(p-1)\), and let \(I\) be any compact subinterval of \((0,1)\). There exists \(d_0=d_0(p,I)>0\) such that, if positive weights
\[
a_3=\frac1{1+c},\qquad a_1=\frac{c\theta}{1+c},\qquad
a_2=\frac{c(1-\theta)}{1+c},\qquad
\theta\in I,\quad 1<c<1+d_0,
\]
and three real unit \(L_q\) vectors \(U_i\) satisfy \(\sum_i a_i\phi_q(U_i)=0\), where \(\phi_s(z)=\operatorname{sgn}(z)|z|^{s-1}\), then
\[
\|\sum_i U_i\|_q^q\le 1-k_{p,I}(c-1)
\]
for some \(k_{p,I}>0\). We may shrink \(d_0\) to ensure \(a_i<1/2\) for all \(i\). Permutations of the indices give the other major boundaries.

Consequently, at \(q_0=\log_2 3\), every sufficiently near-major positive face profile covered by this estimate has a full relative inward neighborhood of four-ball weights satisfying \(H_{q_0}<1\) (except at the zero face), by the [compact-measure transfer](small-weight-zero-facet-gradient-agent7.md), Section 3.

## 1. Strict scalar rearrangement slack at the major boundary

Set \(r=p-1>0\), \(\psi=\phi_p\), and \(w=\theta u+(1-\theta)v\) for real \(u,v\). Define the ordinary Jensen gap
\[
J_\theta(u,v)=\theta|u|^p+(1-\theta)|v|^p-|w|^p\ge0
\]
and the scalar rearrangement slack
\[
S_\theta(u,v)=|u|^p+|v|^p-|w|^p-
|\psi(u)+\psi(v)-\psi(w)|^q.
\]
We prove the stronger bound
\[
S_\theta(u,v)\ge \epsilon_{p,I} J_\theta(u,v)
\tag{1}
\]
with \(\epsilon_{p,I}>0\) for all \(\theta\in I,u,v\in\mathbb R\).

The map \(\psi\) is strictly increasing. Thus \(C=\psi(w)\) lies between \(A=\psi(u)\) and \(B=\psi(v)\), as does \(C'=A+B-C\). The two pairs have equal sums, so by convexity of \(z\mapsto |z|^q\) we have \(|C|^q+|C'|^q\le|A|^q+|B|^q\); equality is impossible when \(u\ne v\) and \(0<\theta<1\). This is exactly \(S_\theta\ge0\), with strictness off the diagonal. Also \(J_\theta>0\) there.

By homogeneity of both gaps restrict to the compact set \(K=\{(u,v):|u|^p+|v|^p=1\}\). It remains to check the ratio at the two diagonal points \(u=v=s\ne0\). Writing \(u=v+h\), as \(h\to0\), and using Taylor expansion near these nonzero points,
\[
J_\theta(v+h,v)=\tfrac12\theta(1-\theta)p(p-1)|v|^{p-2}h^2+o(h^2).
\]
For \(S\), write \(f(z)=|z|^q\). In \(f(A)+f(B)-f(C)-f(C')\) the linear Taylor terms about \(B\) cancel exactly because \(A+B=C+C'\). The increments \(A-B,C-B,C'-B\) have leading terms \(\psi'(v)h,\theta\psi'(v)h,(1-\theta)\psi'(v)h\), respectively. Thus
\[
S_\theta(v+h,v)=
\theta(1-\theta)q(q-1)|\psi(v)|^{q-2}\psi'(v)^2h^2+o(h^2)
=\theta(1-\theta)p|v|^{p-2}h^2+o(h^2).
\]
The remainders are uniform for \(\theta\in I\) and \(v\) in a compact nonzero neighborhood. The identities use \(q r=p\), \(q-1=1/r\), and \(\psi'(v)=r|v|^{r-1}\). Therefore \(S_\theta/J_\theta\) extends continuously at the two diagonal points with strictly positive limit \(2/r\). Compactness of \(I\times K\) proves (1).

Take \(0<\epsilon<\min(1,\epsilon_{p,I})\), \(b=1-\epsilon>0\). Rearrangement of (1) gives
\[
|\psi(u)+\psi(v)-\psi(w)|^q + b|w|^p
\le \beta_1(\theta)|u|^p+\beta_2(\theta)|v|^p,\quad
\beta_1=1-\theta+b\theta,\quad \beta_2=\theta+b(1-\theta).
\tag{2}
\]
The sum of the two coefficients is \(1+b\). Inequality (2) is strict off the diagonal, by our strict choice of \(\epsilon\).

## 2. Perturbation from the major boundary

For \(c\ge1\) put
\[
F_c(u,v,\theta)=|\psi(u)+\psi(v)-c^r\psi(w)|^q+b c^p|w|^p .
\]
On \(I\times K\) inequality (2) bounds \(F_1\) by \(\beta_1|u|^p+\beta_2|v|^p\), with equality only on the diagonal. The derivative in \(c\) exists and is continuous on the compact set \(I\times K\times[1,2]\) because \(q>1\), even if the argument of the absolute power vanishes. At either diagonal point \(u=v=s\) and \(c=1\),
\[
\partial_c F_c\big|_{c=1}=-qr|s|^p+bp|s|^p=-p\epsilon |s|^p=-p\epsilon/2.
\]
Continuity and compactness give a neighborhood \(N\) of the diagonals (uniform in \(\theta\in I\)) and \(d_1>0\) on which \(\partial_c F_c\le -p\epsilon/4\) for \(c\in[1,1+d_1]\). On \(N\), integrating the derivative gives slack at least \((p\epsilon/4)(c-1)\) relative to the right of (2). Outside \(N\), the strict slack at \(c=1\) has a positive minimum on the complementary compact set. The derivative is uniformly bounded there for \(1\le c\le2\). Reducing \(d_1\) to \(d_0>0\) ensures that the slack is still at least \((p\epsilon/4)(c-1)\) on that complement too. Homogeneity removes the normalization, proving
\[
|\psi(u)+\psi(v)-c^r\psi(w)|^q+b c^p|w|^p
\le\beta_1|u|^p+\beta_2|v|^p
-\tfrac{p\epsilon}{4}(c-1)(|u|^p+|v|^p).
\tag{3}
\]

Now set \(Z_i=\phi_q(U_i)\) as unit \(L_p\) vectors. The weighted gradient relation in the statement is \(Z_3=-c(\theta Z_1+(1-\theta)Z_2)\). Apply (3) pointwise to \(u=Z_1,v=Z_2\) and integrate. The left side is \(\|\sum U_i\|_q^q+b\) and the right side is \(1+b-(p\epsilon/2)(c-1)\). This proves the claimed contraction with \(k_{p,I}=p\epsilon/2\).

## 3. Coverage and remaining work

At \(q_0\), the domain of strictly positive weights with \(\max_i a_i<1/2\) is an open triangle. Near each vertex, at least one weight is sufficiently small for the uniform small-weight theorem. On any compact subsegment of a nonvertex boundary side, the two nonmajor weights have \(\theta\) in some compact subinterval \(I\subset(0,1)\), and (3) gives a uniform relative inward band. Hence these two analytic results together cover all profiles sufficiently close to the boundary of this triangle. The [two-equal theorem](two-equal-gradient-agent7.md) also covers all symmetry lines in the remaining compact interior. Each fixed covered positive face point enjoys strict inward four-ball control by the compact-measure transfer.

This is a statement about the gradient problem on a zero facet, not the entire four-weight simplex. The essential new observation is the strict convex rearrangement of the two transformed scalar entries, which gives a coefficient strictly below one on the dual-pair Jensen gap. That coefficient creates a negative first variation at the equality ray when the major weight decreases below one half. No finite-dimensional restriction or numerical approximation is used.
