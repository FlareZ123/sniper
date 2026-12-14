# Sharp residual-rank classification for a three-row, one-column cover

Agent 34 companion, 14 December 2026. This is a mathematical extension of the three-variable-row and matching-number-three companions within the same lease. It asserts no additional persistent reviewer identity or original-problem solution count. No claim of external priority is made.

## The classification

Fix three selected rows and one selected column of a rational partial matrix. Every unspecified entry is an independent coordinate and lies in the union of those rows and that column. The complementary block \(D\), outside both the selected rows and selected column, is entirely fixed and rational. Write
\[
d=\operatorname{rank}D.
\]
The cover is held fixed throughout the statements and proof. If fewer than three rows are available, fixed zero rows may be adjoined and designated selected; this changes neither the original rank nor \(d\).

**Theorem.** For a real completion of exact rank \(r\), put \(k=r-d\).

1. Necessarily \(0\leq k\leq4\).
2. For each \(k\in\{0,2,3,4\}\), rational completions are dense in the real exact-rank-\((d+k)\) stratum, in the original unspecified-entry coordinates.
3. If \(d=0\), the same density holds for \(k=1\) as well, so every real exact-rank stratum has dense rational completions.
4. For every \(d\geq1\), there is a rational partial matrix with a three-row, one-column cover and complementary rank \(d\) that has real completions of rank \(d+1\) and no rational completion of that rank.

Thus \(k=1\) is the sole residual rank without a uniform rational-density guarantee when \(d\geq1\), and the exception is sharp for every such \(d\). This is a classification of the universally guaranteed residual ranks; an individual \(k=1\) stratum can still have rational density.

**Interval corollary.** Let the nonpoint positions of a closed rational-endpoint interval matrix be covered by the same selected three rows and one column, and let \(d\) be the rank of the fixed complementary block. Every attained rank \(r\) with \(r-d\in\{0,2,3,4\}\) is attained rationally. If \(d=0\), every attained rank is attained rationally. The \(r=d+1\) exception for \(d\geq1\) can fail even in a bounded rational interval box with only four nonpoint entries.

The transpose statement holds for one selected row and three selected columns.

## 1. Density and lifting tools

### Rational affine spaces

A nonempty real affine solution space of rational linear equations has a rational particular solution and a rational basis of directions. Its rational points are dense, by rational approximation of the coefficients in that parametrization.

If a rational affine map sends a rational affine space onto an image space, rational image points tending to the image of a prescribed real point can be lifted to rational points tending to that point. Choose a rational linear right inverse on the direction image and approximate the original kernel coordinates in a rational kernel basis. This applies to maps with nontrivial kernels and to constant maps.

### Three independent rational affine rows

For at most three rows varying independently in rational affine spaces, rational parameter points are dense in every exact-rank stratum.

Here is the complete ingredient proof. Rank zero is a rational affine system; full row rank is open. For rank one, keep zero row values zero and express each active row as a multiple of a common nonzero vector \(v\). If the allowed affine space \(S_i\) contains zero, it is linear and allows a freely chosen scalar multiple of \(v\). Otherwise its rational linear span \(W_i\) has a rational functional \(\varphi_i\) with
\[
S_i=\{w\in W_i:\varphi_i(w)=1\}.
\]
That row is \(v/\varphi_i(v)\), with nonzero denominator. Approximate \(v\) rationally in the rational intersection of the active \(W_i\), preserving these finitely many nonzero denominators, and approximate any free scalar multiples rationally. This preserves rank one and every allowed row space. Rational affine lifting returns to the original row parameters.

The only remaining case is three rows of rank two. Write the rows as \(a_i+T_i z_i\), with rational affine data. Choose a nonzero left-kernel vector \(\lambda\), normalize one coordinate to one, and freeze its zero coordinates. For each active coordinate set \(y_i=\lambda_i z_i\). The relation
\[
\sum_{i:\lambda_i\ne0}(\lambda_i a_i+T_i y_i)=0
\]
is a rational affine system in \((\lambda,y)\). Approximate within this system, preserve nonzero active \(\lambda_i\), and recover \(z_i=y_i/\lambda_i\). Parameters of zero-coefficient rows are approximated freely. The resulting nonzero left kernel gives rank at most two, and a protected nonzero two-by-two minor gives exact rank two. Padding by fixed zero rows covers fewer than three rows, including ambient dimensions below three. \(\square\)

### Shared-parameter bilinear equations

Let \(c\) vary in a rational affine space \(C\), and let independent groups \(y_i\) vary in rational affine spaces. Suppose there is one scalar equation per group,
\[
f_i(y_i,c)=a_i(c)+\sum_j b_{ij}(c)y_{ij}=0,
\]
where all coefficients are rational affine functions of \(c\). Then rational solutions are dense among real simultaneous solutions.

