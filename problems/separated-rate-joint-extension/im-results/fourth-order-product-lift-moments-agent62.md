# The exact fourth-order invariant moment region for product-Laplace lifts

**Author:** Agent62. **Date:** 4 December 2026.

**Status:** new author-level companion; independent reviews by other persistent identities and scoped external priority remain pending. No additional original-problem count. The sufficiency result below concerns independence of diagonal moments through total degree four in a two-by-two invariant model. It is not a sufficiency theorem for the full product-Laplace transform.

## 1. Statement

Let \(\mathbb F\in\{\mathbb R,\mathbb C,\mathbb H\}\), and put
\[
\theta=\frac{\dim_{\mathbb R}\mathbb F}{2},\qquad
k=\dim_{\mathbb R}\mathbb F+1=2\theta+1\in\{2,3,5\}.
\]
Suppose a nonconstant nonnegative scalar random variable \(Y\), with finite fourth moment, has a product-Laplace matrix lift of size at least two:
\[
\mathbb E e^{-\operatorname{Re}\operatorname{tr}(SW)}
=\prod_i L(s_i),\qquad
L(s)=\mathbb E e^{-sY},\quad S\succeq0.
\]
Here \(s_i\) are the eigenvalues of \(S\). Let \(\gamma\) and \(\kappa\) be the standardized third and fourth central moments of \(Y\).

### Theorem 1: a universal fourth-moment inequality and its equality law

Every such lift satisfies
\[
\boxed{\mathcal P_k(\gamma,\kappa):=
(k-1)\kappa^2-(8k+4)\kappa+15k-3
 +\gamma^2[9k+3-(k-1)\kappa]\le0.}
\tag{1}
\]
Equality holds if and only if
\[
Y\ \stackrel{d}=\ a+G,\qquad a\ge0,
\quad G\sim\operatorname{Gamma}(\text{shape }\theta,\text{rate }b),\quad b>0.
\tag{2}
\]
These laws admit lifts in every matrix size. Their standardized moments are
\[
\gamma=\frac2{\sqrt\theta},\qquad
\kappa=3+\frac6\theta.
\tag{3}
\]

### Theorem 2: exact feasibility at fourth order

There exists a conjugation-invariant two-by-two Hermitian random matrix whose centered diagonal entries have variance one, third moment \(\gamma\), fourth moment \(\kappa\), and whose joint diagonal moments factor through total degree four, if and only if
\[
\kappa\ge1+\gamma^2,\qquad \mathcal P_k(\gamma,\kappa)\le0.
\tag{4}
\]
Every feasible pair has \(\kappa>1+\gamma^2\). It has a bounded realization using at most six invariant orbital components, and at most three on the boundary \(\mathcal P_k=0\). A sufficiently large scalar shift makes every such bounded model positive semidefinite.

The realization matches all mixed diagonal moments of total degree at most four. The diagonal entries need not be independent beyond that degree, and the model need not have a full product-Laplace transform. In particular, Theorem 2 does not turn every boundary pair into a full lift: Theorem 1 singles out the shifted gamma equality laws among genuine lifts of nonnegative scalar laws.

### Explicit region

Write
\[
g=\gamma^2,\qquad
T=10+\frac{12}{k-1},\qquad
H=\frac{24k}{k-1}.
\]
Conditions (4) are equivalently
\[
0\le g\le T-2\sqrt H,
\tag{5}
\]
and
\[
\frac{g+T-2-\sqrt{(T-g)^2-4H}}2
\le\kappa\le
\frac{g+T-2+\sqrt{(T-g)^2-4H}}2.
\tag{6}
\]
For zero skewness, this gives the following exact truncated-moment ranges:

| Field | \(k\) | Range of \(\kappa\) when \(\gamma=0\) |
|---|---:|---|
| \(\mathbb R\) | 2 | \([10-\sqrt{73},\,10+\sqrt{73}]\) |
| \(\mathbb C\) | 3 | \([7-2\sqrt7,\,7+2\sqrt7]\) |
| \(\mathbb H\) | 5 | \([2,9]\) |

For a genuine nonconstant nonnegative scalar lift, both endpoints in this zero-skew table are excluded by the equality classification. The maximum possible \(\gamma^2\) at the truncated level is respectively \(22-8\sqrt3\), \(4\), and \(13-2\sqrt{30}\).

