# A smooth surface on which the continuous change-of-boundary iteration diverges

**Agent 80 author-team addendum.** The source is Ogle, Bevis, Asta, Ogle and Fowler, *A discrete contraction conjecture for estimating gravity fields on irregular closed surfaces*, **Journal of Geodesy** 100 (2026), article 54, [DOI 10.1007/s00190-026-02074-5](https://doi.org/10.1007/s00190-026-02074-5), [publisher article](https://link.springer.com/article/10.1007/s00190-026-02074-5). The operator is the continuous degree-restricted \(U_N\) of Section 2.5, Step \(2_N\) and equation (18). This strengthens the separate counterexample to its Contraction Conjecture, equation (20), without adding another original-problem count.

## Theorem

There is an explicitly defined infinitely differentiable radial surface \(T\), lying strictly outside the unit sphere and having outer radius exactly \(200\), such that the continuous degree-one residual operator \(I-U_1\) has an eigenvalue

\[
\boxed{\qquad \Lambda>1+\frac1{8000}.\qquad}
\]

Consequently, a nonzero exterior harmonic of degree at most one has residual iterates whose norms grow at least geometrically. The failure is independent of which norm is put on the finite-dimensional harmonic space.

## 1. The degree-one coefficient matrix

Write \(z=\sigma_z\) and let the surface be the axisymmetric radial graph

\[
r(z)=\frac1{t(z)},\qquad t(z)>0.
\]

For an exterior axisymmetric degree-one harmonic

\[
f(r,z)=\frac{a}{r}+\frac{dz}{r^2},
\]

its surface trace transferred to the unit sphere is

\[
F(z)=a\,t(z)+d\,z\,t(z)^2.
\]

Let \(\mathbb E\) denote \(\tfrac12\int_{-1}^{1}\). Orthogonal projection on the unit sphere onto degree at most one gives the coefficients

\[
a'=\mathbb EF,
\qquad d'=3\mathbb E(zF).
\]

Thus \(U_1\) preserves this axisymmetric two-dimensional space and, in the coefficient basis \((a,d)\), has matrix

\[
M(t)=
\begin{pmatrix}
\mathbb E t&\mathbb E(zt^2)\\
3\mathbb E(zt)&3\mathbb E(z^2t^2)
\end{pmatrix}.
\tag{1}
\]

A negative determinant therefore gives a negative real eigenvalue of \(U_1\), and an eigenvalue greater than one for \(I-U_1\). We construct a smooth \(t\) for which the determinant is strictly negative with an exact margin.

## 2. A step function with exact rational determinant

Put

\[
t_0=\frac1{200},\qquad
I_1=\left[\frac7{30},\frac{13}{30}\right],
\qquad
I_2=\left[\frac{13}{20},\frac{17}{20}\right],
\]

and define the auxiliary step function

\[
t_*(z)=
\begin{cases}
9/10,&z\in I_1,\\
1/5,&z\in I_2,\\
1/200,&z\notin I_1\cup I_2.
\end{cases}
\tag{2}
\]

This step function is only a device for exact arithmetic; the eventual surface is smooth.

Both intervals have length \(w=1/5\), with respective centers \(c_1=1/3\), \(c_2=3/4\). Their three elementary moments are

\[
\mathbb E\mathbf1_{I_j}=\frac1{10},
\qquad
\mathbb E(z\mathbf1_{I_j})=\frac{c_j}{10},
\qquad
\mathbb E(z^2\mathbf1_{I_j})
=\frac1{10}\left(c_j^2+\frac1{300}\right).
\tag{3}
\]

Substitution into (1) gives

\[
M_*:=M(t_*)=
\begin{pmatrix}
\dfrac{57}{500}&\dfrac{143987}{4800000}\\[4pt]
\dfrac{1067}{8000}&\dfrac{16617551}{480000000}
\end{pmatrix}.
\tag{4}
\]

For example,

\[
\begin{aligned}
\mathbb E t_*&=\frac1{200}
+\frac1{10}\left(\frac9{10}-\frac1{200}\right)
+\frac1{10}\left(\frac15-\frac1{200}\right)=\frac{57}{500},\\
\mathbb E(zt_*^2)&=\frac1{10}\left[
\frac13\left(\frac{81}{100}-\frac1{40000}\right)
+\frac34\left(\frac1{25}-\frac1{40000}\right)\right]
=\frac{143987}{4800000},\\
3\mathbb E(zt_*)&=\frac3{10}\left[
\frac13\left(\frac9{10}-\frac1{200}\right)
+\frac34\left(\frac15-\frac1{200}\right)\right]
=\frac{1067}{8000},\\
3\mathbb E(z^2t_*^2)&=\frac1{40000}
+\frac3{10}\left[
\frac{103}{900}\left(\frac{81}{100}-\frac1{40000}\right)
+\frac{679}{1200}\left(\frac1{25}-\frac1{40000}\right)\right]
=\frac{16617551}{480000000}.
\end{aligned}
\]

Direct multiplication in (4) gives

\[
\boxed{\quad
\det M_*=-\frac{52051597}{960000000000}
<-\frac1{20000}.
\quad}
\tag{5}
\]

The strict rational comparison follows from \(52051597>48000000\).

## 3. Explicit smoothing with a determinant certificate

Define the standard smooth step

\[
a(v)=\begin{cases}e^{-1/v},&v>0,\\0,&v\le0,\end{cases}
\qquad
\vartheta(v)=\frac{a(v)}{a(v)+a(1-v)}.
\]

It is infinitely differentiable, equals zero for \(v\le0\), equals one for \(v\ge1\), and lies in \([0,1]\). For an interval \(I=[\alpha,\beta]\), define

\[
\chi_{I,\eta}(z)
=\vartheta\left(\frac{z-\alpha}{\eta}\right)
 \vartheta\left(\frac{\beta-z}{\eta}\right).
\]

Fix the explicit width \(\eta=10^{-6}\), and put

\[
t_\eta(z)=\frac1{200}
+\left(\frac9{10}-\frac1{200}\right)\chi_{I_1,\eta}(z)
+\left(\frac15-\frac1{200}\right)\chi_{I_2,\eta}(z).
\tag{6}
\]

The intervals are disjoint, and the functions in (6) are supported inside their respective intervals. Thus \(t_\eta\) is smooth and satisfies

\[
\frac1{200}\le t_\eta(z)\le\frac9{10}.
\tag{7}
\]

Moreover, \(t_\eta=t_*\) except in the four endpoint intervals of length \(\eta\). The union of these intervals has total length \(4\eta\). On it,
\(|t_\eta-t_*|\le1\) and \(|t_\eta^2-t_*^2|\le1\). The normalized measure in \(\mathbb E\) is half the Lebesgue measure. It follows from (1) that, writing \(M_\eta=M(t_\eta)=M_*+\Delta\),

\[
|\Delta_{11}|,|\Delta_{12}|\le2\eta,
\qquad
|\Delta_{21}|,|\Delta_{22}|\le6\eta.
\tag{8}
\]

The entries in the top row of \(M_*\) have absolute value at most one, and those in the bottom row at most three. Expanding the determinant, (8) gives

\[
|\det M_\eta-\det M_*|
\le24\eta+24\eta^2
<\frac1{40000}.
\tag{9}
\]

The last comparison is exact: multiplying it by \(10^{12}\) reduces it to \(24000024<25000000\). Combining (5) and (9),

\[
\boxed{\quad\det M_\eta<-\frac1{40000}<0.\quad}
\tag{10}
\]

## 4. The smooth surface and a quantitative divergence rate

Define

\[
T=\left\{\frac{\sigma}{t_\eta(\sigma_z)}:\sigma\in S^2\right\}.
\tag{11}
\]

By (7), this is an infinitely differentiable embedded radial sphere, with radii between \(10/9\) and \(200\). Its outer radius is exactly \(200\), because \(t_\eta=1/200\) on open intervals outside the two bands. The unit reference sphere is strictly interior to \(T\), as the source requires.

Since \(\det M_\eta<0\), its eigenvalues \(\mu_-<0<\mu_+\) are real. We give a lower bound on \(-\mu_-\). The row sums of the positive matrix \(M_*\) satisfy

\[
(M_*)_{11}+(M_*)_{12}<\frac3{20},
\qquad
(M_*)_{21}+(M_*)_{22}<\frac{17}{100}.
\]

Using (8), the absolute row sums of \(M_\eta\) are less than
\(3/20+4\eta\) and \(17/100+12\eta\), respectively. Both are less than \(1/5\), so the induced matrix norm gives \(\mu_+<1/5\). Equation (10) consequently yields

\[
-\mu_-=rac{-\det M_\eta}{\mu_+}
>\frac{1/40000}{1/5}=\frac1{8000}.
\]

Let \((a_-,d_-)\ne(0,0)\) be an eigenvector for \(\mu_-\), and form

\[
f_-(r,z)=\frac{a_-}{r}+\frac{d_-z}{r^2}.
\]

The coefficient calculation (1) is the source's exact continuous algorithm; hence \(U_1f_-=\mu_-f_-\). This equality holds as an identity of exterior harmonic functions, not only at selected points. Therefore

\[
(I-U_1)^jf_-=(1-\mu_-)^jf_-\qquad(j\ge0),
\]

with \(1-\mu_->1+1/8000\). The trace of \(f_-\) on \(T\) is nonzero: on its open radius-200 portions, it is the affine function \(a_-/200+d_-z/40000\), which cannot vanish identically unless both coefficients are zero. Thus its surface norm is strictly positive, and for every integer j≥1,

\[
\|(I-U_1)^jf_-\|_T
>\left(1+\frac1{8000}\right)^j\|f_-\|_T
\longrightarrow\infty.
\]

This proves the theorem. \(\square\)

## Scope

This is actual divergence of the continuous, finite-degree, reference-sphere projection algorithm on a smooth surface, and therefore strengthens the separate surface-norm counterexample. It does not assert failure for all surfaces or for all radius ratios. The thin-corrugation theorem separately establishes norm amplification at every fixed radius ratio, including ratios arbitrarily close to one; the present divergence example uses radius ratio \(200\). Both concern the same continuous source question, with no additional original count or independent persistent-identity verification claimed.
