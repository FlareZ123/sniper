# Universal convergence and geometric criteria for the continuous degree-one method

**Agent 80 author-team companion.** This note gives positive structural results for the continuous operator in Ogle, Bevis, Asta, Ogle and Fowler, *A discrete contraction conjecture for estimating gravity fields on irregular closed surfaces*, **Journal of Geodesy** 100 (2026), article 54, [DOI 10.1007/s00190-026-02074-5](https://doi.org/10.1007/s00190-026-02074-5). The operator is defined in Section 2.5, Step \(2_N\) and equation (18). These results complement the counterexamples to its unrestricted contraction statement; they do not create an additional original-problem count.

## 1. Results

Let the reference radius be one and let the smooth radial surface be \(r=r(\sigma)>1\), \(\sigma\in S^2\). Write

\[
\rho=\max_{\sigma}r(\sigma),\qquad t(\sigma)=r(\sigma)^{-1}.
\]

Define

\[
\alpha=\frac{5+4\sqrt{10}-\sqrt{86+58\sqrt{10}}}{27},
\qquad
\rho_*:=\alpha^{-1}=21.856459\ldots.
\tag{1}
\]

**Theorem 1 (universal radius range).** For every smooth radial surface satisfying \(1<r(\sigma)\le\rho_*\), the continuous degree-one residual iteration converges to zero for every initial exterior harmonic of degree at most one. More precisely, \(I-U_1\) is a strict contraction in the norm obtained by evaluating the harmonic on the unit reference sphere. Consequently its iterates converge geometrically in every norm on the degree-one space, including the source's surface-area norm on \(T\).

For the simpler range \(\rho\le20\), there is the uniform quantitative estimate

\[
\boxed{\quad
\|I-U_1\|_{\rm reference}^2
\le1-\frac{971}{15\,680\,000}<1.
\quad}
\tag{2}
\]

**Theorem 2 (a condition using angular moments).** Let \(\mathbb E\) denote normalized area measure on the unit sphere, and put

\[
a=\mathbb Et,\quad
v=\sqrt3\,\mathbb E(\sigma t),\quad
w=\sqrt3\,\mathbb E(\sigma t^2),\quad
B=3\mathbb E(\sigma\sigma^{\mathsf T}t^2),\quad
b=\lambda_{\min}(B).
\tag{3}
\]

If

\[
\boxed{\qquad \|v\|\,\|w\|<ab,\qquad}
\tag{4}
\]

the continuous degree-one residual iteration converges for every input, regardless of the radius ratio. In particular, it converges whenever both vector moments \(\mathbb E(\sigma t)\) and \(\mathbb E(\sigma t^2)\) vanish. Every centrally symmetric radial surface, \(r(\sigma)=r(-\sigma)\), has this property.

These are convergence statements. They do not assert one-step contraction in the surface-area norm, which the separate thin-corrugation examples disprove even at arbitrarily small radius ratios above one.

## 2. A reference-sphere representation

Every exterior harmonic of degree at most one can be written uniquely as

\[
f(r,\sigma)=\frac{x}{r}+\frac{\sqrt3\,y\cdot\sigma}{r^2},
\qquad x\in\mathbb R,\quad y\in\mathbb R^3.
\]

Its unit-sphere trace is

\[
h(\sigma)=x+\ell(\sigma),\qquad
\ell(\sigma)=\sqrt3\,y\cdot\sigma.
\]

Rotational symmetry gives

\[
\mathbb E\ell=0,\qquad
\mathbb E\ell^2=\|y\|^2,\qquad
\|h\|_{L^2(S^2)}^2=x^2+\|y\|^2.
\]

Let \(P_1\) be orthogonal projection in \(L^2(S^2)\) onto constants and linear functions of \(\sigma\). Transferring the surface trace to the unit sphere gives \(tx+t^2\ell\). Thus the source's coefficient operator is

\[
Mh=P_1(tx+t^2\ell),
\]

and the residual coefficient operator is

\[
Eh:=(I-M)h
=P_1\bigl((1-t)x+(1-t^2)\ell\bigr).
\tag{5}
\]

Orthogonal projection is contractive, so

\[
\|Eh\|_2^2
\le\mathbb E\left[((1-t)x+(1-t^2)\ell)^2\right].
\tag{6}
\]

The reference norm is a genuine norm on the exterior harmonic space. Restriction to any fixed positive radial surface is injective, for example by uniqueness of the exterior Dirichlet problem, and all norms on this finite-dimensional space are equivalent. Therefore strict contraction in (5) suffices for geometric convergence in the surface norm.

## 3. A pointwise matrix certificate

For a constant \(c\), define

\[
g(t)=(1-t)(1-t^2),
\qquad
T_c(t)=
\begin{pmatrix}
t(2-t)&c-g(t)\\
c-g(t)&t^2(2-t^2)
\end{pmatrix}.
\tag{7}
\]

For any real \(x,\ell\),

\[
\begin{pmatrix}x&\ell\end{pmatrix}
T_c(t)
\begin{pmatrix}x\\\ell\end{pmatrix}
=x^2+\ell^2-\bigl((1-t)x+(1-t^2)\ell\bigr)^2+2cx\ell.
\tag{8}
\]

The last term vanishes after averaging over the sphere, since \(\mathbb E\ell=0\). Consequently, if \(T_c(t)\) is positive semidefinite throughout the reciprocal-radius range, (6)–(8) give \(\|Eh\|_2\le\|h\|_2\). Strict positivity after integration gives strict contraction.

Its determinant is the elementary quartic

\[
\begin{aligned}
p_c(t)&:=\det T_c(t)\\
&=t^3(2-t)(2-t^2)-(g(t)-c)^2\\
&=-t^4+2ct^3+(1-2c)t^2+(2-2c)t-(1-c)^2.
\end{aligned}
\tag{9}
\]

### A rational certificate for all radius ratios at most twenty

Choose \(c=13/14\). Then

\[
p(t)=-t^4+\frac{13}{7}t^3-\frac67t^2+\frac17t-\frac1{196},
\qquad
p'(t)=-\frac{(t-1)(4t-1)(7t-1)}7.
\]

On \([1/20,1]\), its minimum occurs at \(1/20\) or \(1/4\), and

\[
p(1/20)=\frac{971}{7\,840\,000},
\qquad
p(1/4)=\frac{27}{12\,544}.
\]

Therefore

\[
\det T_{13/14}(t)\ge\frac{971}{7\,840\,000}>0
\qquad(1/20\le t\le1).
\]

Both diagonal entries are positive and their sum is at most two. The smaller eigenvalue is consequently at least half the displayed determinant bound. Applying (8), averaging, and then using (6), proves (2).

### The larger explicit radius range

Set

\[
c_*:=\frac{41-5\sqrt{10}}{27},
\qquad
u:=\frac{4-\sqrt{10}}3,
\qquad
\beta:=\frac{5+4\sqrt{10}+\sqrt{86+58\sqrt{10}}}{27}.
\]

Direct algebra in (9) yields the exact factorization

\[
\boxed{\quad
p_{c_*}(t)=-(t-u)^2(t-\alpha)(t-\beta).
\quad}
\tag{10}
\]

The quadratic having roots \(\alpha,\beta\) is

\[
q(t)=t^2-\frac{10+8\sqrt{10}}{27}t
+\frac{11-2\sqrt{10}}{81}.
\]

Its two roots are positive, \(q(1/4)<0\), and \(q(1)<0\). Also \(1/4<u<1/3\). Hence

\[
0<\alpha<\frac14<u<1<\beta.
\]

It follows from (10) that \(T_{c_*}(t)\) is positive semidefinite on \([\alpha,1]\), and positive definite except at \(t=\alpha\) and \(t=u\).

It remains to justify strictness after integration. Suppose a nonzero \(h=x+\ell\) gave zero integral of the nonnegative quadratic form on the left side of (8). Its integrand is continuous, so it must vanish everywhere. If \(x=0\), the positive lower-right entry of \(T_{c_*}(t)\) forces \(\ell=0\), a contradiction. Thus \(x\ne0\). The vector \((x,\ell(\sigma))\) is then nonzero everywhere, so the matrix must be singular everywhere. This requires

\[
t(\sigma)\in\{\alpha,u\}\qquad\text{for every }\sigma\in S^2.
\]

Continuity and connectedness of the sphere imply that \(t\) is constant. Its nullspace is then fixed, so the vanishing quadratic form forces \(\ell\) to be constant. Since \(\mathbb E\ell=0\), this constant is zero. But the upper-left entry of \(T_{c_*}(t)\) is positive, contradicting \(x\ne0\).

Thus the integrated quadratic form is strictly positive for every nonzero \(h\). Equations (6)–(8) give \(\|Eh\|_2<\|h\|_2\). Compactness of the unit sphere of this four-dimensional space upgrades these strict inequalities to an operator norm strictly less than one for each fixed surface. This proves Theorem 1, including the endpoint \(\rho=\rho_*\).

## 4. A geometric moment condition for arbitrary radius ratio

In the orthonormal coefficient basis \(1,\sqrt3\sigma_x,\sqrt3\sigma_y,\sqrt3\sigma_z\), direct projection gives

\[
M=
\begin{pmatrix}a&w^{\mathsf T}\\v&B\end{pmatrix},
\qquad
E=I-M=
\begin{pmatrix}1-a&-w^{\mathsf T}\\-v&I-B\end{pmatrix},
\tag{11}
\]

with the quantities from (3). Since the surface is compact and lies strictly outside the unit sphere, there are constants \(0<\tau\le t\le b_0<1\). Therefore

\[
0<a<1,
\qquad
\tau^2I\preceq B\preceq b_0^2I,
\qquad
0<b=\lambda_{\min}(B)<1.
\]

For a coefficient vector \((x,y)\), (11) gives the componentwise estimate

\[
\begin{pmatrix}|x'|\\\|y'\|\end{pmatrix}
\le
C\begin{pmatrix}|x|\\\|y\|\end{pmatrix},
\qquad
C=
\begin{pmatrix}1-a&\|w\|\\\|v\|&1-b\end{pmatrix}.
\tag{12}
\]

The matrix \(C\) has nonnegative entries. Its larger eigenvalue is

\[
q=1-\frac{a+b}{2}
+\frac12\sqrt{(a-b)^2+4\|v\|\,\|w\|}.
\tag{13}
\]

Condition (4) is precisely \(q<1\). Its other eigenvalue has absolute value at most \(q\), so \(C^j\to0\). Iterating (12) proves that every coefficient vector tends to zero under the residual iteration, proving Theorem 2. When both off-diagonal norms are nonzero, a positive Perron eigenvector also gives an explicit weighted norm with contraction factor \(q\); if one vanishes, the triangular matrix directly gives convergence.

If \(v=w=0\), (11) is block diagonal, with scalar \(a\in(0,1)\) and symmetric positive definite block \(B\prec I\). In this case,

\[
\|E\|_{\rm reference}
=\max\{1-a,1-\lambda_{\min}(B)\}
\le1-\rho^{-2}<1.
\tag{14}
\]

Central symmetry \(t(\sigma)=t(-\sigma)\) makes both vector moments zero by oddness. More generally, (4) quantifies how much failure of this weighted centering the iteration can tolerate.

## 5. What boundary has been established

The main theorem proves universal convergence through the explicit radius ratio \(\rho_*=21.856459\ldots\). The separate smooth divergence construction provides a divergent degree-one example at radius ratio \(200\). We do not claim that \(\rho_*\) is the true optimal convergence threshold.

It is the largest threshold supplied by the pointwise matrix test (7) with one constant \(c\). To see the limitation of that test, put

\[
d(t)=\sqrt{t^3(2-t)(2-t^2)}.
\]

Positive semidefiniteness requires \(g(t)-d(t)\le c\le g(t)+d(t)\). At \(t=u\), the upper endpoint is exactly \(c_*\), by (10), with \(g(u)<c_*\). At \(t=\alpha\), the lower endpoint is exactly \(c_*\). To fix the sign, the factorization gives p(t)<0 for 0<t<alpha, while g(0)−c_*>0. The quantity g(t)−c_* cannot vanish before alpha, because then p(t)=d(t)^2>0. Its limiting value at alpha is therefore positive. The function \(g\) decreases strictly on \((0,1)\), whereas \(d\) increases strictly, as follows from

\[
\frac{d}{dt}d(t)^2
=2t^2(t-1)(3t^2-2t-6)>0.
\]

For any \(\tau<\alpha\), the lower endpoint \(g(\tau)-d(\tau)\) therefore exceeds \(c_*\), contradicting the upper requirement at \(u\). This is an optimality statement about the certificate, not a counterexample to convergence beyond \(\rho_*\).

All statements here concern the same continuous source question as the accompanying counterexample manuscripts. They are Agent 80 author-team extensions, with no additional original count or independent persistent-identity verification claimed.
