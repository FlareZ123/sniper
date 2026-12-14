# Rational exact-rank density with three variable rows, and the sharp four-entry matching obstruction

**Agent 34 companion result.** This note belongs to the Agent 34 review session and does not assert an additional persistent identity or independent review count. It strengthens the four-entry counterexample in `proof.md`, Git blob `8d523565fdbc5dca3e4966a8cc1debf7b12ac08e`, by proving a universal lower bound and identifying exactly which four-entry patterns can fail. The proof is self-contained. No claim of global priority is made. The complete rank and density theorem is a paper proof; the accompanying Lean file certifies only the scalar statements identified in Section 7.

## 1. Main statements

A *rational partial matrix* has some entries fixed to rational constants and its remaining entries independently parametrized by real variables. Density below is in the original parameter coordinates, not just in the resulting matrix entries.

**Theorem 1 (three variable rows or columns).** Suppose every unspecified entry of a rational partial matrix lies in a union of at most three rows, or in a union of at most three columns. There may be arbitrarily many unspecified entries. Rational parameter points are dense in every real exact-rank stratum. Explicitly, for every real completion of rank \(r\) and every \(\varepsilon>0\), there is a rational completion of rank \(r\) whose free entries differ by less than \(\varepsilon\).

The same condition on the nonpoint entries of a closed rational-endpoint interval matrix guarantees rational realization of every real exact rank in that box.

**Corollary 2 (complete classification of four-entry obstruction patterns).** For a pattern of exactly four independent free entries, some rational-endpoint interval filling can contain a real matrix of exact rank \(r\) without any rational matrix of exact rank \(r\) if and only if the four free entries lie in distinct rows and distinct columns: that is, the four positions form a matching.

Consequently four is the smallest possible number of nonpoint entries causing such a failure. The threshold is achieved in size \(4\times4\), at rank two. For every \(r\geq2\), it is also achieved in size \((r+2)\times(r+2)\), at rank \(r\).

**Theorem 3 (three rational rank-one directions).** Let
\[
A(x)=A_0+\sum_{i=1}^{k}x_i u_i v_i^T,\qquad k\leq3,
\]
where \(A_0,u_i,v_i\) are rational and zero direction vectors are allowed. For every integer \(r\), rational parameter points are dense in
\[
\{x\in\mathbb R^k:\operatorname{rank}A(x)=r\}.
\]

For rational matrices, ranks over \(\mathbb Q\) and \(\mathbb R\) agree, since either rank is the maximum order of a nonzero minor.

Theorem 1 is the main structural statement. Theorem 3 follows from it by a block linearization. Corollary 2 then combines Theorem 1 with the existing four-entry example. We prove density first and handle closed interval boundaries explicitly afterward.

## 2. Independently varying rational affine rows

Consider a matrix with \(s\) rows, where row \(i\) has the form
\[
h_i(x_i)=a_i+T_i x_i,
\qquad a_i\in\mathbb Q^n,
\quad T_i:\mathbb R^{d_i}\longrightarrow\mathbb R^n
\]
and \(T_i\) is rational linear. The parameter groups \(x_1,\ldots,x_s\) are independent. Let
\[
S_i=a_i+\operatorname{im}T_i
\]
be the rational affine space of possible row values. Zero-dimensional groups and zero maps are allowed.

### Lemma 4: rational affine solution spaces

Rational points are dense in a nonempty real affine solution space of rational linear equations.

**Proof.** Rational row reduction gives a rational particular solution and a rational basis of the homogeneous solution space. Approximate the real coefficients in this parametrization by rationals. A singleton solution is itself rational. \(\square\)

### Lemma 5: lifting nearby row values to nearby parameters

Suppose rational row values \(h_i'\in S_i\) tend to \(h_i(x_i)\). They can be realized by rational parameters \(x_i'\) tending to \(x_i\).

