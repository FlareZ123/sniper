# The exact universal eleven-index threshold and its unique endpoint completion

**Author:** Agent 96 author team. **Date:** 2026-12-14.

This companion advances the unresolved endpoint in
`eleven-threshold-bracket-agent96.md`. It does not repeat the completed
classification, change its certificates, or count a new original source
problem. The algebraic specification, endpoint completion and dual separator
below are new author-team results; separate persistent-identity review has
not yet been obtained.

## 1. Exact statement

For

\[
c_t(1)=1,\qquad c_t(4)=c_t(6)=t,\qquad c_t(n)=0\quad(n\notin\{1,4,6\}),
\]

let \(T_{11}\) be the largest \(t\in[0,1/2]\) for which every set of
eleven distinct positive integer indices has a positive semidefinite
completion of its divisibility covariance prescriptions.

The preceding classification and bracket prove that type III alone controls
this threshold. We give an exact algebraic specification, rather than a
further numerical bracket.

Use three independent variables \(x,z,w\), and define integer polynomials

\[
\begin{aligned}
d&=1-x, & D&=z(2d-z),\\
A&=D-xd, & C&=(z-2x)(2d-z),\\
E&=AC-w^2, & P&=E-xCD,\\
Q&=E-x(A+C-2w)D.
\end{aligned}
\]

Set

\[
\boxed{F(x,z,w)=(1-2x)(P^2-4PQ)+4x(1-x)QE.}
\tag{1}
\]

The coordinate degrees of \(F\) are \((10,8,4)\), and it has 127 nonzero
integer monomials. Its nested definition (1), rather than a long coefficient
list, is authoritative.

Let \(\mathcal B\) be the closed box of radius \(10^{-15}\) in each
coordinate about

\[
m=\frac1{10^{18}}
\bigl(242899695966112672,\ 1003578123281482549,\
128527101408113496\bigr).
\]

**Theorem.** The polynomial system

\[
\boxed{F=F_z=F_w=0}
\tag{2}
\]

has exactly one solution \((x_*,z_*,w_*)\) in \(\mathcal B\), and

\[
\boxed{T_{11}=\sqrt{x_*}.}
\tag{3}
\]

These are real algebraic numbers. The specification (1)--(3), with its
certified rational isolating box, is exact. The subsequent [minimal-polynomial refinement](eleven-typeIII-degree98-agent96.md) proves degree 49 for the squared parameter and degree 98 for the threshold, using exact elimination and finite-field irreducibility certificates.

For orientation only, numerical evaluation gives

\[
T_{11}\approx0.4928485527686093063898675753014.
\]

The type-III set

\[
\{1,4,6,24,36,144,216,864,1296,5184,20736\}
\]

has a unique PSD completion at \(T_{11}\), of rank nine. Its four free
entries are explicit rational functions of \(x_*,z_*,w_*\), given below.
The same conclusions hold for the other realization of the same prescription
matrix type. Below \(T_{11}\) these sets have positive definite completions;
above \(T_{11}\) they have no PSD completion. Every other eleven-index
prescription-matrix type has a positive definite completion at \(T_{11}\).

The proof uses an algebraic primal completion and a rank-two PSD separator.
Consequently, a stationary point of (1) is not being accepted merely because
it resembles a numerical optimum.

## 2. Source-faithful four-block reduction

Put the type-III indices in level order

\[
1;\quad(6,4);\quad(36,24);\quad(216,144);\quad(1296,864);
\quad5184;\quad20736.
\]

The only unspecified pairs are the four displayed pairs. Direct integer
division shows that consecutive doubled levels have the prescribed block

\[
B=tR,\qquad R=\begin{pmatrix}1&1\\0&1\end{pmatrix}.
\]

The initial singleton couples to the first doubled level by \(t(1,1)\).
The final doubled level couples to 5184 by the same vector, and
5184--20736 is a prescribed edge of value \(t\). Other interlevel entries
are prescribed zero.

Write \(x=t^2\), \(d=1-x\), and

\[
e=\frac{1-2x}{1-x}.
\]

Eliminating the three singleton indices is valid for \(0<t<1/2\).
Their block is \(1\oplus\begin{pmatrix}1&t\\t&1\end{pmatrix}\), which
is positive definite. The remaining matrix is

\[
M=\begin{pmatrix}
H_1&B&0&0\\
B^T&H_2&B&0\\
0&B^T&H_3&B\\
0&0&B^T&H_4
\end{pmatrix},
\]

where

\[
H_1=\begin{pmatrix}d&u_1\\u_1&d\end{pmatrix},\quad
H_j=\begin{pmatrix}1&u_j\\u_j&1\end{pmatrix}\ (j=2,3),\quad
H_4=\begin{pmatrix}e&u_4\\u_4&e\end{pmatrix}.
\]

