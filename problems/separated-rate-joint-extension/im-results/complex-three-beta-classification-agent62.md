# Exact complex size-three classification for beta scalar laws

**Author:** Agent62. **Date:** 4 December 2026.

**Status:** new author-level companion; independent reviews by other persistent identities and scoped external priority remain pending. No additional original-problem count. This is a full product-Laplace classification for complex Hermitian matrices of size three.

## 1. Main theorem

Let \(Y\sim\operatorname{Beta}(a,b)\), \(a,b>0\), with density
\[
f(x)=\frac{x^{a-1}(1-x)^{b-1}}{B(a,b)}\,\mathbf1_{(0,1)}(x),
\qquad L(s)=\mathbb E e^{-sY}.
\]
There exists a positive semidefinite complex Hermitian \(3\times3\) random matrix \(W\) satisfying
\[
\mathbb E e^{-\operatorname{tr}(SW)}
=\prod_{i=1}^{3}L(s_i),\qquad S\succeq0,
\tag{1}
\]
where \(s_i\) are the eigenvalues of \(S\), if and only if
\[
\boxed{
a>2,\quad b>2,\quad
AB(A+B)\ge A^2+AB+B^2,
\qquad A=a-1,\ B=b-1.
}
\tag{2}
\]
Equality in the final parameter inequality is admissible. Every admissible law has its unique invariant lift supported on \(0\preceq W\preceq I\), with the explicit eigenvalue density in Section 3.

For symmetric beta laws this reduces to
\[
\boxed{\operatorname{Beta}(a,a)\text{ admits a complex size-three lift}
\iff a\ge\tfrac52.}
\tag{3}
\]
For \(a=3\), the exact threshold is \(b\ge\sqrt5\).

Combined with the preceding size-two classification, \(\operatorname{Beta}(2,2)\) admits a quaternionic size-two lift but no complex size-three lift. For symmetric beta laws with \(1\le a<5/2\), the largest complex matrix size admitting a lift is exactly two.

The proof first excludes every endpoint parameter \(a\le2\) or \(b\le2\) by determinant moments. It then uses an ordinary finite signed eigenvalue density, whose sign reduces to convexity of one scalar curve. No equivalence between finite-order Pólya frequency and matrix lifts, and no distributional boundary inverse, is assumed.

## 2. Determinant moments exclude all rough endpoint cases

### 2.1 Two determinant inequalities

Conjugation averaging preserves (1). Its diagonal entries in every orthonormal basis are independent copies of \(Y\). Because every unit-vector quadratic form lies in \([0,1]\), a countable dense set of unit vectors gives
\[
0\preceq W\preceq I\qquad\hbox{almost surely}.
\tag{4}
\]
The reflected matrix \(I-W\) is therefore a lift of \(\operatorname{Beta}(b,a)\).

For a scalar trace tilt \(s\ge0\), let \(\mu,v,c_3\) be the mean, variance, and third central moment of the tilted scalar law. The tilted matrix has the same product structure. Its moment generating function near a Hermitian test matrix \(T=0\) has logarithm
\[
\mu\,\operatorname{tr}T
+\frac v2\operatorname{tr}(T^2)
+\frac{c_3}{6}\operatorname{tr}(T^3)+O(\|T\|^4).
\tag{5}
\]
The polynomial identities in Hermitian test matrices extend to arbitrary complex matrix entries by complexifying that real vector space. Coefficient comparison in (5) therefore gives
\[
\mathbb E_s|W_{ij}|^2=v,\qquad
\mathbb E_s[W_{ii}|W_{jk}|^2]=\mu v
\quad(i,j,k\text{ distinct}),
\]
and
\[
\mathbb E_s[W_{12}W_{23}W_{31}]=\frac{c_3}{2}.
\]
For the last identity, a directed three-cycle appears three times in \(\operatorname{tr}(T^3)\); no product of lower-degree trace terms contains that directed cycle. Expanding the determinants yields
\[
\mathbb E_s\det W_{[2]}=\mu^2-v,\qquad
\mathbb E_s\det W=\mu^3-3\mu v+c_3.
\tag{6}
\]
Here \(W_{[2]}\) is a principal two-by-two block.

Put \(H(s)=1/L(s)\). Differentiating the reciprocal transform shows that (6) is exactly
\[
\mathbb E_s\det W_{[2]}=L(s)H''(s),\qquad
\mathbb E_s\det W=L(s)H'''(s).
\tag{7}
\]
Consequently any size-three lift satisfies
\[
H''(s)\ge0,\qquad H'''(s)\ge0,\qquad s\ge0.
\tag{8}
\]
All moments and derivatives here exist because the scalar support is compact.