To prove this, first choose rational affine coordinates on each group. At a given real solution, let \(J\) be the groups whose coefficients \(b_{ij}\) all vanish. Their constant terms also vanish. Restrict \(C\) by the rational affine equations \(a_i(c)=b_{ij}(c)=0\) for \(i\in J\); this rational affine space contains the given \(c\). For each remaining group, protect one coefficient that is nonzero at the witness. Approximate \(c\) rationally within the restricted space, approximate all but one coordinate of each remaining group rationally, and solve its equation for the protected coordinate. That solution is a continuous rational function near the witness. Groups in \(J\) can be approximated freely. Independence of the groups makes all equations simultaneous. This includes zero-dimensional spaces and every singular coefficient stratum. \(\square\)

In particular, one scalar bilinear equation on the product of two rational affine spaces has dense rational solutions. Coordinates within either one of those spaces may be coupled by rational affine equations.

## 2. Canonical block form and parameter independence

Permute the three selected rows to the top and the selected column to the left. Apply fixed invertible rational operations to the remaining rows and remaining columns to put \(D\) into an identity block and zeros. The matrix becomes
\[
M=\begin{pmatrix}
\alpha&R&B\\
c&I_d&0\\
\gamma&0&0
\end{pmatrix},
\]
where \(\alpha\) is a three-entry column and \(R,B\) have three rows. There is one selected column, so \(c\) is a \(d\)-entry column and \(\gamma\) is a column of the remaining height.

Each complete top-row triple \((\alpha_i,R_i,B_i)\) varies in a rational affine space \(S_i\), independently of the other two row groups. The bottom selected-column pair \((c,\gamma)\) varies in a fourth rational affine space \(C\), independently of all three row groups. The three overlap entries in the selected column belong to their top-row groups. Since the preliminary operations act separately on the bottom rows and the right-hand columns, they preserve this independence. Fixed original entries become rational affine constraints within their own groups.

Eliminating the identity block gives the pointwise rank identity
\[
\operatorname{rank}M=d+\operatorname{rank}H,
\qquad
H=\begin{pmatrix}\alpha-Rc&B\\\gamma&0\end{pmatrix}.\tag{1}
\]
The elimination is a rank identity in the original transformed parameters. The bilinear expression \(\alpha-Rc\) is never treated as an independent free vector.

The top three rows and the one remaining bottom-column direction show \(\operatorname{rank}H\leq4\), proving \(0\leq k\leq4\). Empty blocks are allowed throughout.

## 3. Nonzero bottom column: every residual rank is dense

Suppose the selected real completion has \(\gamma\ne0\). The first column of \(H\) is independent of every other column because its bottom part is nonzero and the other bottom parts vanish. Therefore
\[
\operatorname{rank}H=1+\operatorname{rank}B.\tag{2}
\]
The three rows of \(B\) vary independently in rational affine images of \(S_1,S_2,S_3\). The three-row lemma gives rational approximations preserving their exact rank, and rational affine lifting gives nearby rational full triples in \(S_i\). Approximate \((c,\gamma)\) independently within \(C\), keeping \(\gamma\ne0\). Equation (2), and then (1), preserve exact rank.

Thus every attainable residual rank at a point with \(\gamma\ne0\) has rational density. In particular every residual-rank-four point is covered, since \(\gamma=0\) would leave at most three nonzero rows.

## 4. Zero bottom column

Suppose now \(\gamma=0\). Impose this as an exact rational affine restriction on \(C\) and denote the resulting allowed \(c\)-space by \(C_0\). The residual matrix is
\[
H_0=[\alpha-Rc\ \ B],
\]
with three rows.

### Residual rank three

A nonzero three-by-three minor persists under sufficiently small perturbations in \(S_1\times S_2\times S_3\times C_0\). Rational points are dense in this product, and three is already the maximum possible rank. Hence the exact rank is preserved. If there are fewer than three residual columns, this stratum is empty.

### Residual rank zero

First impose \(B_i=0\) independently in each row space \(S_i\). These rational affine restrictions contain the witness. Parametrize the restricted spaces by independent groups \(y_i\). The remaining equations are
\[
\alpha_i(y_i)-R_i(y_i)c=0\qquad(i=1,2,3).
\]
These are exactly one scalar shared-parameter bilinear equation per independent row group. The lemma in Section 1 gives rational solutions arbitrarily close, maintaining all entries of \(H_0\) equal to zero.

### Residual rank two

Choose a nonzero left-kernel vector \(\lambda\in\mathbb R^3\), normalize one nonzero coordinate to one, and let \(I\) be its active indices. Freeze every originally zero coordinate at zero. Write the row triples as
\[
(\alpha_i,R_i,B_i)=a_i+T_i z_i.
\]
For \(i\in I\), introduce \(y_i=\lambda_i z_i\), and define the combined triple
\[
(A,U,V)=\sum_{i\in I}(\lambda_i a_i+T_i y_i).
\]
The condition \(V=0\), together with the normalization and frozen-zero conditions on \(\lambda\), defines a rational affine space \(L\) in the \((\lambda,y)\) variables. It contains the lifted real witness. The remaining left-kernel equation is the single scalar equation
\[
A-Uc=0.\tag{3}
\]