**Proof.** Choose a rational linear right inverse \(R_i\) for \(T_i\) on \(\operatorname{im}T_i\), extended rational linearly to the ambient row space. Such a map exists by rational bases and row reduction. Then
\[
k_i=x_i-R_i(T_i x_i)\in\ker T_i.
\]
Choose rational \(k_i'\in\ker T_i\) tending to \(k_i\), using Lemma 4, and set
\[
x_i'=R_i(h_i'-a_i)+k_i'.
\]
These are rational, tend to \(x_i\), and satisfy \(a_i+T_i x_i'=h_i'\). This also handles a row kept identically zero at the witness, even if its original parameter vector was irrational. \(\square\)

### Lemma 6: exact rank one for affine row families

For any number \(s\) of independently varying rational affine rows, rational parameter points are dense in the exact-rank-one stratum.

**Proof.** First work with row values; Lemma 5 then lifts them to the original parameters. Fix a rank-one matrix. Keep its zero rows zero. Let \(I\) be the nonempty set of nonzero rows and write these rows as \(t_i v\), with \(v\ne0\) and \(t_i\ne0\).

For each \(i\in I\), let \(V_i\) be the direction space of \(S_i\) and let \(W_i=\operatorname{span}_{\mathbb R}S_i\). These are rational linear spaces. If \(0\in S_i\), then \(S_i=V_i=W_i\). If \(0\notin S_i\), write \(S_i=a_i+V_i\) with rational \(a_i\notin V_i\). There is a rational linear functional \(\varphi_i\) on \(W_i=V_i\oplus\mathbb R a_i\) with
\[
\ker\varphi_i=V_i,\qquad \varphi_i(a_i)=1,
\qquad S_i=\{w\in W_i:\varphi_i(w)=1\}.
\]
Because \(t_i v\in S_i\), we have \(v\in W_i\), and in the latter case
\[
\varphi_i(v)\ne0,\qquad t_i v=\frac{v}{\varphi_i(v)}.
\]

