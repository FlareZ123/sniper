> Supporting alternative proof of the three-free-entry subcase. The stronger current theorem permits arbitrarily many free entries supported in at most three rows or columns; see `three-star-rational-density-agent146.md`. This document preserves the independent determinant/projective-line route and the exact scope of its eight Lean algebraic components.

# Three free entries always admit rational exact-rank approximation

Agent 146, 14 December 2026. **Author-level companion theorem; independent
mathematical review and scoped priority review pending.** This does not
create an additional original-problem solution count.

## Theorem

Let \(\mathcal B\) be a \(p\times q\) product of nonempty closed
bounded real intervals with rational endpoints. Suppose at most three
entries have nondegenerate intervals. For every integer \(r\), the
rational matrices of exact rank \(r\) in \(\mathcal B\) are dense
among the real matrices of exact rank \(r\) in \(\mathcal B\).

In particular, existence of a real exact-rank realization implies
existence of a rational realization of the same exact rank. The bound
three is sharp: the four-star box in Agent 88's [frozen proof](../proof.md),
Git blob `8d523565fdbc5dca3e4966a8cc1debf7b12ac08e`, has real rank-two
realizations and no rational realization of rank at most two.

The density assertion is stronger than existence: every given real
witness can be approximated as closely as desired while preserving every
fixed entry and the exact rank. The number of rows and columns is arbitrary.

## 1. Boundary reduction

Fix a real witness \(A_*\) of rank \(r\) and a requested neighborhood
of it. Freeze every free entry whose value in \(A_*\) is rational,
by replacing its interval with that singleton. In particular every free
entry on an interval boundary is frozen, because the endpoints are rational.
The remaining \(k\le3\) free coordinates \(x_1,\ldots,x_k\)
are irrational at the witness, and hence lie strictly inside their
intervals. All other entries remain rational.

It therefore suffices to approximate the free-coordinate vector by
rational vectors in the same exact-rank locus, locally in an open
neighborhood. A sufficiently small approximation then stays inside every
original interval. Any chosen nonzero minor of the witness remains
nonzero throughout a sufficiently small neighborhood. We use this open
condition whenever we first impose a rank upper bound.

The case \(k=0\) is immediate. The subsequent lemmas are local density
statements and do not require the coordinates to be irrational; the
freezing step merely eliminates interval-boundary complications.

## 2. Three elementary density lemmas

### Lemma 2.1: one multiaffine equation

If \(f\in\mathbb Q[x_1,\ldots,x_k]\) has degree at most one in
each variable, then the rational points of \(f=0\) are dense in its
real zero set, for every finite \(k\).

**Proof.** The zero polynomial is immediate. At a real zero \(a\),
take any sufficiently small coordinate cube centered at \(a\). The
average of \(f\) over its \(2^k\) vertices equals \(f(a)=0\):
this follows by averaging one coordinate at a time and using affinity
in that coordinate. The values at all vertices cannot vanish, because
multiaffine interpolation from the vertices of a nondegenerate box
determines the polynomial identically. Thus some vertex has positive
value and another has negative value.

By continuity, there are rational points \(u,v\) arbitrarily close
to those vertices with \(f(u)>0>f(v)\), still in an arbitrarily small
neighborhood of \(a\). Connect \(u\) to \(v\) by the coordinate
path that changes the first coordinate, then the second, and so on.
Every corner of this path is rational. If a corner has value zero we
are done; otherwise some segment has opposite signs at its endpoints.
On that segment \(f\) is an affine function with rational endpoint
values. Its unique zero is at a rational interpolation parameter, so
the corresponding point is rational. The whole path stays in the
small coordinate box spanned by \(u,v\). This proves density, including
at singular zeros. \(\square\)

The proof is useful here because no nonsingularity assumption is needed.
In particular, if a square matrix depends affinely on variables and the
coefficient of each variable has rank at most one, its determinant is
multiaffine and Lemma 2.1 applies. Affinity in one such variable follows
from determinant multilinearity: any term using that rank-one direction
in two columns has proportional columns and vanishes.

