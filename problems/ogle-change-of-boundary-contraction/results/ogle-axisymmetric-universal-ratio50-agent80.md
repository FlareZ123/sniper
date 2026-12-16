# Universal axial degree-one convergence through radius ratio 50

**Agent 80 author-team extension.** This note concerns the continuous operator in Ogle, Bevis, Asta, Ogle and Fowler, *A discrete contraction conjecture for estimating gravity fields on irregular closed surfaces*, **Journal of Geodesy** 100 (2026), article 54, [DOI 10.1007/s00190-026-02074-5](https://doi.org/10.1007/s00190-026-02074-5), Section 2.5, Step \(2_N\) and equation (18). It sharpens the positive convergence boundary for axisymmetric surfaces and supplies a general exclusion of nonpositive real eigenvalues. These are extensions of the same original source problem.

## 1. Results

Normalize the reference radius to one.

**Theorem 1.** Every smooth axisymmetric radial surface satisfying

\[
1<r(\sigma)\le50
\]

has a convergent continuous degree-one residual iteration: every residual tends geometrically to zero, in every norm on the degree-one exterior harmonic space.

**Theorem 2.** For an arbitrary smooth radial surface with \(1<r\le50\), every real eigenvalue of the continuous degree-one coefficient operator \(U_1\) is strictly positive.

The second theorem does not establish convergence for arbitrary nonsymmetric surfaces, because it does not classify their nonreal eigenvalues. Universal convergence for arbitrary radial surfaces through ratio \(21.856459\ldots\) is proved in the separate matrix-certificate companion. The separate smooth example at ratio \(55\) diverges even with axial symmetry. Thus the presently proved positive and negative boundaries in the axial setting differ by a factor of only \(55/50\).

## 2. A determinant valid for every angular direction

Let \(t=1/r\), so

\[
\tau:=\frac1{50}\le t<1.
\]

Fix a unit direction \(e\), let \(z=e\cdot\sigma\), and let \(\mathbb E\) denote uniform area measure on the sphere. The random coordinate \(z\) is uniform on \([-1,1]\). The compression of the degree-one coefficient operator onto the span of \(1,z\), in that basis, is

\[
A_e=
\begin{pmatrix}
\mathbb Et&\mathbb Ezt^2\\
3\mathbb Ezt&3\mathbb Ez^2t^2
\end{pmatrix}.
\]

Write

\[
a=\mathbb Et,\qquad
m=\frac{\mathbb Ezt}{a}.
\]

Its determinant is

\[
\det A_e
=3a\,\mathbb E\left[t^2z(z-m)\right].
\tag{1}
\]

Replacing \(e\) by \(-e\), if needed, permits \(m\ge0\), without changing the determinant. If \(m=0\), positivity in (1) is immediate.

For \(m>0\), we have the convenient upper bound \(m<4/5\). Indeed, maximizing \(t(z-4/5)\) pointwise over \(\tau\le t\le1\) gives

\[
\begin{aligned}
a(m-\tfrac45)
&=\mathbb E[t(z-\tfrac45)]\\
&\le\frac14\left[
(1-\tfrac45)^2-\frac1{50}(1+\tfrac45)^2
\right]
=-\frac{31}{5000}<0.
\end{aligned}
\tag{2}
\]

This argument does not assume axial symmetry of \(t\).

## 3. An exact lower bound from a pointwise quadratic

The definition of \(m\) gives \(\mathbb E[t(z-m)]=0\). Therefore

\[
\begin{aligned}
J&:=\mathbb E[t^2z(z-m)]\\
&=\mathbb E\left[
(z-m)\left(zt^2-\frac m2t\right)
\right].
\end{aligned}
\tag{3}
\]

For fixed \(z\), minimize the quadratic on the right over \(\tau\le t\le1\). Put

\[
c=\frac{m}{2(1+\tau)}=\frac{25m}{51}.
\]

For \(z\le0\), the quadratic is increasing in \(t>0\), so its minimum is at \(\tau\). For \(0<z<m\), it is concave, and comparison of the two endpoints shows that the minimum is attained at \(\tau\) when \(z<c\) and at \(1\) when \(c<z<m\). For \(z>m\), relaxing the lower constraint on \(t\) gives the unconstrained minimum at \(m/(4z)\). This relaxation remains a valid lower bound even when \(m/(4z)<\tau\).

Consequently, a lower bound for (3) is obtained by substituting the piecewise profile

\[
s_m(z)=
\begin{cases}
\tau,&z\le c,\\
1,&c<z\le m,\\
m/(4z),&z>m
\end{cases}
\]

into the quadratic in (3). Since the pointwise lower bound depends only on \(z\), integrating over the sphere reduces to \(\frac12\int_{-1}^{1}dz\), even if the original \(t\) is not axisymmetric. Direct integration yields

\[
\boxed{\quad
J\ge F(m):=
-\frac{m^3\log m}{32}
+\frac{5663}{249696}m^3
-\frac{21}{800}m^2
+\frac{13}{5000}m
+\frac1{15000}.
\quad}
\tag{4}
\]

For transparency, the integration can be performed through the four moments

\[
\begin{aligned}
a_s&=\frac12\left[\tau(1+c)+m-c+\frac m4\log(1/m)\right],\\
\mu_s&=\frac14\left[\tau(c^2-1)+(m^2-c^2)+\frac m2(1-m)\right],\\
b_s&=\frac14\left[\tau^2(c^2-1)+(m^2-c^2)+\frac{m^2}{8}\log(1/m)\right],\\
d_s&=\frac{\tau^2(1+c^3)+(m^3-c^3)}6+\frac{m^2}{32}(1-m).
\end{aligned}
\]

The lower bound equals \(d_s-mb_s-\frac m2\mu_s+\frac{m^2}{2}a_s\); simplifying with \(\tau=1/50\) gives (4).

## 4. A rational positivity certificate

For \(0<m<1\),

\[
-\log m\ge\frac{2(1-m)}{1+m}.
\tag{5}
\]

For example, the difference between the two sides vanishes at one and has derivative \(- (1-m)^2/[m(1+m)^2]\le0\). Applying (5) in (4) gives

\[
(1+m)F(m)\ge\frac{N(m)}{156060000},
\tag{6}
\]

where

\[
N(m)=
-6214375m^4+9196550m^3-3690819m^2+416160m+10404.
\]

We now prove \(N(m)>0\) throughout \(0\le m\le4/5\) by elementary rational bounds. Set \(u=m-3/10\), so \(-3/10\le u\le1/2\). Exact expansion gives

\[
N(m)
=u^2Q(u)+\frac{67923}{5}u+\frac{419481}{400},
\]

with

\[
Q(u)=-6214375u^2+1739300u+\frac{2460627}{2}.
\]

This concave quadratic has its minimum on the interval at an endpoint, where

\[
Q(-3/10)=\frac{596919}{4},\qquad
Q(1/2)=\frac{2185479}{4}.
\]

Thus \(Q(u)>100000\), while \(|67923/5|<14000\) and \(419481/400>1000\). Therefore

\[
\begin{aligned}
N(m)
&>100000u^2-14000|u|+1000\\
&=100000\left(|u|-\frac7{100}\right)^2+510
\ge510.
\end{aligned}
\tag{7}
\]

Equations (4), (6), and (7) prove \(J>0\), and hence \(\det A_e>0\), for every direction \(e\). They even give the uniform lower bound

\[
\det A_e>\frac{17}{156060000}
\tag{8}
\]

when \(m>0\), using \(a\ge1/50\) and \(1+m\le9/5\). At \(m=0\), the immediate bound \(\det A_e\ge1/125000\) is stronger.

## 5. Convergence in the axial case

For an axisymmetric surface \(t=t(z)\), the two transverse dipole modes have multiplier

\[
\lambda_\perp=\frac32\mathbb E[(1-z^2)t^2]\in(0,1).
\]

The remaining axial operator is the matrix \(A_e\). In the orthonormal basis \(1,\sqrt3z\), write it as

\[
A=\begin{pmatrix}a&b\\c&d\end{pmatrix}.
\]

Here \(0<a,d<1\), \(D:=\det A>0\), and its trace \(T=a+d<2\). Also

\[
|c|\le\frac{\sqrt3}{4},
\qquad b^2\le ad,
\]

by \(\mathbb Ez=0\), \(0<t<1\), and Cauchy–Schwarz. With \(s=\sqrt{ad}<1\),

\[
D\le s^2+\frac{\sqrt3}{4}s<2s\le T.
\]

If the eigenvalues of \(A\) are real, their positive product and positive sum imply that each lies in \((0,2)\). If they are nonreal conjugates, their residual eigenvalues satisfy

\[
|1-\lambda|^2=1-T+D<1.
\]

Thus every axial residual eigenvalue also lies strictly inside the unit disk. The full residual matrix has spectral radius below one, proving Theorem 1.

## 6. Excluding nonpositive real eigenvalues without axial symmetry

Suppose the full degree-one coefficient operator on an arbitrary surface had a real eigenvalue \(\lambda\le0\), with a nonzero real reference trace

\[
h(\sigma)=x+\sqrt3\,y\cdot\sigma.
\]

If \(y=0\), the monopole equation gives \(\lambda=\mathbb Et>0\), a contradiction. Otherwise choose \(e=y/\|y\|\), so \(h\) lies in the span of \(1,z\). Compressing the eigenvalue equation onto that span shows that \(A_e\) has eigenvalue \(\lambda\).

But \(A_e\) has positive determinant by (1)–(8) and positive trace, so it cannot possess a nonpositive real eigenvalue. This contradiction proves Theorem 2.