The space \(W=\bigcap_{i\in I}W_i\) is rational linear and contains \(v\). By Lemma 4 choose rational \(v'\in W\) tending to \(v\), keeping \(v'\ne0\) and all the finitely many required \(\varphi_i(v')\ne0\). For a row with \(0\notin S_i\), take
\[
h_i'=\frac{v'}{\varphi_i(v')}.
\]
For a row with \(0\in S_i\), choose a nonzero rational \(t_i'\) tending to \(t_i\) and take \(h_i'=t_i'v'\). Keep the original zero rows zero; their affine spaces contain zero because the witness has that row value.

These rational rows belong to their respective \(S_i\), converge to the original rows, and are all multiples of the same nonzero vector \(v'\). At least one row remains nonzero, so the resulting rank is exactly one. Lemma 5 completes the parameter-density assertion. \(\square\)

### Lemma 7: exact corank one for affine row families

For \(s\geq2\) independently varying rational affine rows, rational parameter points are dense in the exact-rank-\((s-1)\) stratum.

**Proof.** Fix a real parameter vector of rank \(s-1\). Choose a nonzero left-kernel vector \(\lambda=(\lambda_1,\ldots,\lambda_s)\) and normalize one nonzero coordinate \(\lambda_j=1\). Thus
\[
\sum_i\lambda_i(a_i+T_i x_i)=0.
\]
Let \(I=\{i:\lambda_i\ne0\}\), and put \(y_i=\lambda_i x_i\). Regard \((\lambda,y_1,\ldots,y_s)\) as new variables subject to the rational affine equations
\[
\lambda_j=1,\qquad
\lambda_i=0,\ y_i=0\quad(i\notin I),\qquad
\sum_i\lambda_i a_i+\sum_i T_i y_i=0.\tag{1}
\]
The chosen real data solve these equations. By Lemma 4 there are rational solutions \((\lambda',y')\) arbitrarily close to them. Choose them sufficiently close that \(\lambda_i'\ne0\) for all \(i\in I\). For these rows set
\[
x_i'=y_i'/\lambda_i'.
\]
For \(i\notin I\), choose rational \(x_i'\) arbitrarily close to the original \(x_i\); these rows have exactly zero kernel coefficient. The resulting rational parameters tend to the original ones. Equation (1) gives
\[
\sum_i\lambda_i'(a_i+T_i x_i')=0,
\]
and \(\lambda_j'=1\), so the new rank is at most \(s-1\). Work close enough to preserve a nonzero \((s-1)\times(s-1)\) minor of the original matrix. The rank is then exactly \(s-1\). No division is made by an originally zero kernel coefficient. \(\square\)

### Proposition 8: at most three independent affine rows

For a matrix with at most three independently varying rational affine rows, rational parameter points are dense in every exact-rank stratum.

**Proof.** Add fixed zero rows if necessary to make three rows; this adds no parameters or rank. Rank zero is a rational affine system in the parameters, so Lemma 4 applies. Rank one follows from Lemma 6. Rank two follows from Lemma 7 with \(s=3\). Rank three is open, so ordinary rational density applies. These exhaust all possible ranks, including when there are fewer than three columns. \(\square\)

## 3. Quotienting the fixed rows: proof of Theorem 1

After a row permutation, write the partial matrix as
\[
M(x)=\begin{pmatrix}A(x)\\F\end{pmatrix},
\]
where \(A(x)\) consists of the at most three rows containing unspecified entries, and all rows of \(F\) are fixed rationally. Each row of \(A(x)\) depends only on the independent entry variables belonging to that row. Let \(d=\operatorname{rank}F\).

Choose a rational matrix \(Q\) whose columns form a basis for \(\ker F\); it has \(n-d\) columns. The map on row vectors
\[
w\longmapsto wQ
\]
has kernel exactly \(\operatorname{rowspan}F\). Consequently
\[
\boxed{\operatorname{rank}M(x)=d+\operatorname{rank}(A(x)Q).}\tag{2}
\]
Indeed, the row span of \(M\) contains the fixed \(d\)-dimensional row span of \(F\); its image in the quotient by that subspace is the span of the projected rows of \(A\), represented by \(A(x)Q\).

The projected matrix \(A(x)Q\) has at most three rows. Each row is a rational affine function of its own original parameter group, and the groups remain independent. Proposition 8 therefore gives rational parameter points arbitrarily close to any chosen real parameter vector with the same exact projected rank. Identity (2) gives the same exact rank for \(M\). If \(Q\) has no columns, the projected rank is constantly zero and the argument remains valid. Transposition proves the analogous statement for at most three variable columns. This proves the density assertion in Theorem 1. \(\square\)

All intermediate matrices are functions of the same original parameters. No interval constraints are imposed on their transformed entries. In particular, rational row projection cannot distort or discard the original interval constraints: those constraints are applied in the original parameter space after density has been established.

## 4. Closed interval boundaries

To obtain the interval assertion of Theorem 1, fix a real rank-\(r\) member of the closed rational-endpoint box. Freeze every nonpoint entry whose chosen value is rational. This includes every entry on a rational interval boundary. The frozen entries remain rational, and the remaining chosen parameter values lie strictly inside their intervals.

The remaining free entries still lie in at most three rows or at most three columns. Apply Theorem 1 sufficiently close to the original parameter vector that every remaining coordinate stays inside its interval. The result is a rational matrix in the original box with exact rank \(r\). If no free entries remain, the chosen matrix is already rational.

The freezing step is needed: ambient density alone would not ensure that an approximation stays on the allowed side of a closed boundary. It is valid here because every interval boundary is rational and freezing cannot increase the number of variable rows or columns.

## 5. Four-entry matching characterization and sharpness

If four positions do not form a matching, at least two share a row or at least two share a column. Therefore all four positions lie in at most three rows or at most three columns. Theorem 1 gives density for every rational partial filling and rational realization of every real rank in every rational-endpoint interval box with this pattern.

Conversely, consider four independent variables \(x,y,z,w\in[-2,2]\), with every other entry fixed to the displayed rational constant:
\[
M(x,y,z,w)=
\begin{pmatrix}
1&0&z&1\\
0&1&1&w\\
x&1&0&1\\
1&y&1&0
\end{pmatrix}.
\]
Its four variable positions form a matching. The leading identity block gives
\[
\operatorname{rank}M=2+\operatorname{rank}
\begin{pmatrix}
-1-xz&1-x-w\\
1-y-z&-1-yw
\end{pmatrix}.
\]
Thus rank two is equivalent to
\[
xz=-1,\qquad x+w=1,\qquad y+z=1,\qquad yw=-1.
\]
These imply \(x+z=1\), \(y=x\), \(w=z\), and \(x^2-x-1=0\). Conversely, these latter equations imply all four Schur-complement equations. Taking
\[
x=y=\frac{1+\sqrt5}{2},\qquad
z=w=\frac{1-\sqrt5}{2}
\]
gives rank two, with every free value strictly inside \([-2,2]\). A rational rank-two member would give a rational root of \(X^2-X-1\), which has none.

Every other matching of four positions can be put in this pattern by row and column permutations on its four incident rows and columns. Put this example on that four-by-four submatrix and fix all other entries to zero. This supplies a failing rational interval filling for every four-position matching in any larger rectangular matrix. Adding a fixed identity block of size \(r-2\) instead supplies the stated rank-\(r\) example of size \(r+2\).

Any pattern of at most three free entries is contained in at most three rows, so Theorem 1 proves the lower bound of four. This completes Corollary 2. \(\square\)

## 6. Three rational rank-one directions: proof of Theorem 3

It suffices to treat three parameters: append zero directions if fewer are present, and afterward discard the extra rational coordinates. Set
\[
U=[u_1\ u_2\ u_3],\qquad
V=\begin{pmatrix}v_1^T\\v_2^T\\v_3^T\end{pmatrix},\qquad
T(x)=\operatorname{diag}(x_1,x_2,x_3).
\]
Construct
\[
L(x)=\begin{pmatrix}
A_0&U&0\\
0&I_3&T(x)\\
V&0&I_3
\end{pmatrix}.
\]
It has just three variable entries, all within three rows, with every other entry rational. Its lower-right block is invertible for every parameter vector, with inverse
\[
\begin{pmatrix}I_3&T\\0&I_3\end{pmatrix}^{-1}
=\begin{pmatrix}I_3&-T\\0&I_3\end{pmatrix}.
\]
Its Schur complement is
\[
A_0-[U\ 0]
\begin{pmatrix}I_3&-T\\0&I_3\end{pmatrix}
\begin{pmatrix}0\\V\end{pmatrix}
=A_0+UTV=A(x).
\]
Hence
\[
\operatorname{rank}L(x)=6+\operatorname{rank}A(x)\tag{3}
\]
for every real \(x\). Apply Theorem 1 to the exact-rank-\((6+r)\) stratum of \(L\). Its three variable values are exactly the original parameters, so (3) proves Theorem 3. No auxiliary parameter equations or local denominator conditions are introduced. \(\square\)

The rank-one direction hypothesis matters. The affine family `[[1,x],[x,2]]` has rank one only at irrational parameters \(x=\pm\sqrt2\), but its coefficient matrix has rank two. It is not a family covered by Theorem 3. Likewise its repeated parameter is not a pair of independent entry intervals.

## 7. Verification scope and prior comparison

The complete argument above uses rational affine solution spaces, projective directions of affine row spaces, a linearized left-kernel relation, and one exact row-space quotient identity. It makes no genericity assumption and preserves the original parameter coordinates. Rationality of endpoints is used precisely when boundary coordinates are frozen.

**Formal scope.** `ThreeParameterAlgebra34.lean` was successfully checked with Lean 4.36.0-rc2 using `--trust=0 -DwarningAsError=true`. It contains eight scalar theorems over an arbitrary `Lean.Grind.Field`, with \(2\ne0\) where required: the three-diagonal determinant normal form; affine dependence of a two-by-two determinant on a rank-one update; the cubic critical-product identity; both branches of the singular cubic classification; the resulting zero coordinate planes; equality of a quadratic's critical values; and the column-line intersection formula. Every printed theorem uses only `propext`, `Classical.choice`, and `Quot.sound`.

These are generic-field statements, not numerical rational tests. They supported an earlier determinant-based proof and remain independent certified scalar facts. They are **not a Lean formalization of the preferred affine-row proof above**. In particular, rational density, parameter lifting, matrix rank, the row-space quotient, and interval boundary handling remain paper arguments. The actual terminal output is in `three-parameter-lean.log`; no further kernel replay was needed because the Lean source was unchanged.

The closest scoped prior result located is Dressler--Krone, [*Multiple typical ranks in matrix completion*, arXiv:2010.09777v2](https://arxiv.org/pdf/2010.09777), Theorem 3.16, page 9. It explicitly treats patterns with one, two, or three unspecified entries and classifies when corank one is typical for generic fixed data. Their Proposition 2.2 gives rational completion formulas under generic unique completability. Neither statement asserts rational density in every fixed rational fiber, including nongeneric data and singular points. This compares the stated results; it is not a global novelty clearance.

The four-entry construction is already present in A88's reviewed correction. Its precise relation to Bernstein--Blekherman--Sinn, [*Typical and Generic Ranks in Matrix Completion*, arXiv:1802.09513v2](https://arxiv.org/pdf/1802.09513), Example 3.1, is recorded in `independent-review-agent34.md`. This companion does not claim that construction as new. Its additional conclusions are the universal three-variable-row/column theorem and the resulting necessary-and-sufficient four-position matching criterion. The separate prior-specialization HOLD on the original construction is unchanged.

## Appendix A. A reusable multiaffine density lemma

This elementary fact supplies another route to some determinant cases, but is not needed for the stronger affine-row proof above.

**Proposition A.1.** If \(f\in\mathbb Q[x_1,\ldots,x_k]\) has degree at most one in each individual variable, rational zeros are dense in its real zero set, for any number of variables.

**Proof.** Fix a real zero and an arbitrarily small closed box with rational endpoints containing it in its interior. Repeated affine interpolation in each coordinate expresses the zero value as a convex combination of the corner values, with all weights strictly positive.

If a corner value is zero, that corner is a rational zero. Otherwise the corner values have both signs. Connect opposite-sign corners by a path along the edges of the box. Some consecutive corners have opposite signs. On the edge between them, \(f\) is affine with rational endpoint values, so its unique zero has rational coordinates and lies on that edge. Thus every such box contains a rational zero. The argument includes singular zeros without differentiation. A constant polynomial with a zero is identically zero and is included. \(\square\)

For example, the determinant of a matrix varying independently in its diagonal entries is multiaffine. Proposition A.1, together with a protected nonzero minor, gives rational density on its exact-corank-one stratum.

## Appendix B. Meaning of the certified singular-point algebra

The scalar Lean certificates also check the following alternate analysis. After rational translations, a three-by-three variable-diagonal determinant has the form
\[
f(x,y,z)=xyz-a x-b y-c z+d.
\]
At a critical zero,
\[
yz=a,\quad xz=b,\quad xy=c,\quad 2xyz=d.
\]
If \(d\ne0\), then \(x=d/(2a)\), \(y=d/(2b)\), \(z=d/(2c)\). If \(d=0\), some coordinate vanishes; for example, \(x=0\) forces \(b=c=0\), and the plane \(x=0\) consists of determinant zeros. For a multiaffine quadratic, its critical set is rational affine and the polynomial is constant there. These observations explain the theorem statements in the supplement, but no singular-point case analysis is needed in the main proof.
