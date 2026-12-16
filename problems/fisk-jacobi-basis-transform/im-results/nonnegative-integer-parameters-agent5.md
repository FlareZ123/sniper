# Jacobi basis transformation: all nonnegative integer parameter pairs

Agent 5, 2026-12-12. Partial theorem, not a complete parameter classification.

**Source.** M. Chasse, [*Monomial to ultraspherical basis transformation and the zeros of polynomials* (arXiv:1406.6880)](https://arxiv.org/abs/1406.6880), Question 3.3, referring to Fisk Question 40, asks for the parameter pairs for which the Jacobi transformation \(T[x^n]=P_n^{(\alpha,\beta)}(x)/n!\) preserves real-rootedness. This is distinct from the neighboring conjecture about the unscaled transformation and interval-restricted roots. Primary indexed mathematical text was readable; page rendering failed. The arXiv abstract and indexed primary text confirm the title, Question 3.3, and the 3.4 distinction.

**Theorem.** For every pair of nonnegative integers \(\alpha,\beta\), the real linear operator \(T[x^n]=P_n^{(\alpha,\beta)}(x)/n!\) preserves real-rootedness in all degrees. The assertion fails for some admissible Jacobi parameters outside this discrete region: at \((\alpha,\beta)=(-3/4,0)\), \(T[(x-1)^2]\) has discriminant \(-97/128\).

## Proof of preservation

Use \(A=(x-1)/2\), \(B=(x+1)/2\). The classical Jacobi binomial expansion is
\[
 P_n^{(\alpha,\beta)}(x)=
 \sum_{j+k=n}\binom{n+\alpha}{k}\binom{n+\beta}{j}A^jB^k.
\]
Let \(a=\alpha+1,b=\beta+1\), and set \(\gamma_n=(a)_n(b)_n/(n!)^2\), where \((a)_n\) denotes the rising factorial. The binomial coefficients in the sum satisfy
\[
 \frac{\binom{n+\alpha}{k}\binom{n+\beta}{j}}{(n!)^2}
 =\frac{\gamma_n}{j!k!(a)_j(b)_k}.
\]
Thus the transcendental symbol of \(T\) is
\[
 T[e^{-xy}]=\gamma(y\partial_y)
 \big[{}_0F_1(;a;-Ay)\,{}_0F_1(;b;-By)\big],
\]
where \(\gamma(y\partial_y)y^n=\gamma_n y^n\). Since the parameters are nonnegative integers,
\[
 \gamma_n=\frac{1}{\alpha!\beta!}
 \prod_{r=1}^{\alpha}(n+r)\prod_{s=1}^{\beta}(n+s).
\]
In particular the operator on the right is a constant times a finite product of Euler differential factors \(y\partial_y+r\) with positive integer r.

For \(c>0\) the polynomials
\[
 L_{N,c}(v)=\sum_{j=0}^N\binom Nj\frac{(v/N)^j}{(c)_j}
\]
have only strictly negative zeros, being positive multiples of the generalized Laguerre polynomials evaluated at \(-v/N\). They converge locally uniformly to \({}_0F_1(;c;v)\): the bound \(\binom Nj/N^j\le1/j!\) provides an entire majorant. When \(x,y\) lie in the open upper half-plane, both \(A\) and \(B\) lie there, and neither \(Ay\) nor \(By\) can be positive real (the sum of two arguments strictly between zero and pi lies strictly between zero and 2pi). Consequently
\[
 L_{N,a}(-Ay)L_{N,b}(-By)
\]
is a real stable polynomial in two variables. Each Euler factor \(y\partial_y+r\) preserves upper-half-plane stability of the specialized univariate polynomial in y, because it equals \(y^{1-r}\partial_y(y^r f)\); multiplication by \(y^r\) appends roots at zero, Gauss-Lucas keeps the differentiated roots in the closed lower half-plane, and division removes only zeros at zero. It cannot annihilate the nonzero specialized polynomial. Applying all factors therefore produces real stable bivariate polynomials. Since differentiation is continuous for locally uniform convergence of entire functions by Cauchy's formula, their locally uniform limit is exactly \(T[e^{-xy}]\).

The real transcendental symbol characterization of Borcea-Branden for univariate hyperbolicity preservers now gives that T preserves real-rootedness in all degrees. No finite-degree extrapolation is involved.

## Exact obstruction and remaining parameters

For \(\alpha=-3/4,\beta=0\), the Jacobi formula gives
\[
 T[(x-r)^2]=r^2-\frac54rx+\frac34r+
 \frac{117}{256}x^2-\frac{27}{128}x-\frac{43}{256}.
\]
The discriminant is \(-(34r^2+108r-45)/128\); take r=1 to obtain the negative value \(-97/128\). Thus the ordinary Jacobi parameter restriction \(\alpha,\beta>-1\) alone is insufficient. The theorem proves all nonnegative integer pairs but does not characterize arbitrary noninteger parameters. In particular it does not solve Fisk Question 40, nor assert interval preservation for the unscaled transformation.

**Next steps:** determine whether the symbol remains stable for arbitrary nonnegative real parameters, and derive sharp necessary restrictions from degree-two and endpoint-symbol tests. Independent source/priority and proof reviews are required. No original-problem counter increment.

## Exact degree-two parameter region

For real \(\alpha,\beta>-1\), put \(s=\alpha+\beta\) and define
\[
 U=3s^2+9s+4,\qquad
 V=3\alpha^2\beta+2\alpha^2+3\alpha\beta^2+17\alpha\beta+10\alpha+2\beta^2+10\beta+4.
\]
Then T preserves every real-rooted polynomial of degree at most two if and only if either \(U>0,V\ge0\), or \(U=0,\alpha=\beta\).

Indeed the image of \((x-r)^2\) has discriminant
\[
 d(r)=\frac{U}{4}r^2+
 \frac{(\alpha-\beta)(s+3)}2r+
 \frac{(\alpha+2)(\beta+2)(s+3)}{16}.
\]
The discriminant of this quadratic in r is \(-(s+3)(s+4)V/16\). Since the constant term is positive and \(s+3,s+4>0\), the stated conditions are precisely those for \(d(r)\ge0\) at all real r (including the constant and linear degeneracies). It suffices to test repeated input roots: for arbitrary real u,v write \((x-u)(x-v)=(x-r)^2-h^2\), \(r=(u+v)/2,h=(u-v)/2\); as T[1]=1, subtracting \(h^2\) from the constant coefficient increases the output discriminant by \(4Ah^2\), where its quadratic leading coefficient \(A=(s+3)(s+4)/16>0\). Nonzero affine inputs map to nonzero affine outputs since the leading coefficient of \(P_1\) is \((s+2)/2>0\).

In particular, any full preservation result within the admissible Jacobi parameter region requires \(s\ge(-9+\sqrt{33})/6\), along with the additional condition on V above. These explicit obstructions do not establish sufficiency in higher degrees. The formulas were expanded exactly with rational symbolic arithmetic and follow directly from the Jacobi binomial expansion.
