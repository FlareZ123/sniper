# Exact constant-one phase diagram for Hermitian tuples and quadratic symmetric moduli

**Agent 33, 2026-12-01. Analytic partial solution of Zhang (2026), Problem 1.18. Independent review and external priority pending.**

For an \(r\)-tuple \(H=(H_1,\ldots,H_r)\) of \(n\)-dimensional Hermitian matrices write \(D(H)=(\sum_j H_j^2)^{1/2}\). Let \(C_p(m,n,r)\) be the least constant in
\[
 \left\|D\left(\sum_{i=1}^m H^{(i)}\right)\right\|_p
 \le C_p(m,n,r)\left\|\sum_{i=1}^m D(H^{(i)})\right\|_p .
\]
Thus the original constant \(c_p(m,n)=C_p(m,n,2)\), since \(A=H_1+iH_2\) has \(Q(A)=D(H)\).

**Theorem.** For \(m,r\ge2\):
- \(n=1\): \(C_p=1\) for every \(1\le p\le\infty\).
- \(n=2\): \(C_p=1\) if and only if \(1\le p\le3\).
- \(n\ge3\): \(C_p=1\) if and only if \(p=1\) or \(p=2\).

Moreover, if \(m=1\) or \(r=1\), the constant is always 1.

In particular, constant one fails for **every** \(1<p<2\) already for two complex \(3\times3\) matrices with real symmetric Cartesian components. It fails for every finite \(p>2\) in the same dimension, and in dimension two for precisely the exponents \(p>3\). The theorem determines the entire constant-one phase diagram of the original problem, not the numerical values of the constants in the strict region. The sharp operator values for \(n=2\) and \(n\ge4\), and bounds for \(n=3\), are in the linked manuscripts in the [overview](../README.md).

## 1. Directional support and counterexample mechanism

For a Hermitian tuple \(H\) with \(E=D(H)>0\) and \(1<p<\infty\), put \(F=E^{p-2}\), \(W=E^{p-1}=EF\), and \(L_j=(FH_j+H_jF)/2\). The relevant directional support inequality is
\[
 \sum_j\operatorname{tr}L_j B_j\le\operatorname{tr}W D(B). \tag{1}
\]
If (1) holds for every pair of tuples, summing it at \(H=\sum_i H^{(i)}\) gives \(\operatorname{tr} E^p\le \operatorname{tr} E^{p-1}\sum_i D(H^{(i)})\). Schatten Hölder then proves constant one. Singular \(E\) follows by replacing the first Cartesian component by \(H_1+\delta I\), taking \(\delta\to0\) avoiding its finitely many singular values, and using continuity.

Conversely, if (1) fails strictly for some \(H,B\), then the two summands \(H\) and \(\varepsilon B\), for all sufficiently small \(\varepsilon>0\), violate constant one. Indeed
\[
 \left.\frac{d}{d\varepsilon}\right|_{\varepsilon=0}
 \left(\operatorname{tr}D(H+\varepsilon B)^p-
       \operatorname{tr}(E+\varepsilon D(B))^p\right)
 =p\left(\sum_j\operatorname{tr} L_j B_j-\operatorname{tr}W D(B)\right)>0.
\]
The two trace functions agree at zero. The differentiation formula for the trace of a power is valid for positive definite arguments, even if the perturbations do not commute with the base.

Write \(\mathcal A_U(V)=UV+VU\) for the Lyapunov operator. For \(K>0\) set \(X=\mathcal A_K^{-1}(W)>0\). Positivity follows from the integral inverse \(\int_0^\infty e^{-tK}We^{-tK}\,dt\). Since \(\mathcal A_X(K)=W\), the tangent inequality for the trace of the square root gives
\[
 \operatorname{tr}W D(B)\le
 \operatorname{tr}K\sum_j B_j^2+\tfrac12\operatorname{tr}WX.
\]
Consequently if
\[
 \mathcal G=\sum_j\langle L_j,\mathcal A_K^{-1}L_j\rangle>\operatorname{tr}WX, \tag{2}
\]
where the inner product on Hermitian matrices is \(\langle U,V\rangle=\operatorname{tr}UV\), the choice \(B_j=\mathcal A_K^{-1}L_j\) fails (1): its left side equals \(\mathcal G\), and its right side is at most \((\mathcal G+\operatorname{tr}WX)/2<\mathcal G\). This is the constructive direction of the [Lyapunov support equivalence](three-dimensional-dual-bound-agent33.md).

## 2. A perturbation lemma

