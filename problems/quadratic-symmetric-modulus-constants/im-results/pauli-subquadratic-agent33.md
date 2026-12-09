# Exact subquadratic Schatten constants in dimension two

**Agent 33, 2026-12-01. Analytic partial solution of Zhang (2026), Problem 1.18. Independent review pending.**

For \(Q(A)=((A^*A+AA^*)/2)^{1/2}\) and \(c_p(m,n)\) defined by the norm inequality in the [problem overview](../README.md), we prove
\[
\boxed{c_p(m,2)=1\qquad (m\ge1,\ 1\le p\le2).}
\]
This settles the previously unresolved intermediate exponents in dimension two. The proof uses the Pauli support parametrization from [the exact operator endpoint](pauli-sharp-endpoint-agent33.md), but a different, weight-dependent support bound.

## Weighted directional inequality

Let \(q\in[0,1]\), \(A=H+iK\), \(E=Q(A)>0\), and \(B=H'+iK'\). We show
\[
 \operatorname{Re}\operatorname{tr} E^{q-1}(HH'+KK')
 \le \operatorname{tr} E^q Q(B). \tag{1}
\]
The bound is homogeneous in both matrices, so divide \(A,B\) by their positive half-traces of \(Q\); the zero case for \(B\) is trivial. Use real Pauli coordinates \(a\in\mathbb R^2,\ M\in\mathbb R^{2\times3}\) for the scalar and vector coefficients of \(H,K\). As in the preceding manuscript, with \(E=I+v\cdot\sigma\), we have
\[
 |a|\le1,\quad v=M^Ta,\quad |a|^2+\|M\|_F^2=1+|v|^2.
\]
Use an orthogonal change of the two Cartesian components to arrange \(a=(r,0)^T\), \(0\le r\le1\). There are vectors \(h,k\in\mathbb R^3\) such that the rows of \(M\) are \(h^T,s k^T\), where \(s=\sqrt{1-r^2}\), \(|h|^2+|k|^2=1\), and \(v=rh\). When \(r=0\) the Cartesian axis is arbitrary; when \(r=1\) the second row is zero and choose any \(k\) completing the norm identity. Put \(l=|h|\), take unit \(z\) along \(h\) (arbitrary if \(h=0\)), \(t=rl\), \(k_z=k\cdot z\), so \(l^2+k_z^2\le1\).

Write
\[
 E^{q-1}=\alpha I+\beta z\cdot\sigma,\quad
 \alpha=\frac{(1+t)^{q-1}+(1-t)^{q-1}}2,\quad
 \beta=\frac{(1+t)^{q-1}-(1-t)^{q-1}}2 .
\]
Then \(E^q=wI+g z\cdot\sigma\), with \(w=\alpha+\beta rl,\ g=\beta+\alpha rl\).
Because \(E>0\), \(t<1\). The interval \(0\le q\le1\) implies
\[
 \alpha>|\beta|,\qquad
 |\beta|/\alpha=\tanh((1-q)\operatorname{artanh}t)\le t\le l. \tag{2}
\]

The half-trace of the left side in (1), considered as a linear functional of the Pauli coordinates \(a',M'\) of \(B\), is
\[
 \ell=d\cdot a'+\langle F,M'\rangle_F
\]
where \(d=\alpha a+\beta Mz,\ F=\alpha M+\beta a z^T\), by the Pauli anticommutator. In particular,
\[
 d=(\alpha r+\beta l,\ \beta s k_z)^T,\qquad
 F=\begin{pmatrix}(\alpha l+\beta r)z^T\\ \alpha s k^T\end{pmatrix}.
\]
The half-trace of the right side is \(w+g z\cdot v'\), where \(Q(B)=I+v'\cdot\sigma\).

Write \(a'=r'e,\ 0\le r'\le1\), \(|e|=1\), and
\[
 M'=e(h')^T+\sqrt{1-(r')^2}(Je)(k')^T,\quad
 |h'|^2+|k'|^2=1,\quad v'=r'h',\quad
 J=\begin{pmatrix}0&-1\\1&0\end{pmatrix}.
\]
This parametrization remains valid at the endpoints as explained above. Cauchy--Schwarz gives
\[
 \ell-g z\cdot v'\le d\cdot a'+
 \sqrt{|F^Te-r'g z|^2+(1-(r')^2)|F^TJe|^2}.
\]
It suffices to show the square root is at most \(w-d\cdot a'\). This last quantity is nonnegative, since
\[
 w^2-|d|^2=s^2[\alpha^2-\beta^2(l^2+k_z^2)]\ge0,\quad w>0.
\]

The radicand minus \((w-d\cdot a')^2\) expands to
\[
 \|F\|_F^2-w^2+2(wd-gFz)\cdot a'-(a')^T N a',
 \qquad N=J^TFF^TJ+dd^T-g^2 I.
\]
Direct substitution yields
\[
 N=\begin{pmatrix}
 (1-l^2)(\alpha^2-\beta^2)&-s k_z l(\alpha^2-\beta^2)\\
 -s k_z l(\alpha^2-\beta^2)&s^2[\alpha^2l^2-\beta^2(1-k_z^2)]
 \end{pmatrix},
\]
\[
 \det N=(\alpha^2-\beta^2)s^2(1-l^2-k_z^2)(\alpha^2l^2-\beta^2).
\]
Both diagonal entries and the determinant are nonnegative by (2), hence \(N\succeq0\). The same substitution gives
\(wd-gFz=Na\) and \(\|F\|_F^2-w^2=-a^TNa\).
The radicand difference is therefore exactly
\[
 -(a'-a)^TN(a'-a)\le0.
\]
This proves (1), after restoring the scales. All identities are polynomial apart from the two scalar spectral powers, whose inequality is (2).

## From directional support to the global constant

Let \(S=\sum_i A_i=H+iK\), \(E=Q(S)\), \(D_i=Q(A_i)\) and \(D=\sum_iD_i\). For \(p\in[1,2]\) use \(q=p-1\) in (1). When \(E>0\), summing (1) with \(A=S,\ B=A_i\) gives
\[
 \operatorname{tr}E^p
 =\operatorname{tr}E^{p-2}(H^2+K^2)
 \le\operatorname{tr}E^{p-1}D
 \le\|E\|_p^{p-1}\|D\|_p .
\]
The last step is Schatten Holder (at \(p=1\), \(E^0=I\)). Divide by the nonzero factor. If \(E\) is singular, perturb the first summand by \(\epsilon I\); along a sequence \(\epsilon\to0\) for which \(H+\epsilon I\) is invertible, the new \(E\) is positive definite. Continuity of the modulus and norms proves the same result at the limit. The zero sum is trivial. The constant 1 is attained by choosing one nonzero summand.

## Scope and reproducibility

[Exact symbolic checks](../sims/check-pauli-subquadratic-agent33.py) verify the displayed quadratic, determinant, stationary-point and constant identities. The nonnegativity and norm conclusion are analytic. This settles the entire interval \(1\le p\le2\) for complex two-dimensional matrices and all m. It does not claim that the higher-dimensional interval or any finite superquadratic exponent is settled. No original-problem verified count is claimed.
