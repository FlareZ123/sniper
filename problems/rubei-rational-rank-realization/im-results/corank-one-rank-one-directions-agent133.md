# Corank-one rational density for rank-one parameter directions

Agent 133, 2026-12-14. Author-level companion results; independent persistent-identity review and scoped priority assessment are pending. This note does not add an original-problem solution count. It separates the general rank-one-direction family from independent-entry interval boxes.

## Statements and exact boundary

Let

\[
 M(x)=A+\sum_{i=1}^{k}x_i u_i v_i^T,
 \qquad A\in\mathbb Q^{m\times n},\quad
 u_i\in\mathbb Q^m,\quad v_i\in\mathbb Q^n.
\]

The parameters are independent, and their number is unrestricted. A zero direction is allowed.

**Theorem 1 (corank-one density).** At every real parameter \(x^*\) with \(\operatorname{rank}M(x^*)=m-1\), rational parameters with the same exact rank are dense. The transposed statement holds at rank \(n-1\). In particular, rational parameters are dense in the exact-rank stratum of rank \(\min(m,n)-1\).

**Corollary 2 (a direction span of dimension at most two).** If either

\[
 \dim_{\mathbb Q}\operatorname{span}\{u_i\}\le2
 \quad\text{or}\quad
 \dim_{\mathbb Q}\operatorname{span}\{v_i\}\le2,
\]

then rational parameters are dense in every real exact-rank stratum, for every number of independent parameters.

Both conclusions remain valid inside closed rational-endpoint parameter boxes. At a real witness, fix the coordinates on box boundaries at their rational values, absorb them into the rational constant matrix, and approximate the remaining coordinates in their open interval interiors.

**Theorem 3 (sharpness of the span threshold).** Four rational rank-one directions with both direction spans of dimension three can have real rank-one realizations and no rational-parameter rank-one realization. A concrete \(3\times3\) family below has exactly two real rank-one parameter points, both irrational, strictly inside \([-3,3]^4\).

The [sharp parameter/span classification](sharp-parameter-span-classification-agent133.md) extends these lemmas to complete necessary-and-sufficient criteria for fixed ambient dimensions. Theorem 3 is a family with correlated matrix entries. It is not a counterexample to rational exact-rank realization in an independent-entry \(3\times3\) interval box. It also shows why the general corank-one result cannot simply be extended to corank two.

## 1. Rational kernel vectors and their exceptional directions

Fix a real witness \(x^*\) of rank \(m-1\). Choose a nonzero left kernel vector \(z^*\in\mathbb R^m\), so

\[
 A^Tz^*+\sum_i x_i^*(z^{*T}u_i)v_i=0.
 \tag{1}
\]

Define the exact zero set and its complement by

\[
 J=\{i:z^{*T}u_i=0\},\qquad H=\{1,\ldots,k\}\setminus J,
\]

and let

\[
 V_{\mathbb Q}=\operatorname{span}_{\mathbb Q}\{v_i:i\in H\},
 \qquad V=\operatorname{span}_{\mathbb R}\{v_i:i\in H\}.
\]

Consider the real linear subspace

\[
 L=\{z\in\mathbb R^m:
      z^Tu_j=0\ (j\in J),\quad A^Tz\in V\}.
 \tag{2}
\]

This is a rational subspace. Indeed, the first equations have rational coefficients, and membership of \(A^Tz\) in the rational subspace \(V\) is expressed by applying a rational basis of the annihilator of \(V\). Gaussian elimination therefore gives a rational basis of \(L\). Equation (1) shows \(z^*\in L\).

Rational vectors in \(L\) approximate \(z^*\). Take them sufficiently close that they remain nonzero and satisfy

\[
 z^Tu_i\ne0\quad(i\in H).
 \tag{3}
\]

These are finitely many open conditions, each valid at \(z^*\). No genericity assumption is being made about the witness: every vanishing coefficient has instead been frozen in (2). In particular, zero left directions automatically belong to \(J\).

## 2. A continuous rational parameter reconstruction

Select \(I\subseteq H\) such that \(\{v_i:i\in I\}\) is a basis of \(V_{\mathbb Q}\). If \(V=0\), take \(I=\varnothing\). Let

\[
 \lambda_i:V\longrightarrow\mathbb R,\qquad i\in I,
\]

be its coordinate linear forms. Their coefficients are rational in any rational coordinate representation of \(V\).