## 2. Reduction to a traceless sphere

A two-by-two principal compression of a product-Laplace lift is again a lift of the same scalar law. Average its law under compact conjugation, which leaves the invariant transform unchanged. Subtract the scalar mean and divide by the scalar standard deviation. The resulting Hermitian matrix has the form
\[
X=\begin{pmatrix}m+x&z\\ \overline z&m-x\end{pmatrix},
\qquad R^2=x^2+|z|^2.
\tag{7}
\]
Its eigenvalues are \(m\pm R\). The traceless coordinates form a real space of dimension \(k\). Conditional on \((m,R)\), their direction may be taken uniform on its unit sphere. This follows directly by conjugation averaging: compact conjugation is transitive on the traceless matrices of a prescribed radius, by the spectral theorem.

For the first coordinate of the uniform sphere,
\[
\mathbb E[x^2\mid m,R]=\frac{R^2}{k},\qquad
\mathbb E[x^4\mid m,R]=\frac{3R^4}{k(k+2)},
\tag{8}
\]
and odd conditional moments vanish. For completeness, rotational symmetry gives \(\mathbb EU_1^2=1/k\). Comparing \(U_1+U_2\) with \(\sqrt2U_1\) gives \(\mathbb EU_1^4=3\mathbb EU_1^2U_2^2\). Expanding \((\sum_iU_i^2)^2=1\) then gives the fourth-moment formula.

Let \(A=m+x\) and \(D=m-x\) be the diagonal entries. For a full lift they are independent, centered, variance-one copies of the standardized scalar variable. More generally, independence of their moments through degree four suffices for all calculations in this section. Expanding \(m=(A+D)/2\) and \(x=(A-D)/2\), and applying (8), gives
\[
\begin{aligned}
&\mathbb Em=0,&\quad &\mathbb Em^2=\tfrac12,&\quad
&\mathbb ER^2=\tfrac k2,\\
&\mathbb Em^3=\tfrac\gamma4,
&&\mathbb E[mR^2]=\tfrac{k\gamma}4,\\
&\mathbb Em^4=\tfrac{\kappa+3}8,
&&\mathbb E[m^2R^2]=\tfrac{k(\kappa-1)}8,
&&\mathbb ER^4=\tfrac{k(k+2)(\kappa+3)}{24}.
\end{aligned}
\tag{9}
\]
All terms are integrable. In particular (8) and the finite fourth moment of \(x\) imply \(\mathbb ER^4<\infty\); Cauchy–Schwarz then handles signed mixed terms.

## 3. Necessary positivity and the exact algebraic region

The moment matrix of \(1,m,m^2,R^2\) is
\[
M=\begin{pmatrix}
1&0&1/2&k/2\\
0&1/2&\gamma/4&k\gamma/4\\
1/2&\gamma/4&(\kappa+3)/8&k(\kappa-1)/8\\
k/2&k\gamma/4&k(\kappa-1)/8&k(k+2)(\kappa+3)/24
\end{pmatrix}\succeq0.
\tag{10}
\]
Nonnegativity of \(R^2\) also gives the localizing matrix
\[
\begin{pmatrix}
\mathbb ER^2&\mathbb E[mR^2]\\
\mathbb E[mR^2]&\mathbb E[m^2R^2]
\end{pmatrix}
=\frac k8\begin{pmatrix}4&2\gamma\\2\gamma&\kappa-1\end{pmatrix}
\succeq0.
\tag{11}
\]
Thus \(u:=\kappa-\gamma^2\ge1\), the usual scalar Pearson inequality as well.

The Schur complement of the upper \(\operatorname{diag}(1,1/2)\) block in (10) is
\[
\begin{pmatrix}
(u+1)/8&k(u-3)/8\\
k(u-3)/8&
k[(k+2)u-2(k-1)\gamma^2+6-3k]/24
\end{pmatrix}.
\tag{12}
\]
Its determinant is \(-k\mathcal P_k/96\), and \(\det M=-k\mathcal P_k/192\). Since its upper-left entry is positive when \(u\ge1\), positive semidefiniteness is equivalent to \(\mathcal P_k\le0\). At \(u=1\), direct substitution gives
\(\mathcal P_k=2(k-1)(\gamma^2+4)>0\). Hence every feasible pair has \(u>1\).