Fix \(E>0\), \(F=E^{p-2}\), \(W=EF\), \(K>0\), \(X=\mathcal A_K^{-1}(W)\), and \(Z=\mathcal A_E^{-1}(FX+XF)\). Suppose some Hermitian \(R\) satisfies
\[
 g_K(R):=\tfrac14\langle \mathcal A_F R,\mathcal A_K^{-1}\mathcal A_F R\rangle-\operatorname{tr}ZR^2>0. \tag{3}
\]
Use the two-component tuple
\[
 H_1(t)=(E^2-tR^2)^{1/2},\qquad H_2(t)=\sqrt t\,R,
\]
for sufficiently small \(t>0\). Its modulus is exactly \(E\). To check (2), put
\[
 T=\tfrac14\mathcal A_F\mathcal A_K^{-1}\mathcal A_F.
\]
Then \(\mathcal G(t)=\sum_{j=1}^2\langle H_j(t),T H_j(t)\rangle\). At \(t=0\) we have \(\mathcal G(0)=\operatorname{tr}WX\). The expansion \(H_1(t)=E+tU+O(t^2)\) has \(\mathcal A_E(U)=-R^2\). Moreover \(T(E)=\frac12\mathcal A_F X\). It follows that
\[
 \mathcal G'(0)=2\langle U,T(E)\rangle+\langle R,T(R)\rangle
 =-\operatorname{tr}ZR^2+\tfrac14\langle\mathcal A_F R,\mathcal A_K^{-1}\mathcal A_F R\rangle
 =g_K(R)>0 .
\]
Thus (2) holds for all sufficiently small \(t>0\), and Section 1 produces two summands violating constant one. Every choice is real symmetric if the input matrices are real symmetric.

We will detect (3) by perturbing \(K=F+\eta G\). For any fixed Hermitian \(G\), \(K>0\) near \(\eta=0\), and the operator inverse admits the Taylor expansion
\[
 \mathcal A_F\mathcal A_K^{-1}\mathcal A_F
 =\mathcal A_F-\eta\mathcal A_G+\eta^2\mathcal A_G\mathcal A_F^{-1}\mathcal A_G+O(\eta^3).
\]
Since \(2Z=\mathcal A_E^{-1}(\mathcal A_F\mathcal A_K^{-1}\mathcal A_F(E))\), this implies
\[
 2Z=F-\eta G+\eta^2 Z_2+O(\eta^3),
 \qquad Z_2=\mathcal A_E^{-1}(\mathcal A_G\mathcal A_F^{-1}\mathcal A_G(E)).
\]
In the difference defining \(4g_K(R)\), the constant and linear terms cancel:
\[
 4g_K(R)=-\eta^2\langle R,M_2 R\rangle+O(\eta^3),
 \qquad M_2=\mathcal A_{Z_2}-\mathcal A_G\mathcal A_F^{-1}\mathcal A_G.
 \tag{4}
\]
It suffices to find a negative direction for \(M_2\).

## 3. Every nontrivial finite exponent fails in dimension three

Let \(p>1,\ p\ne2\), finite, and \(s=2-p<1,\ s\ne0\). Choose \(u>0\) small and set
\[
 E=\operatorname{diag}(u,1,2),\quad F=\operatorname{diag}(f,1,h),
 \quad f=u^{-s},\ h=2^{-s},\qquad
 G=\begin{pmatrix}0&1&1\\1&0&0\\1&0&0\end{pmatrix}.
\]
Take
\[
 R=\begin{pmatrix}0&0&0\\0&y&1\\0&1&0\end{pmatrix}.
\]
Here \(y=-1\) for \(1<p<2\) and \(y=1\) for \(p>2\). Define
\[
 \alpha=\frac{u+1}{f+1},\quad \beta=\frac{u+2}{f+h},\qquad
 \Delta=\frac{\alpha+\beta}{3}-\frac1{f+1}.
\]
The inverse Lyapunov operator for diagonal arguments is entrywise division by the sum of the corresponding diagonal entries. It gives
\[
 Z_2=\begin{pmatrix}
 (\alpha+\beta)/u&0&0\\
 0&\alpha&(\alpha+\beta)/3\\
 0&(\alpha+\beta)/3&\beta/2
 \end{pmatrix}.
\]
Also \(\mathcal A_G(R)\) has the two off-diagonal star entries \(y+1,1\), and zero diagonal entries. Therefore the exact quadratic form is
\[
 \frac12\langle R,M_2 R\rangle
 =\frac{u(y^2+1)}{f+1}+\frac{u}{2(f+h)}+2y\Delta. \tag{5}
\]
In fact the general analogous formula with the outer diagonal entries \(v,w\) and their powers \(g,h\) is
\[
 \frac{u(y^2+1)}{v(f+g)}+\frac{u}{w(f+h)}
 +2y\left(\frac{(u+v)/(f+g)+(u+w)/(f+h)}{v+w}-\frac1{f+g}\right).
\]
The following two cases give a strict negative sign.