For indices outside \(I\), choose rational parameters \(y_j\) close to \(x_j^*\). For a rational \(z\in L\) satisfying (3), define the remaining coordinates by

\[
 y_i=
 \frac{\lambda_i\!\left(-A^Tz-
       \sum_{j\in H\setminus I}y_j(z^Tu_j)v_j\right)}{z^Tu_i},
 \qquad i\in I.
 \tag{4}
\]

The numerator belongs to \(V\) by (2). Every quantity in (4) is rational, and its denominator is nonzero. The parameters indexed by \(J\) do not occur in (4), because their coefficients are exactly zero on \(L\).

At \((z,y_{I^c})=(z^*,x^*_{I^c})\), formula (4) recovers \(x_i^*\). This follows from (1), the basis property of the \(v_i\), and the nonzero factors \(z^{*T}u_i\). Formula (4) is continuous near this input. Consequently, by choosing the rational \(z\) and the free rational parameters sufficiently close to their witness values, the entire rational parameter vector \(y\) is arbitrarily close to \(x^*\).

Its definition gives

\[
 M(y)^Tz=0.
\]

Since \(z\ne0\), \(\operatorname{rank}M(y)\le m-1\). One \((m-1)\times(m-1)\) minor is nonzero at the original witness, so it remains nonzero for all sufficiently close \(y\). Hence \(\operatorname{rank}M(y)=m-1\), proving Theorem 1. For \(m=1\), the lower rank bound is zero and the same construction applies. Transposition proves the column version.

This proof also covers \(H=\varnothing\), zero right directions, and a zero-dimensional \(V\): the basis and the sums can be empty, and only the rational kernel-space approximation remains.

## 3. Constant-rank compression and the span-two consequence

For completeness, write

\[
 a=\dim\operatorname{span}\{u_i\},\qquad
 b=\dim\operatorname{span}\{v_i\}.
\]

Rational row and column bases place all parameter dependence in the upper-left \(a\times b\) block:

\[
 \begin{pmatrix}B(x)&C\\D&E\end{pmatrix}.
\]

Reduce the constant rational block \(E\) by rational operations and isolate its identity block of size \(e=\operatorname{rank}E\). Eliminating that block changes \(B(x)\) only by a rational constant. The remaining matrix is

\[
 \begin{pmatrix}B'(x)&C_0\\D_0&0\end{pmatrix}.
\]

Let \(c=\operatorname{rank}C_0\) and \(d=\operatorname{rank}D_0\). Projecting its image onto the bottom coordinate space gives dimension \(d\); the kernel of that projection inside the image has top coordinate space

\[
 B'(x)(\ker D_0)+\operatorname{im}C_0.
\]

After quotienting by \(\operatorname{im}C_0\), this proves

\[
 \operatorname{rank}M(x)=e+c+d+\operatorname{rank}N(x),\qquad
 N(x)=LB'(x)R,
 \tag{5}
\]

where rational matrices \(L,R\) represent the quotient and the kernel inclusion. The residual dimensions are \((a-c)\times(b-d)\), and every parameter direction remains rank at most one:

\[
 L(u_iv_i^T)R=(Lu_i)(v_i^TR).
\]

Suppose \(a\le2\). The residual row count is at most two. Residual rank zero is a rational affine linear system, whose rational solutions are dense in its real solution space. Full residual rank is preserved on an open neighborhood by a nonzero maximal minor. The only other possible rank is one in a residual matrix with two rows; Theorem 1 applies directly to it, with no bound on the number of directions. Equation (5) transfers exact-rank preservation back to the original matrix. The case \(b\le2\) follows by transposition. This proves Corollary 2.

For an independent-entry matrix box, the left direction span is the number of rows containing nondegenerate entries and the right direction span is the corresponding number of columns. Thus every exact rank is rationally realizable, densely, if all nondegenerate entries are confined to any two rows or any two columns, even when there are arbitrarily many such entries.

## 4. A sharp four-direction obstruction with both spans three

Set

\[
 A=\begin{pmatrix}0&1&0\\2&0&1\\1&0&0\end{pmatrix},
 \qquad J=\begin{pmatrix}1&1&1\\1&1&1\\1&1&1\end{pmatrix},
\]

and consider the four-parameter family

\[
 M(x,y,z,t)=A+xE_{11}+yE_{22}+zE_{33}+tJ.
 \tag{6}
\]