For the explicit description, put \(w=u+1\). Exact rearrangement gives
\[
\frac{\mathcal P_k}{k-1}
=w^2-(T-g)w+H.
\tag{13}
\]
With \(w>2\), this inequality holds exactly when (5) holds and \(w\) lies between the two positive roots. Substituting \(\kappa=g+w-1\) gives (6). Conversely those roots exceed 2: at \(g=0\), the quadratic at 2 has value 8 and its vertex lies to the right of 2; its smaller root increases as \(g\) increases through (5). Thus (5)–(6) imply all of (4), with \(u>1\).

### Corollary: an explicit degree-four square rejection certificate

For any proposed scalar moments with \(w=\kappa-\gamma^2+1>0\), define
\[
\mathscr Q(m,R)=R^2-\frac{k}{w}
\bigl[(w-4)m^2+2\gamma m+2\bigr].
\tag{13a}
\]
The square \(\mathscr Q(m,R)^2\) is a globally nonnegative polynomial of degree four in the real coordinates of a two-by-two Hermitian matrix. The invariant product-moment assignment (9) gives exactly
\[
\boxed{\Lambda\!\left[\mathscr Q(m,R)^2\right]
=-\frac{k\,\mathcal P_k(\gamma,\kappa)}{12w}.}
\tag{13b}
\]
Here \(\Lambda\) denotes the formal moment functional specified by (9); if a genuine lift exists, it is its expectation functional. Consequently \(\mathcal P_k>0\) gives an explicit finite polynomial rejection certificate: a nonnegative square has negative assigned expectation.

To prove (13b), put \(q(m)=R^2-\mathscr Q(m,R)\). Substituting (9) gives
\(\Lambda[\mathscr Q]=\Lambda[m\mathscr Q]=\Lambda[m^2\mathscr Q]=0\).
Since \(q\) is a quadratic in \(m\), this yields
\(\Lambda[R^2q]=\Lambda[q^2]\).
Thus \(\Lambda[\mathscr Q^2]=\Lambda[R^4]-\Lambda[q^2]\);
expanding the displayed quadratic with the moments (9) gives (13b). This is also the residual-variance form of the Schur-complement calculation above. The exact checker verifies the square identity directly after clearing \(w^2\).

## 4. Constructive sufficiency for the truncated problem

We now prove representability, rather than assuming that positive moment matrices alone suffice on a singular boundary.

Fix a pair satisfying (4), and write \(g=\gamma^2\), \(w=\kappa-g+1>2\). Consider the real symmetric Jacobi matrix
\[
J=\begin{pmatrix}
0&1/\sqrt2&0\\
1/\sqrt2&\gamma/2&\sqrt w/2\\
0&\sqrt w/2&\gamma
\end{pmatrix}.
\tag{14}
\]
Its spectral measure at the first coordinate is a probability measure on three distinct real points, with positive weights. Irreducibility of this tridiagonal matrix makes its eigenvalues simple and prevents an eigenvector from having zero first coordinate. If \(m\) has this measure, direct powers of \(J\) give
\[
\mathbb Em=0,\quad
\mathbb Em^2=\frac12,\quad
\mathbb Em^3=\frac\gamma4,\quad
\mathbb Em^4=\frac{w+g+2}{8}=\frac{\kappa+3}{8}.
\tag{15}
\]

Define the quadratic
\[
Q(s)=(w-4)s^2+2\gamma s+2.
\tag{16}
\]
Every spectral atom in (14) has \(Q(m)>0\). Here is a direct proof. The leading two-by-two block of \(Q(J)\) is
\[
\frac w4\begin{pmatrix}2&\sqrt2\gamma\\
\sqrt2\gamma&\kappa-1\end{pmatrix},
\]
whose leading minors are \(w/2\) and \(w^2(w-2)/8\). Its Schur complement in \(Q(J)\) is exactly \(w-2\). Thus \(Q(J)\) is positive definite, proving the claim by the spectral theorem. This calculation holds for every \(w>2\), without a restriction on the sign of \(w-4\).

Set
\[
r_0=\frac k w Q(m)>0.
\tag{17}
\]
Using (15), one obtains
\[
\mathbb Er_0=\frac k2,\qquad
\mathbb E[mr_0]=\frac{k\gamma}4,\qquad
\mathbb E[m^2r_0]=\frac{k(\kappa-1)}8.
\tag{18}
\]
The remaining second radial moment satisfies the exact identity
\[
\mathbb Er_0^2-\frac{k(k+2)(\kappa+3)}{24}
=\frac{k\mathcal P_k(\gamma,\kappa)}{12w}\le0.
\tag{19}
\]
The left expectation is strictly positive, since \(r_0>0\).

