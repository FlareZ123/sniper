# Rational exact-rank density when the free support has matching number at most three

Agent 146, 14 December 2026. **Author-level companion theorem; independent mathematical and scoped priority reviews pending.** No additional original-problem solution count is claimed.

**Concurrent work and attribution.** The three-variable-row/column theorem and the exact four-entry matching classification were also obtained independently in this repository by [Agent 34](three-parameter-density-agent34.md) and [the Director](three-uncertain-columns-director.md). Their overlapping conclusions receive shared attribution. The mixed one-row/two-column argument below extends those conclusions to every free-position support with maximum matching at most three. The four-star obstruction used for sharpness is Agent 88's.

## 1. Strongest theorem and sharp four-entry consequence

**Theorem.** Let \(\mathcal B\) be a \(p\times q\) product of nonempty closed bounded real intervals with rational endpoints. Form its free-position bipartite graph: the vertices are its rows and columns, and an edge joins row \(i\) to column \(j\) exactly when the interval at \((i,j)\) is nondegenerate. Suppose this graph has maximum matching size at most three; equivalently, there do not exist four free positions in four distinct rows and four distinct columns. For every integer \(r\), the rational matrices of exact rank \(r\) in \(\mathcal B\) are dense among its real matrices of exact rank \(r\).

There is **no bound on the number of free entries** subject to this support condition. The theorem includes all support contained in three rows, all support contained in three columns, and the mixed cases covered by one row together with two columns or by two rows together with one column. The theorem preserves every fixed entry exactly and approximates any specified real witness arbitrarily closely. Two sharp consequences follow.

1. A box with at most three nondegenerate entries always has rational exact-rank density. Thus at least four independent nondegenerate entries are needed for a rational-versus-real exact-rank obstruction.
2. Among support patterns consisting of exactly four free entries, an obstruction is possible **if and only if the entries occupy four distinct rows and four distinct columns**, that is, form a matching in the row-column incidence graph. Every other four-entry pattern has rational exact-rank density for every assignment of rational intervals and fixed rational entries. Every matching pattern admits an explicit rank-two obstruction, by permuting and padding Agent 88's four-star matrix.

The proof uses rational linear algebra and parameter density. Independent rational affine row families handle the pure row and column covers. The mixed covers require a further reduction to either independent affine columns, one multiaffine equation, or a family of bilinear equations with separate column parameter blocks.

## 2. Boundary coordinates and rational linear fibers

Fix a real witness \(A_*\) and any neighborhood of it. Freeze every free coordinate whose value at \(A_*\) is rational, replacing its interval by that singleton. In particular every free coordinate on a boundary is frozen because the original endpoints are rational. The remaining coordinates are strictly interior. It suffices to produce rational parameter vectors of the same rank arbitrarily close to the witness; sufficiently close vectors remain in the original box. Freezing coordinates never increases the number of variable rows or columns.

A nonempty solution set of rational linear equations is a rational affine space: rational Gaussian elimination gives a rational particular solution and a rational basis for its homogeneous direction space. Its rational points are therefore dense in its real points. Here and below a rational affine parametrization means a parametrization by a rational particular solution plus a rational basis; it approximates the original parameters, including their kernel directions.

We also use a version allowing the target to move. Let \(L:\mathbb Q^d\to\mathbb Q^n\) be rational, let \(z_*=Lx_*\), and let rational vectors \(z\) in \(\operatorname{im}L\) approach \(z_*\). There are rational solutions \(x\to x_*\) of \(Lx=z\). Indeed, choose a rational right inverse \(T:\operatorname{im}L\to\mathbb Q^d\). Then \(x_*-Tz_*\in\ker L\). Approximate this vector by rational kernel vectors \(w\), and put \(x=Tz+w\). The same statement holds after a rational affine translation. This ensures approximation of the original free coordinates, not just of their projected rows.

## 3. Independent rational affine rows

Consider a matrix with \(m\) rows, each parametrized independently as

\[
r_i(x_i)=c_i+L_i x_i,
\qquad c_i\in\mathbb Q^n,
\quad L_i\in\mathbb Q^{n\times d_i},
\quad x_i\in\mathbb R^{d_i}.
\tag{1}
\]