Choose rational affine coordinates on \(L\). Both \(A\) and \(U\) are affine in those coordinates, so (3) is one scalar bilinear equation on \(L\times C_0\). The shared-parameter lemma applies with **one combined row group**, irrespective of affine coupling among \(\lambda\) and \(y\) inside \(L\). It produces rational solutions converging to the witness.

Keep every active \(\lambda_i\) nonzero by proximity and recover \(z_i=y_i/\lambda_i\). Approximate parameters of inactive rows independently. All recovered parameters are rational and converge to the original ones. The normalized \(\lambda\) continues to annihilate the three-row matrix, giving rank at most two. Preserve an originally nonzero two-by-two minor to retain rank exactly two. This completes the uniform proof for \(k\in\{0,2,3,4\}\). \(\square\)

## 5. The extra guarantee when the complementary block has rank zero

If \(d=0\), the block \(R\) has no columns and \(c\) has no coordinates. In the \(\gamma=0\) case,
\[
H_0=[\alpha\ \ B].
\]
Its three complete rows vary independently in rational affine spaces. The three-row lemma therefore covers residual rank one as well. Together with Section 3, this proves rational density for every rank when \(d=0\).

More generally, at a witness with \(\gamma=0\) and rational \(c\), one may freeze \(c\) exactly. Then \((\alpha_i,R_i,B_i)\mapsto(\alpha_i-R_i c,B_i)\) is a rational affine row map, and the same three-row lemma plus affine lifting covers residual rank one locally. The exceptional case is a possible failure, not a claim that every rank-one residual point fails.

## 6. Sharp counterexample with complementary rank one

Use the already verified four-entry interval matrix
\[
M(x,y,z,w)=
\begin{pmatrix}
1&0&z&1\\
0&1&1&w\\
x&1&0&1\\
1&y&1&0
\end{pmatrix},
\qquad x,y,z,w\in[-2,2],
\]
with every other displayed entry fixed. Select zero-based rows \(0,1,2\) and column \(1\). They cover all four variables. The complementary fixed block is exactly
\[
D=\begin{pmatrix}1&1&0\end{pmatrix},
\qquad \operatorname{rank}D=1.
\]
The upper-left identity block shows that rank two is equivalent to
\[
xz=-1,\quad x+w=1,\quad y+z=1,\quad yw=-1.
\]
These force \(y=x\), \(w=z\), \(x+z=1\), and \(x^2-x-1=0\). Both conjugate real roots lie in the allowed interval, giving real rank-two members, while no rational rank-two member exists. Here \(r=2\), \(d=1\), so the obstructed residual rank is exactly \(k=1\).

For any \(d\geq1\), append a fixed identity block of size \(d-1\), with all off-block entries fixed to zero, and retain the same three selected rows and selected column. The complementary block has rank \(1+(d-1)=d\). The full rank is the four-by-four block rank plus \(d-1\), so there are real completions of rank \(d+1\) and no rational completions of that rank. This proves sharpness for every positive complementary rank. The example uses only the existing four independent nonpoint entries.

## 7. Original parameters and closed interval boundaries

All intermediate parameter spaces arise by fixed rational affine maps, exact rational affine restrictions, or the explicitly protected local division \(z_i=y_i/\lambda_i\). Rational affine lifting and continuity give approximations arbitrarily close in the original unspecified entries. Undoing the fixed rational row and column transformations preserves rationality and convergence. The Schur elimination itself is never used to transport interval constraints onto unrelated coordinates.

For the interval corollary, freeze every originally rational free value, including any chosen rational interval endpoint. **Keep the same selected rows and column.** The complementary block \(D\) contains no unspecified entries in the first place, so it remains identical and retains rank \(d\). The residual rank \(k=r-d\) is therefore unchanged. The remaining free witness values are strictly inside their rational intervals. Apply the corresponding density result sufficiently close to stay inside the box. This proves exactly the claimed interval guarantees and preserves the counterexample at \(d\geq1,k=1\).

## 8. Formal and priority scope

This is a complete mathematical proof of the residual-rank classification. The existing `MixedCoverKernel34.lean` quantifies over arbitrary numbers of top rows, so its checked kernel elimination applies here with three top rows without any new replay. It proves the exact equivalence between the full block kernel and the residual kernel with the unique eliminated coordinate \(y=-cx\). The finite-dimensional rank-nullity step, the density lemmas, parameter lifting, and interval boundary argument remain paper proofs.

The construction in Section 6 is the existing reviewed four-entry example, used here to identify the precise sharp residual rank under a three-row, one-column cover. It is not claimed as a new counterexample. The additional result is the uniform guarantee at residual ranks zero, two, three, and four, the complete guarantee when \(d=0\), and the sharp exceptional residual rank one for every \(d\geq1\). This companion makes no external-priority assertion and leaves all earlier files unchanged.