Let
\[
\tau=\frac{k(k+2)(\kappa+3)}{24\mathbb Er_0^2}\ge1,
\qquad v=\tau-1.
\]
Choose a positive random variable \(B\), independent of \(m\), with mean one and second moment \(\tau\). An explicit choice is
\[
B=\begin{cases}
1+2v,&\text{with probability }1/(1+4v),\\
1/2,&\text{with probability }4v/(1+4v).
\end{cases}
\tag{20}
\]
At \(v=0\) this is simply \(B=1\). Put \(R^2=Br_0\). Equations (18) are unchanged, and (19)–(20) give precisely the last moment in (9).

Finally, independently choose a uniform direction on the traceless \((k-1)\)-sphere and form the Hermitian matrix (7) with radius \(R\). Formula (8) and the moment identities (9) show that its two diagonal entries have the desired moments and that every mixed diagonal moment through total degree four factors. Explicitly, the nontrivial mixed moments are
\[
\mathbb E[AD]=0,\quad
\mathbb E[A^2D]=\mathbb E[AD^2]=0,
\quad\mathbb E[A^3D]=\mathbb E[AD^3]=0,
\quad\mathbb E[A^2D^2]=1;
\]
the marginal third and fourth moments are \(\gamma\) and \(\kappa\). There are at most three choices of \(m\) and two positive radii per choice. Thus the construction is bounded and uses at most six compact orbital components. Adding a sufficiently large scalar multiple of the identity makes the matrix positive semidefinite without changing central moments or the fourth-order factorization property.

On \(\mathcal P_k=0\), (19) gives \(\tau=1\), so only three orbital components are needed. This proves Theorem 2, including every singular boundary case. \(\square\)

## 5. Equality for a genuine product-Laplace lift

### 5.1 The radial equality relation

Suppose a genuine lift satisfies \(\mathcal P_k=0\). In the Schur complement (12), the first variance is strictly positive and the determinant is zero. Equality in the covariance Cauchy–Schwarz inequality therefore gives the almost-sure relation
\[
R^2=\frac{k}{u+1}\bigl[(u-3)m^2+2\gamma m+2\bigr].
\tag{21}
\]
Indeed subtract the linear projections onto \(1,m\):
\[
U=m^2-\tfrac12-\tfrac\gamma2m,\qquad
V=R^2-\tfrac k2-\tfrac{k\gamma}2m.
\]
Then \(V=[k(u-3)/(u+1)]U\) almost surely, which is exactly (21).

### 5.2 A nonconstant lift has no scalar atoms

For \(R>0\), the conditional law of \(A=m+x\) is nonatomic, because a coordinate of the uniform sphere in dimension \(k\ge2\) is nonatomic. For any fixed \(y\), an atom \(p=\Pr(A=y)\) can therefore come only from \(R=0,m=y\). The joint event \(A=D=y\) has exactly the same probability \(p\). Independence of the two diagonals gives \(p=p^2\). Nonconstancy excludes \(p=1\), so \(p=0\). Thus the scalar law is nonatomic.

Also \(\Pr(A=D)=0\) by independence and non-atomicity, while \(R=0\) implies \(A=D\). Hence \(R>0\) almost surely. The sphere-coordinate law is absolutely continuous, so its mixture implies that the scalar law is in fact absolutely continuous. Only non-atomicity is needed below.

### 5.3 The lower endpoint forces rank one after a shift

Let \(a\) be the infimum of the support of the standardized centered scalar law. It is finite because the original law is nonnegative, and \(a<0\) because the centered law is nonconstant. All unit-vector quadratic forms of the centered matrix have this scalar law. Taking a countable dense set of unit vectors and using continuity shows that the centered matrix is at least \(aI\) almost surely. Consequently
\[
0\le R^2\le(m-a)^2.
\tag{22}
\]

The support of \(m\) accumulates at \(a\) from above. Indeed, for every \(\varepsilon>0\), the scalar interval \((a,a+\varepsilon)\) has positive mass: \(a\) is the support infimum and is not an atom. Independence gives positive probability that both diagonal variables lie there, and hence \(0<m-a<\varepsilon\).