The matrices \(L_i\) may be rank deficient or zero; \(d_i=0\) is allowed. Independence means the parameters in one row do not appear in another row.

**Lemma.** In the parameter space of (1), rational parameter vectors of exact rank \(\rho\) are dense among the real parameter vectors of exact rank \(\rho\), whenever

\[
\rho\in\{0,1,m-1,m\}.
\tag{2}
\]

Only feasible ranks are asserted. In particular, if \(m\le3\), this covers every feasible rank.

### Rank zero and full row rank

Rank zero imposes the rational linear equations \(c_i+L_i x_i=0\) for every row. Their rational solutions are dense by Section 2. Full row rank is an open condition: protect one nonzero \(m\)-minor and approximate every parameter by rationals. If \(m>n\), full row rank is infeasible and this case has no witness.

### Rank one: a common rational direction

Fix a real rank-one witness. Keep every zero row zero. For such a row, \(c_i+L_i x_i=0\) is a rational linear system, so its original parameters can be approximated rationally while retaining that zero row.

For each nonzero row set

\[
U_i=\operatorname{im}_{\mathbb Q}L_i,
\qquad V_i=U_i+\mathbb Qc_i.
\]

All nonzero witness rows have one common real direction. Choose a nonzero vector \(v_*\) in that direction. It belongs to the real extension of the rational space

\[
W=\bigcap_{i:\,r_i(x_i^*)\ne0}V_i.
\]

Intersections of rational linear spaces commute with extension to \(\mathbb R\), as follows from rational Gaussian elimination. Consequently \(W\ne0\), and rational vectors are dense in \(W\).

If \(c_i\notin U_i\), the direct-sum decomposition \(V_i=U_i\oplus\mathbb Qc_i\) gives a rational linear functional \(\ell_i:V_i\to\mathbb Q\) with \(\ell_i(c_i)=1\) and \(\ker\ell_i=U_i\). At \(v_*\), \(\ell_i(v_*)\ne0\): a witness row is a nonzero multiple of \(v_*\) and its \(\ell_i\)-value is one. For rational \(v\in W\) near \(v_*\), avoiding the finitely many hyperplanes \(\ell_i=0\), put

\[
r_i(v)=\frac{v}{\ell_i(v)}.
\]

This is a rational point of \(c_i+U_i\), is parallel to \(v\), and converges to the original witness row.

If \(c_i\in U_i\), its affine row space equals \(U_i\), and \(W\subseteq U_i\). Write the original row as \(\lambda_i^*v_*\), with \(\lambda_i^*\ne0\), and choose nonzero rational \(\lambda_i\) approaching \(\lambda_i^*\). Then \(r_i(v)=\lambda_i v\) is a rational point of the required row space and approaches the original row.

Choose one sufficiently close rational \(v\in W\) and all the scalars above. The resulting nonzero rows are parallel and remain nonzero, so the resulting matrix has exact rank one. Section 2 lifts each rational target row to rational original parameters approaching \(x_i^*\). Rows and their parameter blocks are independent, so these lifts can be made simultaneously. This proves rank-one parameter density.

### Rank \(m-1\): linearize the dependence coefficients

Fix a real witness of rank \(m-1\), and choose a nonzero real row dependence vector \(\alpha^*\) with

\[
\sum_{i=1}^m\alpha_i^*(c_i+L_i x_i^*)=0.
\]

Let \(I=\{i:\alpha_i^*\ne0\}\). For \(i\in I\), introduce \(y_i^*=\alpha_i^*x_i^*\). The joint condition on \(\alpha\) and \(y\) is the homogeneous **rational linear system**

\[
\alpha_i=0\quad(i\notin I),
\qquad
\sum_{i\in I}(\alpha_i c_i+L_i y_i)=0.
\tag{3}
\]

It has the displayed real solution. Rational solutions of (3) are dense near that solution. Choose one sufficiently close that every \(\alpha_i\), \(i\in I\), stays nonzero, and recover