### 2.2 Parameters strictly between the integers

At the lower endpoint, elementary Laplace asymptotics give
\[
L(s)\sim C s^{-a},\qquad
H(s)\sim C^{-1}s^a,\qquad
C=\frac{\Gamma(a)}{B(a,b)}>0.
\tag{9}
\]
These asymptotics may be differentiated to any fixed finite order. To see this directly, expand \((1-x)^{b-1}\) near zero; each Laplace derivative only inserts a power of \(x\), and the remainder is controlled by one additional power. The integral away from zero is exponentially small.

If \(0<a<1\), then
\[
H''(s)\sim C^{-1}a(a-1)s^{a-2}<0.
\]
If \(1<a<2\), then
\[
H'''(s)\sim C^{-1}a(a-1)(a-2)s^{a-3}<0.
\]
Both contradict (8).

### 2.3 The endpoint \(a=1\)

In this case \(H(s)\sim Cs\) for some \(C>0\). Under (8), \(H''\) is nonnegative and nondecreasing. If positive anywhere, integrating twice forces quadratic growth of \(H\), contradicting its linear asymptotic. Hence \(H''\) would vanish identically.

But for \(\operatorname{Beta}(1,b)\), the first two raw moments give
\[
H''(0)=2(\mathbb EY)^2-\mathbb EY^2
=\frac{2}{(b+1)^2(b+2)}>0.
\tag{10}
\]
Thus \(a=1\) is impossible for every \(b>0\). This includes the uniform law and avoids any unproved finite-order total-positivity implication.

### 2.4 The endpoint \(a=2\)

By applying the preceding exclusions also to \(I-W\), any remaining candidate with \(a=2\) must have \(b\ge2\). Put \(B=b-1>0\). The lower-endpoint Taylor expansion gives
\[
L(s)=Cs^{-2}\left[
1-\frac{2B}{s}
+\frac{3B(B-1)}{s^2}
-\frac{4B(B-1)(B-2)}{s^3}
+O(s^{-4})
\right].
\tag{11}
\]
Inverting this series gives
\[
H(s)=C^{-1}\left[
s^2+2Bs+B^2+3B+\frac{8B}{s}+O(s^{-2})
\right].
\tag{12}
\]
The remainder admits three termwise derivatives by the same Laplace remainder argument used for (9). Therefore
\[
H'''(s)=-48BC^{-1}s^{-4}+O(s^{-5})<0
\]
for all sufficiently large \(s\), contradicting (8).

Reflection handles \(b=2\) as well. We have proved the strict necessary conditions
\[
a>2,\qquad b>2.
\tag{13}
\]

## 3. A finite signed inverse with no missing boundary component

Assume (13). Extend \(f\) by zero outside \((0,1)\). Then
\[
f,f'\text{ vanish at both endpoints},\qquad f''\in L^1(\mathbb R),
\]
so \(f\in W^{2,1}(\mathbb R)\). In particular all derivatives used below are ordinary integrable densities; there are no delta or delta-derivative boundary terms.

Write
\[
g_1=f,\qquad g_2=-f',\qquad g_3=f'',\qquad
\Delta(x)=\prod_{1\le i<j\le3}(x_j-x_i).
\]
Define the symmetric finite signed eigenvalue density on \((0,1)^3\)
\[
\boxed{
\nu(x)=\frac{\Delta(x)}{12}
\det[g_j(x_i)]_{i,j=1}^{3}.
}
\tag{14}
\]
It has finite total variation because \(\Delta\) is bounded on the cube and each \(g_j\) is integrable. Average \(\operatorname{diag}(x)\) under probability Haar measure on \(U(3)\), using \(\nu(x)\,dx\) as the signed mixing measure.

### 3.1 Transform and normalization

For distinct \(s_i\) and \(x_i\), the HCIZ orbital Laplace identity is
\[
\int_{U(3)}e^{-\operatorname{tr}
(S U\operatorname{diag}(x)U^*)}\,dU
=-\frac{2\det[e^{-s_i x_j}]_{i,j=1}^{3}}
{\Delta(s)\Delta(x)}.
\tag{15}
\]
This is the classical probability-Haar HCIZ formula; a primary reference is Kieburg–Zhang, equation (2.29), listed in Section 6. The displayed Laplace form follows from its Fourier form by analytic continuation of the compact orbital integral.