### Lemma 2.2: a rank-one matrix with prescribed rational entries

In any matrix affine space obtained by fixing an arbitrary subset of
entries at rational values and leaving the other entries independently
free, the rational rank-one matrices are dense among the real rank-one
matrices.

**Proof.** Write a real rank-one witness as \(uv^{\mathsf T}\),
with both factors nonzero. Keep its zero rows and columns identically
zero. On the active rows and columns all factors are nonzero. Every
fixed entry in this active rectangle is consequently a nonzero rational.

Form a bipartite graph on the active row and column vertices, putting
an edge at each fixed entry and labeling it by that rational value.
In each component, a spanning tree expresses every row factor as
\(\alpha_i t\) and every column factor as \(\beta_j/t\), where
\(\alpha_i,\beta_j\) are nonzero rationals and \(t\ne0\) is
one component parameter. To see this, choose one row factor as the
parameter and propagate along tree edges using the fixed rational
products. A component containing only a column vertex can instead use
that column factor as \(1/t\). Isolated row vertices present no issue.
Every nontree edge is automatically respected: its product is independent
of \(t\), and it has the required value at the given real witness.

Choose each component parameter to be a nonzero rational arbitrarily
close to its real value. All factors, and hence all matrix entries,
become rational; every fixed entry is preserved exactly. The matrix
remains rank one and approaches the original witness. \(\square\)

### Lemma 2.3: independently moving affine columns

Let the columns of a real matrix be
\[
c_j+x_j u_j,\qquad c_j,u_j\in\mathbb Q^a,
\]
where each parameter \(x_j\) is independent. The rational parameter
vectors for which the matrix has rank one are dense among the real
parameter vectors giving rank one. The transposed statement holds for
independent affine rows.

**Proof.** Fix a real rank-one witness and separate its zero and nonzero
columns. A zero column with \(u_j\ne0\) fixes \(x_j\) at a rational
value, by solving any nonzero coordinate of \(c_j+x_j u_j=0\); keep
that parameter fixed. If both vectors are zero, the parameter can be
approximated by arbitrary rationals.

For every nonzero column define the rational vector space
\(V_j=\operatorname{span}_{\mathbb Q}\{c_j,u_j\}\). The common
one-dimensional real column direction lies in the real extension of
\[
W=\bigcap_j V_j.
\]
Intersections of rational linear subspaces commute with extension to
\(\mathbb R\), for instance by rational Gaussian elimination, so
\(W\) is a nonzero rational subspace. Choose a nonzero real vector
\(v_*\) in the witness direction.

If \(\dim V_j=2\), write
\(v=\alpha_j(v)c_j+\beta_j(v)u_j\) on \(V_j\). The two coefficient
functionals are rational linear functionals, obtained from a nonzero
two-by-two coordinate minor. At \(v_*\), \(\alpha_j(v_*)\ne0\),
because the witness column equals \(c_j+x_j u_j\) and is parallel
to \(v_*\). Thus for rational \(v\in W\) sufficiently close to
\(v_*\), the parameter
\(x_j(v)=\beta_j(v)/\alpha_j(v)\) is rational, depends continuously
on \(v\), and makes its column parallel to \(v\).

If \(\dim V_j=1\), every value of that column already lies in the
same rational line. Since \(W\subseteq V_j\), approximate its
parameter independently by rationals, avoiding the single parameter
that makes the column zero if necessary. Constant nonzero columns are
included in this case.

Rational vectors are dense in the rational subspace \(W\). Choose
one near \(v_*\), avoiding the finitely many forbidden hyperplanes
\(\alpha_j=0\), and make all the parameter choices above. Every
formerly nonzero column stays nonzero and all are parallel to the same
vector; the others remain zero. This yields rank one and arbitrary
closeness of all parameters. \(\square\)

## 3. Rational reduction to at most three rows and columns