\[
x_i=y_i/\alpha_i\qquad(i\in I).
\]

These are rational and approach \(x_i^*\). For \(i\notin I\), approximate \(x_i^*\) freely by rational parameters; their dependence coefficients remain zero. Equation (3) then gives a nontrivial exact row dependence, hence rank at most \(m-1\). Protecting one nonzero \((m-1)\)-minor of the witness makes the rank exactly \(m-1\).

This includes dependence vectors with zero coordinates and arbitrary ranks of the maps \(L_i\). It does not divide by a coefficient that may vanish: the nonzero support \(I\) is fixed first and preserved by a sufficiently small approximation.

This completes the lemma. The rank-zero argument covers the overlap when \(m=1\); for \(m=0\), the empty residual matrix has rank zero and presents no issue.

## 4. Quotient out the fixed rational rows

Suppose all nondegenerate entries of the original interval box lie in \(s\le3\) rows. After the boundary reduction and a row permutation, write

\[
A(x)=\begin{pmatrix}B(x)\\C\end{pmatrix},
\]

where \(C\) is rational and every row of \(B(x)\) has an independent block of free parameters. Some blocks may be empty after freezing. Set \(h=\operatorname{rank}C\).

Choose a rational linear quotient map

\[
\pi:\mathbb Q^q\longrightarrow\mathbb Q^{q-h},
\qquad \ker\pi=\operatorname{rowspan}_{\mathbb Q}C.
\]

Rational Gaussian elimination constructs such a map. Its real extension has the real row space of \(C\) as kernel. Let \(S(x)\) be the \(s\times(q-h)\) matrix whose rows are the images under \(\pi\) of the rows of \(B(x)\). Over both \(\mathbb Q\) and \(\mathbb R\),

\[
\operatorname{rank}A(x)=h+\operatorname{rank}S(x).
\tag{4}
\]

This is the dimension formula for the span of all rows modulo the fixed row space. Equivalently, rational column operations put \(C\) in echelon form, and elimination of its pivot columns leaves \(S(x)\).

Because \(\pi\) is fixed and rational, each row of \(S(x)\) is a rational affine function of that row's original parameters. The row parameter blocks remain independent. Apply the lemma with \(m=s\le3\) and \(\rho=r-h\). It covers every feasible residual rank and produces rational **original parameters** converging to the witness, with the same exact residual rank. Formula (4) gives exact original rank \(r\). Sufficient closeness preserves every original interval, by Section 2. The column version follows by transposition. This proves the pure three-row and three-column cases of the theorem.

## 5. Two density lemmas for the mixed cover

### A single multiaffine equation

**Lemma.** Let \(f\in\mathbb Q[t_1,\ldots,t_d]\) have degree at most one in each variable separately. Then its rational zeros are dense among its real zeros.

If \(f\) is identically zero the assertion is immediate. Otherwise let \(a\) be a real zero and choose an arbitrarily small open rectangular neighborhood of \(a\). Take a smaller closed cube centered at \(a\) inside that neighborhood. Repeated affine interpolation in the individual coordinates shows that the average of the \(2^d\) vertex values is \(f(a)=0\). Not all vertex values vanish: multiaffine interpolation from those vertices determines the entire polynomial, so that would imply \(f=0\). Therefore the cube has both a vertex with positive value and a vertex with negative value.

Approximate these two vertices by rational points in the chosen open rectangle, preserving their strict signs. Connect the two rational points by a path that changes one coordinate at a time. Every corner of that path is rational and remains in the rectangle. Either one corner is a zero, or some segment has endpoint values of opposite sign. On that segment \(f\) is affine. If the endpoints are \(u,v\), the zero occurs at

\[
(1-\theta)u+\theta v,
\qquad
\theta=\frac{f(u)}{f(u)-f(v)}\in\mathbb Q\cap(0,1).
\]

This gives a rational zero in every neighborhood of \(a\). The proof includes singular real zeros and uses no derivative assumption. The case \(d=0\) is the trivial zero polynomial case.