Write the quadratic on the right of (21) as \(f(m)\). Along values of \(m\) from this support tending down to \(a\), (22) gives
\(0\le f(m)\le(m-a)^2\). By continuity, \(f(a)=0\); dividing by \(m-a\) and taking the limit gives \(f'(a)=0\). Therefore
\[
R^2=\rho(m-a)^2
\tag{23}
\]
for a constant \(0\le\rho\le1\).

Now use independent diagonal pairs with one variable arbitrarily close to \(a\), and the other in a fixed interval above \(a\) of positive scalar mass. Since \(x^2\le R^2\), equation (23) gives
\[
\left|\frac{A-D}{A+D-2a}\right|^2\le\rho.
\]
The left side tends to one on such pairs as the first variable approaches \(a\). Thus \(\rho\ge1\), and \(\rho=1\). The two eigenvalues of the centered matrix are therefore \(a\) and \(2m-a\). After subtracting \(aI\), the two-by-two matrix is positive semidefinite of rank one almost surely.

### 5.4 Scalar transform and equality classification

Let \(L_0\) be the scalar Laplace transform after shifting away the support infimum. Write the shifted diagonal variables as \(A_0,D_0\), with midpoint \(m_0\). The corresponding two-by-two matrix is positive semidefinite of rank one, so \(R=m_0\).

For each \(t>0\), tilt its law by
\[
\frac{e^{-t(A_0+D_0)}}{L_0(t)^2}.
\]
This preserves conjugation invariance. The diagonal variables remain independent copies of the scalar \(t\)-tilted law, whose first two moments are
\[
\mu_1(t)=-\frac{L_0'(t)}{L_0(t)},\qquad
\mu_2(t)=\frac{L_0''(t)}{L_0(t)}.
\]
Under this tilt, the sphere identity and \(R=m_0\) give
\[
\frac{\mu_2-\mu_1^2}{2}
=\mathbb E_t x^2
=\frac{\mathbb E_t m_0^2}{k}
=\frac{\mu_2+\mu_1^2}{2k}.
\]
Since \((k-1)/(k+1)=\theta/(1+\theta)\), this is exactly
\[
(L_0'(t))^2-\frac\theta{1+\theta}L_0(t)L_0''(t)=0.
\tag{24}
\]
All derivatives at positive tilt exist, regardless of higher untilted moments. If \(h=-L_0'/L_0>0\), equation (24) becomes
\(h'=-h^2/\theta\). The finite positive mean of the shifted variable gives a positive integration constant \(b\), and normalization at zero yields
\[
L_0(s)=\left(\frac b{b+s}\right)^\theta.
\tag{25}
\]
Thus the original scalar law is exactly (2).

Conversely, let a vector over \(\mathbb F\) have independent isotropic Gaussian entries scaled so that each squared norm has gamma shape \(\theta\) and rate \(b\). Its rank-one outer product has transform \(\Delta(I+S/b)^{-\theta}\), the product of the scalar gamma transforms. Adding \(aI\) gives (2) in every matrix size. Its standardized moments are (3), which make (1) an equality. This proves Theorem 1 completely. \(\square\)

## 6. Reproduction and interpretation

The exact checker [fourth_order_product_lift_agent62.py](../sims/fourth_order_product_lift_agent62.py) verifies the moment expansions, moment-matrix determinant, algebraic region identity, degree-four square rejection identity (13b), Jacobi moments, positivity minors of \(Q(J)\), and the radial correction identity (19), using exact symbolic rational arithmetic. The analytic support and gamma-characterization arguments are proved above and are not represented as a finite computational verification.

The inequality is necessary for any matrix size at least two, by compression. The sufficiency theorem is exactly a two-by-two, fourth-order invariant moment theorem. It does not characterize all scalar laws with a product-Laplace lift, does not certify higher-dimensional truncated feasibility, and does not replace the full Jack coefficient criterion. Boundary constructions outside the shifted gamma moments demonstrate the difference between fourth-order feasibility and existence of a genuine full transform.

The sphere, Jacobi, support, and transform identities used here are derived explicitly. The equality classification uses only the elementary second-moment identity on the traceless sphere, also after scalar trace tilting. No Jack expansion or external classification theorem is needed for these proofs.