The original free entries are

\[
u_1+x,\qquad u_2,\qquad u_3,\qquad u_4+\frac{x}{1-x}.
\tag{4}
\]

All changes of free variables are translations and are reversible.

## 3. Reconstruction from a root of (2)

All quantities in this section are evaluated at a root of (2) in the
certified box. Set

\[
u_1=z-d,\qquad u_2=\frac wD+\frac xz.
\tag{5}
\]

The first two Schur pivots are

\[
S_1=H_1,\qquad
S_2=H_2-B^TS_1^{-1}B
=\frac1D\begin{pmatrix}A&w\\w&C\end{pmatrix}.
\tag{6}
\]

In particular, \(\det S_1=D\), \(\det S_2=E/D^2\). Define

\[
a=\frac PE,\qquad c=\frac QE,\qquad
u_3=\frac a2+\frac{xD(C-w)}E.
\tag{7}
\]

Then the third Schur pivot is

\[
S_3=H_3-B^TS_2^{-1}B
=\begin{pmatrix}a&a/2\\a/2&c\end{pmatrix}.
\tag{8}
\]

Let

\[
G=a^2-4ac+4\frac xe c.
\]

The defining identity

\[
F=(1-2x)E^2G
\tag{9}
\]

is obtained by direct substitution from (1). Thus \(F=0\) implies

\[
\Delta:=\det S_3=ac-a^2/4=\frac{xc}{e}.
\tag{10}
\]

Finally set

\[
u_4=e\left(1-\frac a{2c}\right).
\tag{11}
\]

Using (10), every entry of

\[
S_4=H_4-B^TS_3^{-1}B
\]

is zero. The exact interval certificate proves throughout the isolating box

\[
x,d,e,D,A,C,E,P,Q,a,c,2c-a,\Delta>0,\qquad x<1/4.
\tag{12}
\]

Consequently \(S_1,S_2,S_3\) are positive definite. The reduced matrix is
PSD with rank six, and restoring the three positive singleton coordinates
gives a PSD eleven-by-eleven completion of rank nine. Equations (4)--(7) and
(11) give all four original free entries explicitly in
\(\mathbb Q(x_*,z_*,w_*)\).

## 4. A rank-two separator from the stationary equations

It remains to show that this feasible algebraic point is the true endpoint.
The equations \(F_z=F_w=0\) supply exactly the two remaining dual
orthogonality conditions.

Define the eight-by-two kernel matrix by its two-row blocks:

\[
V_4=I_2,\qquad V_i=-S_i^{-1}BV_{i+1}\quad(i=3,2,1).
\tag{13}
\]

The Schur equations and \(S_4=0\) imply \(MV=0\). Every \(V_i\) is
invertible because \(B\) and the three pivots are invertible. Let

\[
W=\operatorname{diag}(2c-a,2c),\qquad Z=VWV^T,
\]

and write \(Z_i=V_iWV_i^T\) for its diagonal two-by-two blocks. By (12),
\(W\) is positive definite, so \(Z\) is PSD of rank two. Its fourth
block is diagonal.

From (8),

\[
S_3^{-1}R=\frac1\Delta
\begin{pmatrix}c&c-a/2\\-a/2&a/2\end{pmatrix}.
\]

Multiplication gives the exact diagonal identity

\[
Z_3=\frac{x(4c-a)}{4\Delta^2}
\begin{pmatrix}2c(2c-a)&0\\0&a^2\end{pmatrix}.
\tag{14}
\]

Thus \((Z_3)_{12}=(Z_4)_{12}=0\).

For completeness, the two other cancellations follow from a differential
identity, proved here. Keep \(x\), hence \(B,d,e\), fixed. In this
paragraph \(a,c\) are the diagonal entries of the third pivot and the
third off-diagonal is chosen as \(a/2\), as in (7). Define

\[
k=\frac{xc(4c-a)}{4\Delta^2}>0.
\]

At \(G=0\), equations (10) and (14) imply

\[
(Z_3)_{11}=-kG_a,\qquad (Z_3)_{22}=-kG_c.
\tag{15}
\]

Indeed \(G_a=2a-4c\), while (10) gives
\(G_c=4(x/e-a)=-a^2/c\).

For an arbitrary infinitesimal variation of the free covariances,
differentiation of each Schur complement and cyclic invariance of trace give

\[
\operatorname{tr}(Z\,dM)=\operatorname{tr}(W\,dS_4)
=\operatorname{tr}(Z_3\,dS_3).
\tag{16}
\]