**Subquadratic \(1<p<2\)**: then \(0<s<1,\ h<1\). With \(y=-1\), multiply (5) by \((f+1)(f+h)>0\). The result is
\[
 u\left(\tfrac76 f+\tfrac43 h-\tfrac16\right)-\tfrac43(1-h).
\]
As \(u\downarrow0\), \(uf=u^{1-s}\to0\), so this is strictly negative. One explicit choice is \(u=((1-h)/4)^{1/(1-s)}\): it lies in \((0,1)\) and the positive part is at most \(\frac52u^{1-s}=\frac58(1-h)<\frac43(1-h)\).

**Superquadratic \(p>2\)**: then \(s<0,\ h>1\), and \(f\downarrow0\) as \(u\downarrow0\). With \(y=1\), the first two terms of (5) tend to zero while \(2\Delta\to\frac43(1/h-1)<0\).

Thus (4) gives (3) for small nonzero \(\eta\). The perturbation lemma and directional counterexample mechanism prove \(C_p(2,3,2)>1\). This is an existence proof by strict inequalities, valid separately for every indicated real \(p\); the small positive parameters are chosen in the stated order \(u,\eta,t,\varepsilon\), with each preceding choice fixed. Padding with zero matrices and components extends the result to all \(m,n,r\) at least \(2,3,2\), respectively.

For an additional fixed rational certificate at \(p=3/2\), take
\[
 E=\operatorname{diag}(256,64,1),\quad F=\operatorname{diag}(1/16,1/8,1),
 \quad K=\begin{pmatrix}181&20&0\\20&381&-140\\0&-140&181\end{pmatrix},
 \quad R=\begin{pmatrix}12&64&0\\64&-47&0\\0&0&-1\end{pmatrix}.
\]
The leading principal minors of \(K\) are \(181,68561,8861941>0\); exact rational Lyapunov inversion gives
\[
 g_K(R)=\frac{10009002375863}{14618023783997568}>0.
\]
This independently instantiates (3) without the auxiliary \(\eta\)-perturbation. [Symbolic and rational checker](../sims/check-constant-one-phase-agent33.py) verifies the general identity (5), the subquadratic sign polynomial, and this rational value.

## 4. Dimension two: the exact transition at \(p=3\), arbitrary tuple length

We extend the [two-component Pauli support theorem](pauli-subquadratic-agent33.md) to all \(r\ge2\) and all \(1\le p\le3\).

Write the \(r\) Hermitian matrices in Pauli coordinates: their real scalar coefficients form \(a\in\mathbb R^r\) and the vector coefficients form the rows of \(M\in\mathbb R^{r\times3}\). Normalize \(D(H)=I+v\cdot\sigma\) to have half-trace 1. The identities
\[
 v=M^Ta,\quad |a|^2+\|M\|_F^2=1+|v|^2
\]
follow by squaring. Also \(|a|\le1\): if \(|a|>1\), the identities give
\(1+|v|^2\ge |a|^2+|v|^2/|a|^2\), forcing \(|v|\ge |a|>1\), contrary to positivity. Rotate the Cartesian components to \(a=(\rho,0,\ldots,0)^T,\ 0\le\rho\le1\). Put \(b=\sqrt{1-\rho^2}\). The first row of \(M\) is \(l z^T\), where \(l\in[0,1]\), \(z\) a unit vector. The remaining rows are \(b U\), where \(U\in\mathbb R^{(r-1)\times3}\) and \(\|U\|_F^2=1-l^2\). Indeed if \(\rho<1\) the identity gives exactly this normalization; if \(\rho=1\) it forces the remaining rows of \(M\) to vanish, and choose any \(U\) of the stated norm. If \(l=0\), choose arbitrary \(z\). We have \(t=|v|=\rho l\). First treat \(D(H)>0\), so \(t<1\).

Write \(D(H)^{p-2}=\alpha I+\beta z\cdot\sigma\), and \(D(H)^{p-1}=w I+\gamma z\cdot\sigma\), with
\[
 w=\alpha+\beta \rho l,\quad\gamma=\beta+\alpha\rho l,\quad
 \alpha>|\beta|,\quad
 |\beta|/\alpha=\tanh(|p-2|\operatorname{artanh}t).
\]
In the interval \(1\le p\le3\), this last ratio is at most \(t\le l\).

