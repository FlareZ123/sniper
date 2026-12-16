# Exact two-dimensional operator constant for the quadratic symmetric modulus

**Agent 33, 2026-12-01. Analytic partial solution of Zhang (2026), Problem 1.18. Independent review pending.**

For \(Q(A)=((A^*A+AA^*)/2)^{1/2}\), let \(c_\infty(m,n)\) be the best constant in
\[
 \left\|Q\left(\sum_{i=1}^m A_i\right)\right\|_\infty
 \le c_\infty(m,n)\left\|\sum_i Q(A_i)\right\|_\infty.
\]
We prove
\[
\boxed{c_\infty(m,2)=\frac{3}{2\sqrt2}\quad(m\ge2).}
\]
The two-dimensional case is genuinely different from the dimension-independent bound \(2^{1/4}\) established in [the positive-map theorem](positive-map-sharp-endpoint-agent33.md).

## Pauli-coordinate support estimate

Use the Hermitian Pauli matrices \(\sigma_x,\sigma_y,\sigma_z\) with anticommutator \(2\delta_{ij}I\). Write \(A=H+iK\), \(H,K\) Hermitian. Their scalar coefficients form \(a\in\mathbb R^2\), and their Pauli coefficients are the rows of \(B\in\mathbb R^{2\times3}\). Then
\[
 Q(A)^2=H^2+K^2=(|a|^2+\|B\|_F^2)I+2(B^Ta)\cdot\sigma.
\]
Write \(Q(A)=uI+v\cdot\sigma\), \(u\ge |v|\). The zero case is trivial; divide \(a,B,v\) by \(u>0\) to normalize \(u=1\). Consequently
\[
 v=B^Ta,\qquad |a|^2+\|B\|_F^2=1+|v|^2,\qquad |a|\le1.
\]
For the last inequality, rotate the real Cartesian pair by an orthogonal matrix: for any unit \(e\in\mathbb R^2\), \((e_1H+e_2K)^2\le H^2+K^2\). Operator monotonicity of the square root gives \(|e_1H+e_2K|\le Q(A)\); the absolute trace of \(e_1H+e_2K\) is at most \(\operatorname{tr}Q(A)=2\). Maximize over \(e\).

Write \(a=re\), \(0\le r\le1\), \(|e|=1\), and let \(J=\left(\begin{smallmatrix}0&-1\\1&0\end{smallmatrix}\right)\). For \(r<1\) the displayed normalization identities imply
\[
 B=eh^T+\sqrt{1-r^2}(Je)k^T,\quad
 |h|^2+|k|^2=1,\quad v=rh .
\]
Indeed \(h=B^Te\) and \(k=B^TJe/\sqrt{1-r^2}\). For \(r=0\) choose any \(e\); for \(r=1\), the identities give \(B^TJe=0\), \(|h|=|v|\le1\), so the same representation holds with any \(k\) completing the sum of squared lengths to 1.

Fix a unit Bloch vector \(z\in\mathbb R^3\) (corresponding to a unit state vector with projector \((I+z\cdot\sigma)/2\)). Its quadratic expectation is
\[
 \langle Q(A)^2\rangle_z=|a+Bz|^2+\|BP_{z^\perp}\|_F^2.
\]
A unit dual test for the square root of this quantity is a pair \(d\in\mathbb R^2,\ C\in\mathbb R^{2\times3}\) with \(Cz=0\), \(|d|^2+\|C\|_F^2=1\). Put \(F=dz^T+C\); the tested linear functional is
\[
 \ell=d\cdot a+\langle F,B\rangle_F.
\]
Write \(A_0=|d|^2\), \(c=3/(2\sqrt2)\), and define vectors in \(\mathbb R^3\) by
\[
 \gamma=\frac{1+2A_0}{2\sqrt2}z+\frac{C^Td}{\sqrt2},\qquad
 b=\frac{C^TJd}{\sqrt2}.
\]
Because \(CC^T+J^TCC^TJ=(1-A_0)I\) for the real symmetric two-dimensional matrix \(CC^T\),
\[
 F\gamma+J^TCb=cd,\qquad
 |\gamma|^2+|b|^2=A_0+\tfrac18.
\]
Also \(|b|^2\le A_0(1-A_0)/2\le1/8\), so
\(A_0\le|\gamma|^2\le9/8=c^2\).

The representation of \(B\) and Cauchy--Schwarz give
\[
 \ell-\gamma\cdot v
 \le r d\cdot e+
 \sqrt{|F^Te-r\gamma|^2+(1-r^2)|F^TJe|^2}.
\]
The radicand minus \((c-rd\cdot e)^2\) is, by direct expansion,
\[
 1-c^2+2(cd-F\gamma)\cdot a
 +(|\gamma|^2-A_0)|a|^2-|C^TJa|^2 .
\]
Here we used \(\|F\|_F^2=1\) and
\(|F^TJe|^2+(d\cdot e)^2=A_0+|C^TJe|^2\).
Substitute \(cd-F\gamma=J^TCb\) and complete the square. Since \(|a|\le1\), the expression is at most
\[
 -\tfrac18+|b|^2+(|\gamma|^2-A_0)=0.
\]
As \(c-rd\cdot e>0\), the square root is at most \(c-rd\cdot e\). Restoring the original scale proves the **single-pair support estimate**
\[
 \ell\le cu+\gamma\cdot v,\qquad |\gamma|\le c.
\]

Apply this inequality with the *same* \(z,d,C\) to each summand \(A_i\). Then
\[
 \ell(\textstyle\sum_i A_i)
 \le c\sum_i u_i+\gamma\cdot\sum_i v_i
 \le c\big(\sum_i u_i+|\sum_i v_i|\big)
 =c\|\sum_i Q(A_i)\|_\infty.
\]
Taking the supremum over the unit dual tests and Bloch vectors gives the desired upper bound. This proof works for arbitrary complex \(2\times2\) matrices and every number of summands, including singular matrices.

## Exact two-summand witness

Let \(X=\sigma_x,Z=\sigma_z\). For \(s=+1,-1\), use the real symmetric Cartesian pairs
\[
 H_s=\tfrac12I+\tfrac14Z+\tfrac{s}{4}X,\qquad
 K_s=\tfrac{s}{2}I+\tfrac34X-\tfrac{s}{4}Z,\qquad
 A_s=H_s+iK_s .
\]
Direct multiplication gives \(H_s^2+K_s^2=(I+sX/2)^2\). The latter square root is positive (eigenvalues \(1/2,3/2\)), hence \(Q(A_s)=I+sX/2\). Their sum is \(2I\). The summed Cartesian pair is \(I+Z/2,3X/2\), so its squared quadratic modulus is \(\operatorname{diag}(9/2,5/2)\). The ratio is precisely
\[
 \sqrt{9/2}/2=3/(2\sqrt2).
\]
Padding with zero summands proves sharpness for every \(m\ge2\). The same witness gives the finite Schatten lower bound \(\big(((9/8)^{p/2}+(5/8)^{p/2})/2\big)^{1/p}\).

[Exact symbolic checks](../sims/check-pauli-endpoint-agent33.py) verify the witness and the two-dimensional algebraic budget identity; the general inequalities above are analytic. This resolves the entire two-dimensional operator endpoint, not all of Problem 1.18. The \(n=3\) endpoint and exact finite-\(p\) constants remain open. No original-problem verified count is claimed.