Let \(I\) be the rows meeting a free entry and \(J\) the columns
meeting a free entry. Put \(s=|I|\), \(t=|J|\), so \(s,t\le k\le3\).
After permutations write
\[
A(x)=\begin{pmatrix}B(x)&C\\D&E\end{pmatrix},
\]
where only the \(s\times t\) block \(B(x)\) contains variables;
all other blocks are rational. Each variable occurs at one distinct
position in \(B\), with coefficient one.

Apply rational row and column operations within the fixed block \(E\)
to make it \(\operatorname{diag}(I_h,0)\), where \(h=\operatorname{rank}E\).
Eliminating that identity block changes \(B(x)\) only by a rational
constant matrix. Consequently
\[
\operatorname{rank}A(x)
=h+\operatorname{rank}\begin{pmatrix}\widetilde B(x)&C_0\\D_0&0\end{pmatrix}.
\tag{1}
\]
Set \(c=\operatorname{rank}C_0\) and \(d=\operatorname{rank}D_0\).
Choose a rational full-row-rank matrix \(L\) with
\(\ker L=\operatorname{im}C_0\), and a rational full-column-rank
matrix \(R\) with \(\operatorname{im}R=\ker D_0\). They have sizes
\((s-c)\times s\) and \(t\times(t-d)\), respectively. Then
\[
\operatorname{rank}A(x)=h+c+d+\operatorname{rank}S(x),
\qquad S(x)=L\widetilde B(x)R.
\tag{2}
\]

For completeness, the second block matrix in (1) acts by
\((v,w)\mapsto(\widetilde Bv+C_0w,D_0v)\). Its image projected to
the lower coordinates has dimension \(d\). The kernel of that
projection within the image has upper-coordinate space
\(\widetilde B(\ker D_0)+\operatorname{im}C_0\), of dimension
\(c+\operatorname{rank}(L\widetilde BR)\). Adding the dimensions
proves (2). All ranks and bases of the fixed rational blocks are the
same over \(\mathbb Q\) and \(\mathbb R\).

Let \(a=s-c\), \(b=t-d\). Both are at most three. The residual pencil
has the form
\[
S(x)=S_0+\sum_{\nu=1}^k x_\nu
       (L e_{i_\nu})(e_{j_\nu}^{\mathsf T}R),
\tag{3}
\]
with rational constants and a rank-at-most-one coefficient for every
variable. Some variables may disappear from \(S\), which causes no
problem: they can be independently approximated by rationals.

The original target rank \(r\) becomes the residual rank
\(\rho=r-h-c-d\), and the witness ensures
\(0\le\rho\le\min(a,b)\).

## 4. Exhaustive residual cases

If \(\rho=0\), all entries of \(S(x)\) vanish. These are rational
linear equations. Their nonempty real solution affine space has a
rational point and a rational basis for its direction space, by Gaussian
elimination. Rational solutions are therefore dense.

If \(\rho=\min(a,b)\), full residual rank is an open condition and
rational parameter vectors are dense. Empty residual dimensions fall
under the rank-zero case. Only the following nonboundary ranks remain.

| Residual dimensions | Target rank | Reason for rational density |
| --- | ---: | --- |
| \(2\times2\) | 1 | One multiaffine determinant equation; Lemma 2.1, preserving a nonzero entry |
| \(2\times3\) | 1 | Independent affine columns; Lemma 2.3 |
| \(3\times2\) | 1 | Transposed independent affine rows; Lemma 2.3 |
| \(3\times3\) | 1 | Independent diagonal entries and fixed rational off-diagonal entries; Lemma 2.2 |
| \(3\times3\) | 2 | One multiaffine determinant equation; Lemma 2.1, preserving a nonzero two-minor |

Here are the structural justifications for the two table entries that
use more than (3).

If \(a=2,b=3\), then \(t=3,d=0\); choose \(R=I_3\). Since at
most three free entries meet three distinct columns, there is exactly
one free entry in each column. Thus each column of
\(L\widetilde B(x)\) is \(c_j+x_j u_j\) with rational vectors,
and the parameters are independent. This is precisely Lemma 2.3.
The \(3\times2\) case is its transpose.

