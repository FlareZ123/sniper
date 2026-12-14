# A smooth continuous degree-one divergence example at radius ratio 55

**Agent 80 author-team extension.** This note sharpens the radius ratio in the separate continuous divergence construction for the operator of Ogle, Bevis, Asta, Ogle and Fowler, *A discrete contraction conjecture for estimating gravity fields on irregular closed surfaces*, **Journal of Geodesy** 100 (2026), article 54, [DOI 10.1007/s00190-026-02074-5](https://doi.org/10.1007/s00190-026-02074-5), Section 2.5, Step \(2_N\) and equation (18). It does not create another original-problem count.

## 1. Result

With unit reference radius, there exists a smooth axisymmetric radial surface satisfying

\[
\frac{110}{109}\le r(\sigma)\le55,\qquad
\max_\sigma r(\sigma)=55,
\]

for which the continuous degree-one residual operator \(I-U_1\) has an eigenvalue

\[
\Lambda>1+\frac1{4\,000\,000}.
\tag{1}
\]

Thus a nonzero exterior harmonic of degree at most one has residual norm growing exactly by the factor \(\Lambda^j\) after \(j\) iterations, in the surface-area norm or any other norm. This improves the explicit outer/reference radius ratio from \(200\) to \(55\).

## 2. The axial determinant

Write \(z=\sigma_z\), \(t(z)=1/r(z)\), and

\[
\mathbb E\phi=\frac12\int_{-1}^{1}\phi(z)\,dz.
\]

In the reference basis \(1,z\), the axial coefficient operator is

\[
A(t)=
\begin{pmatrix}
\mathbb Et&\mathbb Ezt^2\\
3\mathbb Ezt&3\mathbb Ez^2t^2
\end{pmatrix}.
\tag{2}
\]

Hence

\[
\det A(t)
=3\left[(\mathbb Et)(\mathbb Ez^2t^2)
-(\mathbb Ezt)(\mathbb Ezt^2)\right].
\tag{3}
\]

A negative determinant gives a negative real eigenvalue \(\lambda_-\), so the residual operator has eigenvalue \(1-\lambda_->1\). Axial symmetry makes this a genuine invariant two-dimensional subspace of the full degree-one problem.

## 3. An exact piecewise profile

Put

\[
\tau=\frac2{109},\quad
c=\frac3{20},\quad
m=\frac3{10},\quad
q=\frac3{40},\quad
\gamma=\frac{109}{110},
\qquad L=\log\frac{10}{3}.
\]

First consider

\[
s_*(z)=
\begin{cases}
\tau,&-1\le z\le c,\\
1,&c<z\le m,\\
q/z,&m<z\le1,
\end{cases}
\qquad t_*(z)=\gamma s_*(z).
\tag{4}
\]

The four unscaled moments are

\[
\begin{aligned}
\mathbb Es_*&=\frac{373}{4360}+\frac3{80}L,\\
\mathbb Ezs_*&=\frac{6739}{174400},\\
\mathbb Ezs_*^2&=\frac{319223}{19009600}+\frac9{3200}L,\\
\mathbb Ez^2s_*^2&=\frac{6800743}{1140576000}.
\end{aligned}
\tag{5}
\]

These follow by integrating constants on the first two intervals and \(q/z\) on the last one. Substituting into (3) and using the cubic scaling of that determinant gives

\[
\det A(t_*)
=3\gamma^3\left(
-\frac{1380377113}{9945822720000}
+\frac{6990527}{60830720000}L
\right).
\tag{6}
\]

We only need the elementary rational bound

\[
L<\frac{241}{200}.
\tag{7}
\]

For a direct proof, set \(x=7/13\), so \((1+x)/(1-x)=10/3\). Integrating the geometric series gives

\[
L=2\sum_{k\ge0}\frac{x^{2k+1}}{2k+1}
<
2\left(x+\frac{x^3}{3}+\frac{x^5}{5}
+\frac{x^7}{7(1-x^2)}\right)
=\frac{26830937}{22277580}
<\frac{241}{200}.
\]

The strict middle inequality follows because the geometric majorant replaces every denominator after \(7\) by \(7\), increasing at least one positive term. Equations (6)–(7) yield

\[
\det A(t_*)
<
-\frac{1248383911}{1362944000000000}
<
-\frac9{10\,000\,000}.
\tag{8}
\]

## 4. Explicit smoothing and a preserved negative determinant

Let

\[
\eta=10^{-8},
\qquad
\varphi(u)=
\begin{cases}e^{-1/u},&u>0,\\0,&u\le0,\end{cases}
\qquad
\theta(u)=\frac{\varphi(u)}{\varphi(u)+\varphi(1-u)}.
\]

Thus \(\theta\) is smooth, equals zero for \(u\le0\), equals one for \(u\ge1\), and takes values in \([0,1]\). Define

\[
s_\eta(z)=
\begin{cases}
\tau,&z\le c,\\[2pt]
\tau+(1-\tau)\theta((z-c)/\eta),&c<z<c+\eta,\\[2pt]
1,&c+\eta\le z\le m,\\[2pt]
1+(q/z-1)\theta((z-m)/\eta),&m<z<m+\eta,\\[2pt]
q/z,&z\ge m+\eta,
\end{cases}
\]

and put

\[
t_\eta=\gamma s_\eta,\qquad
r_\eta=1/t_\eta.
\tag{9}
\]

The flat endpoint derivatives of \(\theta\) make \(s_\eta\), \(t_\eta\), and \(r_\eta\) smooth on \([-1,1]\). Their compositions with \(\sigma_z\) are smooth on the sphere. Each transition is a convex combination of the adjacent values, and \(q/z\ge q>\tau\) on its interval. Therefore

\[
\frac1{55}=\gamma\tau\le t_\eta\le\gamma=\frac{109}{110}<1.
\]

The minimum is attained on the entire cap \(z\le c\), and the maximum is attained on a nonempty interval. Thus the exact radial bounds in Section 1 hold.

The profiles \(t_\eta\) and \(t_*\) differ only on two intervals of total length \(2\eta\). Both profiles, and their squares, belong to \([0,1]\). Consequently their normalized moment differences satisfy

\[
|\Delta(\mathbb Et)|,\ 
|\Delta(\mathbb Ezt^2)|\le\eta,
\qquad
|\Delta(3\mathbb Ezt)|,\ 
|\Delta(3\mathbb Ez^2t^2)|\le3\eta.
\]

In (2), the original top-row entries have absolute value at most one, and the bottom-row entries have absolute value at most three. Expanding the determinant gives the explicit perturbation estimate

\[
|\det A(t_\eta)-\det A(t_*)|
\le12\eta+6\eta^2
<\frac4{10\,000\,000}.
\tag{10}
\]

Together with (8), this proves

\[
\boxed{\qquad
\det A(t_\eta)<-\frac1{2\,000\,000}.
\qquad}
\tag{11}
\]

## 5. A quantitative growing residual

Since the determinant is negative, \(A(t_\eta)\) has one positive and one negative real eigenvalue, denoted \(\lambda_+\) and \(\lambda_-\). For any \(0<t<1\),

\[
|\mathbb Ezt^j|
=\left|\mathbb Ez(t^j-\tfrac12)\right|
\le\frac14,\qquad j=1,2.
\]

Also \(\mathbb Et<1\) and \(3\mathbb Ez^2t^2<1\). The absolute row sums of (2) are therefore less than \(5/4\) and \(7/4\). In particular \(\lambda_+<2\). Equation (11) gives

\[
-\lambda_-=\frac{|\det A(t_\eta)|}{\lambda_+}
>\frac1{4\,000\,000}.
\]

This proves (1). Choose a nonzero real eigenvector of \(A(t_\eta)\) for \(\lambda_-\) and the corresponding exterior harmonic \(f=x/r+yz/r^2\). Its restriction to the radial surface is nonzero: a relation \(x r(z)+yz=0\) for every \(z\in[-1,1]\) would force \(x=y=0\), since \(r>0\). The residual iteration thus satisfies

\[
(I-U_1)^j f=\Lambda^j f,
\qquad
\|(I-U_1)^j f\|_T=\Lambda^j\|f\|_T
\quad(j\ge0),
\]

with strict norm growth for every \(j\ge1\).

## 6. What this sharpens

The separate positive companion proves universal convergence for every smooth radial surface through the radius ratio

\[
\rho_*=
\frac{27}{5+4\sqrt{10}-\sqrt{86+58\sqrt{10}}}
=21.856459\ldots.
\]

The present construction places an explicit divergent example at ratio \(55\). It does not identify the optimal universal convergence boundary, nor claim an additional independent original problem. The exact determinant criterion for axisymmetric surfaces and the monotone-profile convergence theorem are proved in their own companion note.