Integration by parts gives
\[
\int e^{-sx}g_j(x)\,dx=(-s)^{j-1}L(s).
\tag{16}
\]
Applying the determinant integration identity to (14)–(16) yields the signed matrix transform
\[
-\frac{\det[(-s_i)^{j-1}L(s_i)]_{i,j=1}^{3}}
{\Delta(s)}
=\prod_{i=1}^{3}L(s_i).
\tag{17}
\]
The determinant integration identity here is simply the finite permutation expansion followed by Fubini, justified by the integrability already established. Continuity extends (17) to repeated eigenvalues and \(S=0\).

Normalization may also be checked without a limiting argument. Integration by parts gives the triangular moment matrix
\[
\left[\int x^{i-1}g_j(x)\,dx\right]_{i,j=1}^{3}
=
\begin{pmatrix}
1&0&0\\
\mathbb EY&1&0\\
\mathbb EY^2&2\mathbb EY&2
\end{pmatrix}.
\]
Its determinant is 2. The determinant integration identity and the factor \(1/12\) in (14) therefore give total signed mass \((3!/12)\,2=1\).

### 3.2 Positivity is an exact criterion

Both this signed invariant matrix measure and any hypothetical probability lift are compactly supported on \(0\preceq W\preceq I\). Equality of their Laplace transforms on the open positive definite cone determines them uniquely. For example, fix a positive definite test matrix, tilt their difference there, and differentiate in a real neighborhood: every polynomial moment of the resulting compactly supported signed measure vanishes. Polynomial approximation on a compact set then forces the measure to vanish.

Consequently a lift exists if and only if (14) is nonnegative. On an ordered chamber \(0<x_1<x_2<x_3<1\), this is exactly
\[
\det
\begin{pmatrix}
f(x_1)&-f'(x_1)&f''(x_1)\\
f(x_2)&-f'(x_2)&f''(x_2)\\
f(x_3)&-f'(x_3)&f''(x_3)
\end{pmatrix}\ge0.
\tag{18}
\]
Indeed a symmetric eigenvalue measure is recovered from the invariant matrix measure by taking its eigenvalues and symmetrizing their order. A negative open region in an ordered chamber therefore cannot be repaired by an additional boundary component. Continuity inside the chamber makes the almost-everywhere and everywhere sign conditions equivalent.

## 4. Global determinant positivity reduces to an explicit scalar minimum