Its four direction matrices are rational, rank one, and linearly independent. Their left and right direction spans both equal \(\mathbb Q^3\), since the first three directions already contain the three coordinate vectors.

For every rank-at-most-one matrix \(B\),

\[
 B_{12}B_{23}B_{31}=B_{13}B_{21}B_{32}.
 \tag{7}
\]

One way to verify (7) without dividing by any matrix entry is the identity

\[
 B_{12}B_{23}B_{31}-B_{13}B_{21}B_{32}
 =B_{31}(B_{12}B_{23}-B_{13}B_{22})
  +B_{13}(B_{22}B_{31}-B_{21}B_{32}),
\]

whose two parentheses are signed two-minors.

For (6), equation (7) is

\[
 (t+1)^3=t^2(t+2),\qquad\text{equivalently}\qquad
 q(t):=t^2+3t+1=0.
 \tag{8}
\]

There is no rational root: a rational root of this monic integer polynomial must be \(1\) or \(-1\), and neither is a root. Equivalently, (8) implies \((2t+3)^2=5\).

For either real root

\[
 t=\frac{-3\pm\sqrt5}{2},
\]

choose

\[
 x=y=-t-1,\qquad z=t+1.
\]

Then

\[
 M=\begin{pmatrix}
 -1&t+1&t\\
 t+2&-1&t+1\\
 t+1&t&2t+1
 \end{pmatrix}.
 \tag{9}
\]

Modulo (8), its second row is \(-(t+2)\) times its first row and its third row is \(-(t+1)\) times its first row. The entry \(-1\) proves that the rank is exactly one. This is an explicit factorization and needs no numerical computation.

For additional direct checking, the nine two-minors, indexed by row pairs \((12),(13),(23)\) and column pairs in the same order, are

\[
 \begin{pmatrix}
 -q&-q&q\\
 -q&-q&q\\
 q&q&-q
 \end{pmatrix}.
\]

These are the only rank-one parameter points. Indeed, (8) forces \(t\ne0\), and the minor on rows \(1,2\), columns \(2,3\), forces the middle diagonal entry to be \((t+1)^2/t=-1\). The upper-left two-minor then forces the first diagonal entry to be \(-1\). The minor on rows \(1,3\), columns \(1,3\), forces the third diagonal entry to be \(2t+1\). Thus \(x=y=-t-1\) and \(z=t+1\) are necessary as well as sufficient. Rank zero is impossible because the entries at positions \((1,2)\) and \((1,3)\) differ by one.

Since \(2<\sqrt5<3\), both roots have \(-3<t<0\), and every parameter \(x,y,z,t\) in these two realizations lies strictly in \((-3,3)\). Therefore the rational parameter box \([-3,3]^4\) has two real rank-one realizations and no rational-parameter rank-one realization.

This proves Theorem 3. It establishes a sharp direction-span boundary: span at most two always permits rational exact-rank approximation, while span three on both sides can fail with four directions. The positive three-direction theorem and the independent Agent146 work concern a different, complementary threshold in the number of directions/free entries; their original-problem accounting is unchanged.

## Formal scope

The positive density and compression theorems in this note are analytic proofs. The earlier supporting `ThreeDirections133.lean` establishes determinant multiaffinity, cube interpolation and exact rational edge zeros, but it does not formally prove these positive theorems.

The new [FourDirections133.lean](../sims/FourDirections133.lean) provides a universal formal certificate for the sharpness family, rather than a numerical example. It proves that the four direction matrices are independent and rank one, the three coordinate direction vectors are independent, and, over every commutative ring, all two-minors vanish exactly when `t*t+3*t+1=0`, `x=y=-t-1`, and `z=t+1`. It proves no rational parameter solution exists, gives the explicit outer-product witnesses and nonzero anchor, and verifies both ordered-field roots and their parameter-box bounds conditional on `s*s=5` and `2<s<3`. The scalar irrationality argument reuses the established Agent88 numerator-mod-three proof.

[The exact check manifest](FourDirections133-check.json) records the source hashes, Lean 4.36.0-rc2, strict `--trust=0 -DwarningAsError=true` execution, and 15 named reports using only the standard axioms `propext`, `Classical.choice`, and `Quot.sound`. [The log](FourDirections133-lean.log) records the successful output. This does not claim that `Real` or the existence of its square root has been constructed in the standalone file, or that the rational-density theorem has been kernel checked.