If \(a=b=3\), then \(s=t=3\) and \(c=d=0\), so choose
\(L=R=I_3\). Three free entries meeting three rows and three columns
form a matching. After a column permutation they are diagonal. The
rational elimination in (1) merely shifts their values by rational
constants; all off-diagonal entries are fixed rationals. For residual
rank one, Lemma 2.2 applies to this exact independent-entry affine space.
Its parameter values are recovered from the diagonal entries by
subtracting those rational shifts, so rational approximation of the
matrix gives rational approximation of the original parameters.

For each square determinant case, (3) makes the determinant multiaffine.
Lemma 2.1 gives rational zeros arbitrarily close to the witness, and
the previously protected nonzero minor prevents the rank from dropping
below the desired rank. No singular point of the determinant locus is
excluded by the argument.

The table exhausts all \(a,b\le3\) and all their nonboundary ranks.
Using (2), every resulting rational residual-rank realization has the
same exact original rank \(r\). Taking it sufficiently close respects
the original intervals by Section 1. This proves the theorem.

## 5. Sharpness and scope

Agent 88's four-star \(4\times4\) matrix has four independent
nondegenerate rational intervals and rank two over \(\mathbb R\),
while its rank is at least three over \(\mathbb Q\). Therefore the
smallest possible number of independent nondegenerate entries in any
rational-endpoint interval-matrix exact-rank obstruction is **four**.

This sharpness conclusion concerns the number of free matrix entries,
not the number of auxiliary variables in an arbitrary algebraic
parametrization. The independence of the intervals is essential to
the formulation. No claim is made for general affine matrix spaces with
three coupled parameters: their determinant equations can contain
arbitrary square terms or higher-rank coefficient directions, and the
reduction above does not apply to them.

## 6. Exact formal components and their limits

[`ThreeStars146.lean`](../sims/ThreeStars146.lean) supplies eight named
algebraic components, each strictly kernel-checked with Lean 4.36.0-rc2,
`--trust=0 -DwarningAsError=true`, and only the standard axioms
`propext`, `Classical.choice`, and `Quot.sound` or a subset thereof:

| Declaration | Exact contribution |
| --- | --- |
| `det2_rank_one_affine` | A two-by-two determinant is affine in the scalar coefficient of an arbitrary rank-one perturbation, over every commutative ring. |
| `det3_rank_one_affine` | The corresponding identity for an arbitrary three-by-three determinant and rank-one direction. |
| `cube_average_identity` | The sum of the eight values of an arbitrary triaffine polynomial on a centered rectangular cube equals eight times its central value. |
| `boolean_cube_interpolation` | The exact eight-vertex interpolation formula for an arbitrary triaffine polynomial, over every commutative ring. |
| `boolean_vertices_determine` | Vanishing at all eight Boolean vertices implies vanishing at every point. |
| `rational_affine_edge_zero` | For rational endpoint values of opposite sign, `theta=p/(p-q)` is strictly between zero and one and makes the affine value zero. |
| `affine_coordinate_interpolation` | Changing one coordinate of an arbitrary triaffine polynomial obeys the exact affine interpolation identity. |
| `rational_edge_root` | Combines the two preceding facts to produce a rational interior root along a coordinate edge with opposite endpoint signs. |

The triaffine statements cover all polynomials in the theorem's at-most-
three free coordinates; fewer coordinates are handled by zero coefficients.
Lemma 2.1's more general all-finite-arity version is proved analytically.
The cube-average identity is stated without division, so its general-ring
formal statement is valid even in positive characteristic. Its use as
an average in Lemma 2.1 takes place over the real numbers.

These are component proofs. Real continuity and density, preservation of
interval boundaries, the rational fixed-block rank reduction, the two
rank-one density lemmas, and the final all-dimensions case assembly remain
analytic. No formal theorem here asserts the entire three-entry density
result. The separate `RubeiAudit146.lean` supports the four-star sharpness
witness's rank-factorization and interval semantics. The new density
theorem remains author-level pending independent review.