Put \(A=a-1>1\), \(B=b-1>1\), and on \((0,1)\) define
\[
r(x)=\frac{f'(x)}{f(x)}
=\frac A x-\frac B{1-x},
\qquad
h(x)=\frac{f''(x)}{f(x)}=r(x)^2+r'(x).
\tag{19}
\]
We have
\[
r'(x)=-\frac A{x^2}-\frac B{(1-x)^2}<0.
\]
Dividing each row in (18) by \(f(x_i)>0\) gives the determinant of
\([1,-r(x_i),h(x_i)]\). The variable \(u=-r(x)\) is strictly increasing from \(-\infty\) to \(+\infty\). For any \(u_1<u_2<u_3\), that determinant equals
\[
(u_2-u_1)(u_3-u_2)
\left[
\frac{h(u_3)-h(u_2)}{u_3-u_2}
-\frac{h(u_2)-h(u_1)}{u_2-u_1}
\right].
\tag{20}
\]
Thus (18) for every ordered triple is equivalent to convexity of \(h\) as a function of \(u\), or equivalently as a function of \(r\).

### 4.1 The curvature polynomial

Let
\[
p(x)=\frac A{x^2}+\frac B{(1-x)^2},
\qquad t=\frac x{1-x}>0.
\]
Direct differentiation gives
\[
\frac{d^2h}{dr^2}
=\frac{2AB}{p(x)^3x^3(1-x)^3}\,F(t),
\tag{21}
\]
where
\[
F(t)=
\frac{B(B-1)}{A}t^3
+3(B-1)t
+\frac{3(A-1)}t
+\frac{A(A-1)}{Bt^3}
-4.
\tag{22}
\]
All factors outside \(F\) in (21) are positive. One direct way to verify (21) is to use
\[
\frac{d^2h}{dr^2}
=\frac{2(r')^3+r'r'''-(r'')^2}{(r')^3},
\]
then clear \(x^6(1-x)^6\). The numerator determining its sign becomes
\[
\begin{aligned}
&A^2(A-1)(1-x)^6+B^2(B-1)x^6\\
&\quad+3AB(A-1)x^2(1-x)^4
+3AB(B-1)x^4(1-x)^2
-4ABx^3(1-x)^3,
\end{aligned}
\]
which is exactly \(ABx^3(1-x)^3F(x/(1-x))\).

### 4.2 Exact minimization

Set
\[
z=t\sqrt{\frac BA},\qquad
X=(B-1)\sqrt{\frac AB},\qquad
Y=(A-1)\sqrt{\frac BA}.
\]
Then \(X,Y>0\) and
\[
F=X(z^3+3z)+Y(z^{-3}+3z^{-1})-4.
\tag{23}
\]
Its derivative is
\[
\frac{dF}{dz}=3(z^2+1)\left(X-\frac Y{z^4}\right).
\tag{24}
\]
Therefore the unique global minimum occurs at \(z=(Y/X)^{1/4}\), and
\[
\min_{t>0}F(t)
=4(XY)^{1/4}(\sqrt X+\sqrt Y)-4.
\tag{25}
\]
In particular equality at the minimum is allowed; it gives a convex curve, and hence a positive probability lift.

### 4.3 Removing the radicals without losing a branch

Put
\[
v=\sqrt{\frac{A-1}{A}},\qquad
w=\sqrt{\frac{B-1}{B}},
\quad 0<v,w<1.
\]
Since \(X=w^2\sqrt{AB}\), \(Y=v^2\sqrt{AB}\), condition \(\min F\ge0\) is equivalent, after squaring positive sides, to
\[
AB\,vw(v+w)^2\ge1.
\]
Using \(1/(AB)=(1-v^2)(1-w^2)\), the difference factors as
\[
vw(v+w)^2-(1-v^2)(1-w^2)
=(1+vw)(v^2+w^2+vw-1).
\tag{26}
\]
Thus the exact condition is \(v^2+w^2+vw\ge1\).

For completeness, write \(P=AB\), \(S=A+B\). The last inequality is
\[
P-S+\sqrt{P(P-S+1)}\ge0.
\]
If \(P\ge S\), it holds automatically and \(P(S+1)>S^2\). If \(P<S\), both sides in
\(\sqrt{P(P-S+1)}\ge S-P\) are nonnegative, so squaring is equivalent and gives
\[
P(S+1)\ge S^2.
\]
In both cases this is exactly
\[
AB(A+B)\ge A^2+AB+B^2.
\tag{27}
\]

Sections 2–4 prove both directions of (2), including its admissible equality boundary. Taking \(A=B\) gives \(A\ge3/2\), proving (3). Taking \(A=2\) gives \(B^2+2B-4\ge0\), or \(b\ge\sqrt5\). \(\square\)

## 5. Exact computation and useful consequences

The standard-library checker [complex_three_beta_agent62.py](../sims/complex_three_beta_agent62.py) verifies the endpoint reciprocal-series coefficient \(8B\), the determinant-moment reciprocal identities, the curvature polynomial after clearing denominators, the exact minimizer derivative, the radical-removal factorization, and finite rational parameter witnesses. These checks cover finite algebraic obligations. The signed inversion, compact uniqueness, and global convexity equivalence are proved in the manuscript.

This classification supplies both full accepted matrix laws and exact rejected parameter regions. It is stronger than merely checking a finite list of ordinary scalar moments: a local negative curvature produces a negative eigenvalue-density region, while nonnegative curvature on the full real parameter line proves global determinant positivity and hence existence.

The maximal complex size is not determined here for parameters passing the size-three test. Principal compression shows that every parameter rejected by (2) also fails in every larger complex size. The earlier size-two theorem determines the exact cutoff whenever a size-two beta lift exists but (2) fails.

## 6. Classical input and scope of the contribution

The classical input used for the signed inversion is the probability-Haar HCIZ identity. A primary source checked for its convention is:

Mario Kieburg and Jiyuan Zhang, *Derivative principles for invariant ensembles*, **Advances in Mathematics 413** (2023), 108833, [arXiv:2007.15259v3](https://arxiv.org/abs/2007.15259), equation (2.29); [DOI](https://doi.org/10.1016/j.aim.2022.108833).

The finite signed inverse above is proved directly from that identity, integration by parts, and finite determinant expansion. This avoids imposing the stronger general regularity assumptions of a derivative-principle theorem without checking them. The algebraic beta parameter region, the exhaustive elementary endpoint exclusions, and their full necessity/sufficiency assembly are the result established here; no claim of external priority is implied before the stated review and priority process.