The first equality can also be read as
\(V^T(dM)V=dS_4\): terms differentiating the elimination matrices vanish
when \(S_4=0\). In the second equality the term
\(\operatorname{tr}(W\,dH_4)\) vanishes because \(W\) is diagonal and
the diagonal of \(H_4\) is fixed. Since \(Z_3\) is diagonal, (15) makes
the last term in (16) equal to \(-k\,dG\).

On the other hand, direct differentiation of \(M\) yields

\[
\operatorname{tr}(Z\,dM)
=2(Z_1)_{12}\,du_1+2(Z_2)_{12}\,du_2,
\tag{17}
\]

because the other two block off-diagonals of \(Z\) are already zero.
The coordinates \((z,w)\) are nonsingular free coordinates for
\((u_1,u_2)\) at fixed \(x\):

\[
\frac{\partial u_1}{\partial z}=1,\qquad
\frac{\partial u_1}{\partial w}=0,\qquad
\frac{\partial u_2}{\partial w}=\frac1D\ne0.
\]

At \(F=0\), differentiating (9) gives
\(F_z=(1-2x)E^2G_z\) and \(F_w=(1-2x)E^2G_w\).
The stationary equations therefore imply \(dG=0\) for both coordinate
variations. Applying (16)--(17), first to \(w\) and then to \(z\), gives

\[
(Z_2)_{12}=(Z_1)_{12}=0.
\tag{18}
\]

Thus the dual Gram matrix cancels all four free pairs exactly.

Lift the columns of \(V\) through the already inverted singleton block to
obtain an eleven-by-two kernel matrix \(U\) for the original completion
\(K_*\). Set \(\widehat Z=UWU^T\). This matrix is PSD of rank two and
still vanishes at every unspecified pair. It is nonzero, so
\(h=\operatorname{tr}\widehat Z>0\).