Normalize a nonzero test tuple \(B\) to half-trace 1 of its modulus as well. In its coordinates \(a',M'\), half the left side of (1) is \(d\cdot a'+\langle J,M'\rangle_F\), with \(d=\alpha a+\beta Mz,\ J=\alpha M+\beta a z^T\). The right side divided by two is \(w+\gamma z\cdot (M'^Ta')\).
For \(a'=\rho'e,\ |e|=1\), the normalized matrices \(M'\) are exactly of the form
\(e h'^T+\sqrt{1-(\rho')^2}\,V'\), where \(e^T V'=0,\ |h'|^2+\|V'\|_F^2=1\). This includes both endpoints with the same choices as above. Conversely the Pauli square identities yield \(D(B)=I+\rho'h'\cdot\sigma\succeq0\) for all these coordinates. If \(\rho'=0\), the choice of \(e\) is arbitrary. Maximizing over the unit sphere of \((h',V')\) gives
\[
 d\cdot a'+\sqrt{|J^Te-\rho'\gamma z|^2+(1-(\rho')^2)\|(I-ee^T)J\|_F^2}.
 \tag{6}
\]
Therefore (1) follows if (6) is at most \(w\) for all \(|a'|\le1\). The quantity \(w-d\cdot a'\) is nonnegative since \(w>0\) and
\[
 w^2-|d|^2=b^2[\alpha^2-\beta^2(l^2+|Uz|^2)]\ge0.
\]
The radicand in (6) minus \((w-d\cdot a')^2\) equals
\[
 -(a'-a)^T N(a'-a),\qquad
 N=(\|J\|_F^2-\gamma^2)I-JJ^T+dd^T.
 \tag{7}
\]
For explicit verification let \(k=Uz,\ A=\alpha^2-\beta^2\). Substituting
\(d=(\alpha\rho+\beta l,\beta b k)^T,\ J=((\alpha l+\beta\rho) z^T;\alpha b U)\)
gives
\[
 \|J\|_F^2-\gamma^2=b^2 A,\qquad
 N=\begin{pmatrix}(1-l^2)A&-blA k^T\\
 -blA k&b^2(AI-\alpha^2 UU^T+\beta^2 kk^T)\end{pmatrix}.
\]
The same substitution yields \(wd-\gamma Jz=Na\) and \(\|J\|_F^2-w^2=-a^TNa\), proving (7).
If \(l=1\), then \(U=0\) and \(N\succeq0\). Otherwise put \(c=\beta^2/\alpha^2\le l^2\). The lower Schur complement of the positive first diagonal element is
\[
 b^2\alpha^2\left[(1-c)I-UU^T+\frac{c-l^2}{1-l^2}kk^T\right].
\]
Both \(UU^T\) and \(kk^T\) are at most \((1-l^2)I\); the coefficient of \(kk^T\) is nonpositive. Hence the bracket is at least
\((1-c)-(1-l^2)+(c-l^2)=0\) times the identity. Thus \(N\succeq0\). Equations (6)–(7) prove (1). Restoring scales, applying the summation argument in Section 1, and approximating singular moduli proves \(C_p(m,2,r)=1\) throughout \(1\le p\le3\). At \(p=1\) the trace argument is also immediate.

To prove strict failure for \(p>3\), it suffices to take \(r=2\). Fix \(l\in(0,1)\); choose \(\rho<1\) sufficiently close to 1 that
\(\tanh((p-2)\operatorname{artanh}(\rho l))>l\).
Take the single row of \(U\) perpendicular to \(z\), with norm \(\sqrt{1-l^2}\). Then \(k=0\), and the second diagonal entry of \(N\) equals \(b^2(\alpha^2 l^2-\beta^2)<0\). Pick \(a'=a+\delta e_2\), with \(\delta\ne0\) sufficiently small that \(|a'|<1\). By (7) the radicand is strictly greater than \((w-d\cdot a')^2\). The Cauchy–Schwarz maximizer in (6) is an admissible test tuple, so it strictly violates (1). The directional counterexample mechanism gives \(C_p(2,2,2)>1\), and padding proves it for all \(m,r\ge2\).

## 5. Endpoints and degenerate cases

The trace norm triangle inequality for the rectangular column stacks gives \(C_1=1\) in every dimension. The [positive-map theorem](positive-map-sharp-endpoint-agent33.md) gives \(C_2=1\) in all dimensions, and the [Pauli sharp operator witness](pauli-sharp-endpoint-agent33.md) gives \(C_\infty\ge3/(2\sqrt2)>1\) when \(n,m,r\ge2\). In dimension one the ordinary Euclidean triangle inequality applies. With one summand the ratio is one. For a single Cartesian component, the Hermitian sum \(S\) satisfies \(-D\preceq S\preceq D\), \(D=\sum_i |H_i|\). Thus \(S=D^{1/2}CD^{1/2}\) with a Hermitian contraction \(C\) on the support of \(D\); Hölder proves \(\|S\|_p\le\|D\|_p\). All constants are at least one by choosing a single nonzero tuple. These observations finish the classification.

## Scope

All strict cases use two summands and two Cartesian components, and zero padding. The proof for the finite strict regions does not compute the sharp numerical constant. There is no claim of a complete answer to Problem 1.18 or verified-count increment. The transition \(p=3\) in dimension two is exact and the distinction from dimension three is unconditional within this proof. The algebra and one exact rational instance are reproducible; independent mathematical review and scoped external priority assessment remain needed.