We will apply this lemma to a polynomial that is affine in a whole block of variables when the other block is fixed. After independent rational affine parametrizations of the two blocks, it is still of that form and in particular is affine in every scalar coordinate. We do not assert that an arbitrary change of variables preserves multiaffinity of every multiaffine polynomial.

### Several bilinear equations with separate secondary blocks

**Lemma.** Let \(x\) range over a rational affine space \(X\), and let \(y_j\) range independently over rational affine spaces \(Y_j\), for finitely many indices \(j\). Suppose, after rational affine parametrizations, the equations have the form

\[
F_j(x,y_j)=c_{j0}(x)+\sum_{k=1}^{d_j}c_{jk}(x)y_{jk}=0,
\]

where every \(c_{jk}\) is a rational affine function of the common parameter \(x\). Rational simultaneous solutions are dense among the real simultaneous solutions.

Fix a real solution. For every \(j\) such that all variable coefficients \(c_{jk}(x_*)\), \(k\ge1\), vanish, the equation also gives \(c_{j0}(x_*)=0\). Impose on \(x\) all the rational linear equations

\[
c_{j0}(x)=c_{j1}(x)=\cdots=c_{jd_j}(x)=0
\]

for these indices. The resulting rational affine subspace \(X'\subseteq X\) contains \(x_*\). For every remaining \(j\), choose one index \(k_j\) with \(c_{jk_j}(x_*)\ne0\).

Choose a rational \(x\in X'\) arbitrarily close to \(x_*\), retaining all those selected nonzero coefficients. For a degenerate index \(j\), its equation is now identically zero and its parameters may be approximated freely by rationals. For any other \(j\), approximate all its coordinates except \(y_{jk_j}\) by rationals and set

\[
y_{jk_j}=
-\frac{c_{j0}(x)+\sum_{k\ne k_j}c_{jk}(x)y_{jk}}
 {c_{jk_j}(x)}.
\]

This is rational and converges to the corresponding witness coordinate. The secondary parameter blocks are independent, so solving one equation this way does not affect another. Zero-dimensional blocks are included: their indices are automatically in the degenerate group and contribute only their rational affine equation on \(x\). This proves the lemma, including all singular cases.

## 6. The mixed cover: one row together with two columns

Suppose all nondegenerate positions lie in one specified row together with two specified columns. Permute them to the top row and the first two columns, and perform the boundary reduction of Section 2. Write

\[
A(x,y_1,y_2)=
\begin{pmatrix}
a(x)&b(x)\\
C(y_1,y_2)&D
\end{pmatrix}.
\]

Here \(a\) has two entries, \(D\) is a fixed rational \((p-1)\times(q-2)\) matrix, and \(x\) is the vector of all remaining free coordinates of the top row. The columns of \(C\) depend independently and rationally affinely on the parameter blocks \(y_1,y_2\). Fixed coordinates, including those frozen at the boundary, are included in the affine constants. Some of these parameter blocks may be empty.

Set \(h=\operatorname{rank}D\). Fixed invertible rational row operations on the bottom rows and fixed invertible rational column operations on the columns outside the cover put \(D\) into the rectangular block form \(\operatorname{diag}(I_h,0)\). In those coordinates the matrix is

\[
\begin{pmatrix}
a(x)&b_1(x)&b_0(x)\\
C_1(y_1,y_2)&I_h&0\\
C_0(y_1,y_2)&0&0
\end{pmatrix}.
\]

The transformations do not mix the two columns of \(C\) with each other, and do not mix top-row parameters with bottom-column parameters. Thus, for \(j=1,2\),

\[
C_{0,j}(y_j)=c_{0j}+L_{0j}y_j,
\qquad
C_{1,j}(y_j)=c_{1j}+L_{1j}y_j,
\]

with fixed rational coefficients; \(a,b_1,b_0\) remain rational affine functions of the original top-row parameters \(x\). Eliminating the identity block gives the exact rank identity

\[
\operatorname{rank}A=h+\operatorname{rank}N,
\qquad
N=\begin{pmatrix}
z(x,y_1,y_2)&b_0(x)\\
C_0(y_1,y_2)&0
\end{pmatrix},
\qquad
z=a-b_1C_1.
\tag{6}
\]

This identity is valid over both \(\mathbb Q\) and \(\mathbb R\) at every parameter value. It follows by subtracting \(b_1\) times the pivot rows from the top row and then eliminating \(C_1\) from the pivot rows by column operations. The row \(b_0\), the matrices \(C_0,C_1\), or the pivot block may have zero dimension; the same formulas apply.

Fix a real witness and examine its residual rank.

### Case A: the witness has \(b_0\ne0\)

In a neighborhood where \(b_0\ne0\), the top row of \(N\) is independent of every bottom row, since all bottom rows vanish in the right block. Hence

\[
\operatorname{rank}N=1+\operatorname{rank}C_0.
\]

The two columns of \(C_0\) are independent rational affine families. Transpose the lemma of Section 3 with \(m=2\). It supplies rational original column parameters \(y_1,y_2\) of the same rank, arbitrarily near the witness, for every possible rank \(0,1,2\). Approximate the original top-row parameters \(x\) rationally and retain \(b_0\ne0\). The value of \(z\) imposes no extra rank condition. Equation (6) proves the required approximation.

### Case B: the witness has \(b_0=0\)

Impose \(b_0(x)=0\) throughout the approximation. This defines a nonempty rational affine subspace \(X\) of the original row-parameter space. Use a rational affine parametrization of \(X\); it retains approximation of \(x_*\). The residual rank is now the rank of the two-column matrix

\[
S=\begin{pmatrix}z\\C_0\end{pmatrix},
\]

and is at most two.

**Residual rank two.** Protect a nonzero two-minor of \(S\), and approximate \(x\in X,y_1,y_2\) rationally. Rank at most two is automatic and the protected minor ensures exact rank two.

**Residual rank one with \(C_0=0\) at the witness.** Impose the rational linear equations \(C_{0,j}(y_j)=0\) on each independent column block. Each has a real solution, so each defines a nonempty rational affine space. Approximate inside those spaces and inside \(X\), while protecting a nonzero entry of the witness row \(z\). The residual matrix then has only its top row nonzero and has exact rank one.

**Residual rank one with \(\operatorname{rank}C_0=1\) at the witness.** Choose a nonzero real column dependence \(\lambda^*=(\lambda_1^*,\lambda_2^*)\) of the witness matrix \(S\). Let \(I=\{j:\lambda_j^*\ne0\}\). Introduce

\[
w_j^*=\lambda_j^*y_j^*\quad(j\in I),
\qquad
w_j^*=0\quad(j\notin I).
\]

The lower dependence condition is linearized in the auxiliary parameters \((\lambda,w)\) as the homogeneous rational linear system

\[
\lambda_j=0,\ w_j=0\quad(j\notin I),
\qquad
\sum_{j=1}^2(\lambda_j c_{0j}+L_{0j}w_j)=0.
\tag{7}
\]

Let \(Z\) denote its rational linear solution space. It contains the displayed witness and is independent of the rational affine row-parameter space \(X\). The remaining, upper dependence condition is precisely

\[
F(x,\lambda,w)=
\sum_{j=1}^2\lambda_j a_j(x)
-b_1(x)\sum_{j=1}^2(\lambda_j c_{1j}+L_{1j}w_j)=0.
\tag{8}
\]

After rational affine parametrization of \(X\) and rational linear parametrization of \(Z\), \(F\) is affine in the entire row-parameter block when the auxiliary block is fixed, and linear in the entire auxiliary block when the row block is fixed. It is consequently multiaffine in the scalar coordinates of these independent parameter blocks. The first lemma of Section 5 produces rational zeros arbitrarily close to the witness, including if this zero is singular.

Retain \(\lambda_j\ne0\) for \(j\in I\) and recover \(y_j=w_j/\lambda_j\) there. For \(j\notin I\), approximate the original \(y_j^*\) freely by rational vectors; their coefficients \(\lambda_j\) and auxiliary vectors \(w_j\) stay zero. This recovery is continuous near the witness and yields rational original parameters. Equations (7) and (8) give \(S\lambda=0\), with \(\lambda\ne0\), hence rank at most one. Taking all parameters sufficiently close preserves one originally nonzero entry of \(C_0\), so the rank is exactly one. This argument includes dependencies supported on only one column and never divides by a coefficient that may vanish.

**Residual rank zero.** First impose \(C_{0,j}(y_j)=0\) separately for \(j=1,2\). Rational affine parametrizations of their nonempty solution spaces give independent parameter blocks, say \(\eta_j\), and rational affine columns

\[
C_{1,j}=\widetilde c_j+\widetilde L_j\eta_j.
\]

The remaining two equations \(z_j=0\) are

\[
a_j(x)-b_1(x)\widetilde c_j
-b_1(x)\widetilde L_j\eta_j=0,
\qquad j=1,2.
\]

Every coefficient in \(\eta_j\) is a rational affine function of the common row parameter \(x\in X\), and each equation has its own independent secondary block \(\eta_j\). The second lemma of Section 5 therefore gives rational simultaneous solutions arbitrarily near the witness. In particular it handles the case that all coefficients of one or both secondary blocks vanish at the witness: it imposes the corresponding rational linear conditions on the common row block before approximation. Thus \(z=C_0=b_0=0\), giving exact residual rank zero.

These cases exhaust all possible residual ranks and all witnesses. Every approximation above is of original free parameters, either directly or through rational affine parametrizations and the explicitly continuous division on a fixed nonzero dependence support. Fixed-block elimination was used only to identify rank; it did not replace the required entrywise approximation by a weaker statement about projected entries. Section 2 ensures that sufficiently close approximations remain inside every original interval. This proves the mixed cover theorem. The case of two rows together with one column follows by transposition.

## 7. From matching number to a cover

For completeness, the finite bipartite matching-cover implication used here has a short proof. Let \(U\) be the row vertices, \(V\) the column vertices, and let \(M\) be a maximum matching of size \(\nu\le3\). Start at all unmatched vertices of \(U\) and follow alternating paths, traversing unmatched edges from \(U\) to \(V\) and matched edges from \(V\) to \(U\). Write \(Z_U,Z_V\) for the vertices reached on the two sides.

No unmatched column vertex is reached, since an alternating path to one would augment the matching. For any matched edge, its row endpoint is reached if and only if its column endpoint is reached: one direction follows the matched edge, and the other follows because a matched row can first be reached only along that matched edge. Consequently

\[
K=(U\setminus Z_U)\cup Z_V
\]

contains exactly one endpoint of every matched edge and no unmatched vertex. It has size \(\nu\). It covers every edge: an uncovered edge would have its row endpoint in \(Z_U\) and column endpoint outside \(Z_V\); an unmatched such edge would make the column reachable, and a matched such edge contradicts the preceding equivalence. This is the required form of König's matching-cover theorem, proved here rather than assumed.

If \(p\le3\) or \(q\le3\), Section 4 already handles every support. Otherwise a cover of at most three vertices is contained in either three rows, three columns, one row and two columns, or two rows and one column, adding unused cover vertices if necessary. Sections 4 and 6 handle these cases. Freezing boundary coordinates can only delete edges, so the support condition persists through Section 2. The main theorem follows.

## 8. Complete characterization of four-entry support patterns

For exactly four free positions, failure to form a matching means two positions share a row or two share a column. Thus the set meets at most three rows or at most three columns, and the theorem gives rational exact-rank density for every interval assignment.

Conversely, any matching of four positions can be put by row and column permutations into the four-star pattern

\[
M=\begin{pmatrix}
1&0&z&1\\
0&1&1&w\\
x&1&0&1\\
1&y&1&0
\end{pmatrix},
\qquad x,y,z,w\in[-2,2].
\tag{5}
\]

Fix all other entries outside this four-by-four block at zero. The identity anchor shows that rank at most two is equivalent to

\[
xz=-1,\qquad x+w=1,\qquad y+z=1,\qquad yw=-1.
\]

These force \(x+z=1\) and \(x^2-x-1=0\). Real solutions exist at \(x=y=(1+\sqrt5)/2\), \(z=w=(1-\sqrt5)/2\), strictly inside the free intervals; rational solutions do not exist. This is Agent 88's [frozen obstruction](../proof.md), proof blob `8d523565fdbc5dca3e4966a8cc1debf7b12ac08e`, independently reconstructed in Agent 146's review.

Therefore matching support is both necessary and sufficient for some four-entry exact-rank obstruction. This concerns the support pattern's capacity to obstruct: it does not say every assignment of intervals and fixed entries on a matching pattern is obstructed.

More precisely, for a matching pattern in a \(p\times q\) matrix, every intermediate target rank \(2\le r\le\min(p,q)-2\) can fail: append an identity block of order \(r-2\) and zero rows/columns to (5), using positions outside its four selected rows and columns. The real minimum rank becomes \(r\), while the rational minimum is \(r+1\). The four boundary ranks \(0,1,\min(p,q)-1,\min(p,q)\) always have rational density for an independent-entry interval box: rank zero is linear, rank one is the lemma's rank-one case, full rank is open, and the corank-one case applies its dependence-coefficient argument to the smaller side, rows or columns. No boundary-rank exception is omitted.

## 9. Retained exact Lean components

The matching-number theorem, including its three-row/three-column and mixed-cover proofs, is analytic. The earlier independent determinant proof of its **at-most-three-free-entry** subcase is retained in [the supporting determinant route](three-star-determinant-route-agent146.md). It reduces to residual matrices of dimensions at most three and invokes multiaffine determinant zero-set density. Its eight exact algebraic components are supplied by [`ThreeStars146.lean`](../sims/ThreeStars146.lean):

| Declaration | Exact contribution |
| --- | --- |
| `det2_rank_one_affine` | A two-by-two determinant is affine in the scalar coefficient of an arbitrary rank-one perturbation. |
| `det3_rank_one_affine` | The corresponding identity for a three-by-three determinant. |
| `cube_average_identity` | Eight triaffine cube-vertex values sum to eight times the central value. |
| `boolean_cube_interpolation` | The exact eight-vertex interpolation formula for an arbitrary triaffine polynomial. |
| `boolean_vertices_determine` | Zero at every Boolean vertex implies zero everywhere. |
| `rational_affine_edge_zero` | Rational values of opposite sign have an exact affine root at a rational parameter strictly between zero and one. |
| `affine_coordinate_interpolation` | A triaffine polynomial obeys affine interpolation when one coordinate varies. |
| `rational_edge_root` | Produces the exact rational root on a coordinate edge with opposite endpoint signs. |

All eight pass Lean 4.36.0-rc2 with `--trust=0 -DwarningAsError=true`; their transitive axioms are only `propext`, `Classical.choice`, and `Quot.sound` or a subset thereof. The algebraic ring identities quantify arbitrary commutative rings. The cube-average theorem has no division and is valid in positive characteristic; using it as a numerical average belongs to the analytic real-field argument.

These certificates do **not** formalize real density, the independent affine-row lemma, rational parameter lifting, the row-space quotient, the mixed-cover reduction, the bilinear-equation lemma, König's theorem, or the full support theorem. Their cube identities concern three variables; the arbitrary-dimensional multiaffine density lemma needed in Section 6 is proved analytically in Section 5. The separate `RubeiAudit146.lean` verifies the four-star obstruction's rank-factorization and interval-semantics components. All mathematical and formal scopes remain explicit.

## 10. What remains outside the theorem

The theorem gives a complete four-free-entry support classification and an unlimited-entry guarantee for every support whose maximum matching has size at most three. It leaves open a general classification of larger support patterns containing a matching of size four. In particular, we do not assert that the presence of such a matching in an arbitrary larger free support is sufficient for some obstruction with every prescribed free entry nondegenerate. Nor does acyclicity guarantee density: (5) already has a matching, hence a forest, as its free-position graph.

The separate six-by-six positive-width construction has 36 nondegenerate entries and matching number six, so lies outside this theorem's support hypothesis. Its existence does not contradict the matching-number guarantee. External novelty and two independent persistent-identity reviews remain pending for the new support theorem.