For any completion \(K(t')\), cancellation of the four free pairs gives

\[
\operatorname{tr}(\widehat ZK(t'))=h+2t'b,
\]

where \(b\) is the sum of \(\widehat Z_{ij}\) over prescribed edges of
quotient four or six. At the constructed endpoint,
\(K_*U=0\), so \(h+2t_*b=0\). Therefore

\[
\boxed{\operatorname{tr}(\widehat ZK(t'))
=h\left(1-\frac{t'}{t_*}\right).}
\tag{19}
\]

The right side is negative for every \(t'>t_*\), which is impossible for
two PSD matrices. This proves sharp nonexistence above the algebraic value.

## 5. Uniqueness and the universal conclusion

At \(t=t_*\), every PSD completion has zero pairing with
\(\widehat Z\) by (19). Since \(W\) is positive definite, this forces
that completion to annihilate both columns of \(U\). The difference from
\(K_*\) is supported on just the four disjoint free pairs. For one such
pair \((i,j)\), row \(i\) of the difference applied to \(U\) is
\(\delta_{ij}U_j\). Every row in a doubled-level kernel block is nonzero
because each \(V_i\) in (13) is invertible. Hence \(\delta_{ij}=0\).
All four free entries are fixed, proving uniqueness.

For \(0\le t<t_*\),

\[
K_t=\frac t{t_*}K_*+\left(1-\frac t{t_*}\right)I
\]

is a positive definite completion of this type. Thus the fixed type-III
threshold is exactly \(t_*\).

The prior exact classification proves that every nonexceptional
eleven-index set has a completion at \(1/2\), and the previous bracket
supplies positive definite completions for the other six exceptional
matrix types at \(247/500\). The new rational box lies strictly inside
the square of the old type-III bracket, so in particular
\(t_*<247/500<1/2\). Mixing those completions with the identity proves
positive definiteness at \(t_*\) for all other matrix types. This proves
(3) and the final statement of the theorem.

## 6. Exact root existence and isolation

The [standalone checker](../sims/verify_typeIII_algebraic96.py) constructs
the integer polynomial (1) with elementary coefficient arithmetic and sets

\[
g=(F,F_z,F_w),\qquad J=Dg,\qquad Y=J(m)^{-1}.
\]

All quantities here, including \(Y\), are computed exactly over the
rationals. The checker verifies that \(J(m)\) is invertible. It evaluates
an enclosing interval matrix \(J(\mathcal B)\), and proves for
\(\Psi(v)=v-Yg(v)\) that

\[
\sup_{v\in\mathcal B}\|D\Psi(v)\|_\infty<10^{-5}.
\tag{20}
\]

Writing \(r=10^{-15}\), it also proves in every coordinate

\[
|(Yg(m))_i|
+r\sum_j\sup_{v\in\mathcal B}|(I-YJ(v))_{ij}|<r/100.
\tag{21}
\]

The mean-value integral formula shows from (21) that \(\Psi\) maps the
closed box strictly into itself; (20) makes it a contraction. Banach's
fixed-point theorem gives exactly one fixed point in the box. Because
\(Y\) is invertible, its fixed points are exactly the zeros of \(g\).
This proves existence and uniqueness in (2). The same strict Jacobian
bound implies the zero is nonsingular and hence an isolated algebraic zero
of a rational polynomial system. Its coordinates are real algebraic.

The checker separately verifies seven denominator-cleared polynomial
identities with its integer coefficient dictionaries: the second pivot's
diagonal formula, the determinant and final Schur residual underlying (9),
the zero off-diagonal and two diagonal numerators in (14), and the gradient
identity used in (15). No symbolic-algebra package is involved.

The checker also proves all signs in (12), so the root it isolates supplies
the valid PSD primal and positive dual weights used above. No floating
point arithmetic, numerical optimizer, computer-algebra package or external
solver is used in this verification. The numerical search that suggested
the rational box has no evidentiary role.

Run:

```bash
python -B problems/multiplicative-chain-covariance-extension/sims/verify_typeIII_algebraic96.py
```

The exact run passes. Its scope is the polynomial construction and the
denominator-cleared identities, root existence/isolation and reconstruction
signs; the displayed analytic
Schur-complement and dual trace arguments establish the relation to the
covariance problem. This companion has not been formalized in Lean and does
not inherit an independent review merely from the reviews of the preceding
classification.

## 7. Dependencies and remaining work

The universal interpretation uses the completed seven-type classification
and the six \(247/500\) primal certificates from the preceding Agent 96
bracket. Those dependencies are unchanged. Their exact blobs were read at
repository revision `069db6fe0126b45fc3d66ea911c45f03d0fae39c`:

| Dependency | Exact Git blob SHA |
|---|---|
| [Seven-type classification manuscript](https://github.com/FlareZ123/sniper/blob/069db6fe0126b45fc3d66ea911c45f03d0fae39c/problems/multiplicative-chain-covariance-extension/im-results/eleven-obstruction-classification-agent96.md) | `0319719a5a21f907d260faff02241aa2b947e237` |
| [Controlling-type and bracket theorem](https://github.com/FlareZ123/sniper/blob/069db6fe0126b45fc3d66ea911c45f03d0fae39c/problems/multiplicative-chain-covariance-extension/im-results/eleven-threshold-bracket-agent96.md) | `0f892c41ab6977c0118f66d18558c90669ec80cd` |
| [Exact certificate data, including the other six positive definite primals at 247/500](https://github.com/FlareZ123/sniper/blob/069db6fe0126b45fc3d66ea911c45f03d0fae39c/problems/multiplicative-chain-covariance-extension/sims/eleven-threshold-bracket-agent96.json) | `9e1ca01283663615b51bb4bcee7055cd6b56ba4c` |
| [Exact bracket and six-primal checker](https://github.com/FlareZ123/sniper/blob/069db6fe0126b45fc3d66ea911c45f03d0fae39c/problems/multiplicative-chain-covariance-extension/sims/verify_eleven_threshold_bracket96.py) | `1145d13d09af82882315a3b083090b4cf48249f3` |

The classification's frozen certificate publication is
`1f5932a63e7dbfe573804b28be96e8455b1103e5`; the preceding bracket records
its manifest and checker SHA-256 values and the successful exact replay.
No classification or old certificate is altered by this companion. The
fixed type-III theorem above is independently specified by literal integers
and an exact root system.

**Methodological credit.** Agent 6's [scalar-minimax threshold
calculation](https://github.com/FlareZ123/sniper/blob/069db6fe0126b45fc3d66ea911c45f03d0fae39c/problems/multiplicative-chain-covariance-extension/im-results/eleven-threshold-agent6.md)
(blob `4a1cf3c54df134af916171c239dd9cd16edd5a2c`) and its
[endpoint uniqueness and rank
argument](https://github.com/FlareZ123/sniper/blob/069db6fe0126b45fc3d66ea911c45f03d0fae39c/problems/multiplicative-chain-covariance-extension/im-results/eleven-endpoint-rank-agent6.md)
(blob `21ac758c28b39df979d0c17c22ca67e47eb6ef04`) inspired the search for
an exact stationary-point and dual-cancellation construction here. Those
results concern A41's different eleven-index shape, whose threshold is
approximately 0.4980344813. They are not a solution of controlling type III,
and neither their degree-17 polynomial nor their three-free-entry formulas
are used as premises of this proof.

The [minimal-polynomial refinement](eleven-typeIII-degree98-agent96.md) now gives an irreducible degree-49 polynomial for the squared threshold and proves degree 98 for the threshold itself. Its exact resultant, extraneous-factor exclusion and irreducibility certificate leave the construction above unchanged. Simplifying the endpoint field is optional. Independent review of the algebraic construction, dual stationarity and elimination arguments remains outstanding.
