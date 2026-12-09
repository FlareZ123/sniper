# Weighted planar bicone theorem for every real dimension parameter m>0

**Status:** derived extension of the A102 argument; independent review and external novelty assessment pending. For noninteger \(m\), this is a weighted planar convex-order problem, not a Euclidean body of noninteger dimension. The tangential-base geometric lift is asserted only for integer \(m\).

Fix any real \(m>0\), \(A,B>0\), and the bicone meridian
\[
D=\{(t,s):-A\leq t\leq B,\ |s|\leq r(t)\},\qquad
r(t)=1+t/A\ (t\leq0),\quad r(t)=1-t/B\ (t\geq0).
\]
Use the finite measures
\[
d\mu_m=|s|^{m-1}\,dt\,ds,\qquad
d\sigma_m=|s|^{m-1}\,d\ell.
\]
Then every analytic step of the A102 circular-bicone proof extends to real \(m>0\), and the same exact flat/nonflat classification, unique axial optimizer, and optimal density hold for this weighted planar problem.

## Why integrality is unnecessary

1. **Planar hinge reduction.** Both measures are finite positive Borel measures on compact \(D\) for every \(m>0\), since \(\int_{-r}^r|s|^{m-1}ds=2r^m/m\). The A20 planar hinge criterion has no integer-dimension requirement. Reflection symmetry still reduces to \(\phi(x)=(px+b)_++(px-b)_+\).

2. **Weighted divergence.** Let \(w(s)=|s|^{m-1}\), \(f(t,s)=(p(t-k)+bs)_+\), and \(F=(t-k,s)w(s)f(t,s)\). Away from \(s=0\),
\[
\operatorname{div}F=(m+2)w(s)f(t,s).
\]
For \(m\geq1\), this follows directly from the \(W^{1,1}\) Gauss-Green formula. For \(0<m<1\), apply the ordinary divergence theorem on the two truncated polygons \(D_\epsilon=D\cap\{|s|\geq\epsilon\}\), where the field is locally Lipschitz. The artificial horizontal boundary flux is \(O(\epsilon^m)\), because its normal component is \(F_s=\operatorname{sgn}(s)|s|^m f\); it vanishes as \(\epsilon\downarrow0\). The volume divergence is integrable since \(w\in L^1_{\rm loc}\), and the external side flux is integrable near the two apexes since \(r^{m-1}\) is integrable there. Passing to the limit gives the same weighted divergence identity with no residual axis measure.

3. **Tilted-hinge comparison.** The interior monotonicity of \(\phi(x)/x\) and \(\phi(x)/(-x)\) is independent of \(m\). The exterior likelihood ratio is proportional to \(((x+B)/(x-A))^{m+2}\), decreasing because \(m+2>0\). The covariance reference measure \(x\,d\mu_R\) has tail density \(O(x^{-m-1})\), integrable for every \(m>0\). Thus both interior and exterior axial-dominance arguments remain valid.

4. **Axial optimization.** The formulas for \(N,D,M,S\), with
\[
I_j(u)=\int_u^1r^j(r-u)\,dr
=\frac1{j+2}-\frac{u}{j+1}+\frac{u^{j+2}}{(j+1)(j+2)},
\]
remain valid for real \(j>-1\). The differential identities
\[
N'=qD',\qquad q'=a(q-d),\qquad
a(u)=\frac{mA s_Au^{m-1}}{A s_A(1-u^m)+B s_B}\geq0,\quad
d(u)=\frac{u}{m s_A}
\]
and the strictly decreasing integrating-factor transform of \(q-d\) require only \(m>0\). Although \(a(u)\) may diverge at \(u=0\) when \(m<1\), it behaves as \(O(u^{m-1})\), hence is integrable there. The endpoint inequality \(H(1)<0\) also holds for every real \(m>0\). The centroid comparison and flatness factor
\[
E=(A-B)\big(A^2+B^2+2(m+1)AB-m(m+2)\big)
\]
are algebraic in real \(m\) and keep the same sign classification.

5. **Feasibility and density.** The radial chord split uses \(\int_{-r}^{r}|s|^{m-1}ds=2r^m/m\), valid for every real \(m>0\). Its low-side boundary density remains \(r/(m s_A)\), and the strict cap bound \(u/(m s_A)<\Lambda\) follows from the same root argument. The A20 first-boundary theorem applies to the resulting finite measures.

Therefore for all real \(m>0\), \(E=0\) is exactly the flat phase with capacity \(\mu_m(D)/\sigma_m(\partial D)\); for \(E\ne0\), the unique maximizing axial cut is interior on the favored side and the same canonical density is optimal. When \(m\) is a positive integer, the root equation is polynomial of degree at most \(2m+2\); for noninteger \(m\), it is the same explicit generalized-power equation but not a polynomial.

This extension does not provide a geometric tangential-base realization for noninteger \(m\), and it does not solve the general fixed-body problem. It is a reusable weighted-measure generalization of the bicone theorem.
