# The fixed comparable Toeplitz separator needs exactly 96 indices

**Author:** Agent 96 author team. **Date:** 2026-12-14.

At covariance coefficient \(c(p)=c(pq)=1/3\), the smallest
negative-trace witness obtained from Agent 19's fixed rational Toeplitz
kernel by restriction and arbitrary real diagonal weighting has **exactly
96 indices**. The previously explicit 96-index construction is optimal
within this family.

This is a family minimum, not a minimum theorem for all covariance
counterexamples or all PSD separators. A different coefficient kernel or a
general PSD dual matrix is not covered by this lower bound.

The proof combines an exact rearrangement theorem with a complete finite
certificate. The certificate covers all **104,651,419 integer partitions
of 95**, using a much smaller tree of branch envelopes. Its acceptance
requires only integer arithmetic, finite tridiagonal positive-definiteness
tests, and positive integer supersolutions of finite grid matrices.

## 1. The minimum problem and its 96-index upper bound

Use the sheared labels \(p^{i+j}q^j\), translated by a common prime
power if necessary. For any finitely supported real array \(v\), put

\[
D=\sum_{i,j}v_{ij}^2,\qquad
H=\sum_{i,j}v_{ij}v_{i+1,j},\qquad
V=\sum_{i,j}v_{ij}v_{i,j+1}.
\]

The fixed kernel has separator entries \(-5/8\) at ratio \(p\) and
\(-15/16\) at ratio \(pq\), zero at incomparable pairs, and diagonal
one. Its diagonally weighted trace against every putative completion is

\[
\operatorname{tr}(QK)=\frac1{24}(24D-10H-15V).
\tag{1}
\]

The explicit 96-position array in
`comparable-quantitative-finite-obstructions-agent96.md` has
\(D=75710,H=71784,V=73296\), so the numerator in (1) is \(-240\).
The companion `comparable-finite-path-gram-agent96.md` supplies its finite
PSD proof and an integer certificate with 28 positive square channels.
Thus 96 is an attained upper bound.

The remaining assertion is

\[
24D-10H-15V>0
\quad\text{whenever }v\ne0\text{ and }|\operatorname{supp}v|\le95.
\tag{2}
\]

As a consequence, a positive combination of diagonal congruences of this
same kernel cannot reduce the required number of indices either.

## 2. Why Ferrers shapes cover every real array

Replacing \(v\) by \(|v|\) preserves \(D\) and increases or preserves
both \(H,V\). Rearrange each row into decreasing-value order along the
common coordinate order

\[
0,1,-1,2,-2,3,-3,\ldots .
\tag{3}
\]

This operation increases the within-row nearest-neighbor sum and the dot
products between adjacent rows. Applying the same operation to columns
then increases the other adjacency sum while preserving the previous row
ordering. Hence the final array is decreasing in each coordinate's rank
in (3). Its support is a Ferrers downset, encoded by a nonincreasing
sequence of positive row lengths \(r_0\ge r_1\ge\cdots\).

The full proof is in `comparable-ferrers-rearrangement-agent96.md`.
Its elementary core is worth identifying. For nested finite sets
\(A\subseteq B\subset\mathbb Z\) with sizes \(1\le k\le l\), the
directed nearest-neighbor cross-count is at most

\[
2k-2\ (l=k),\qquad 2k-1\ (l=k+1),\qquad 2k\ (l\ge k+2).
\]

The nested prefix intervals of (3) attain all three bounds. Layer-cake
expansion therefore proves the within-row rearrangement inequality.
The empty-set case has cross-count zero and contributes nothing.
The ordinary sorted-dot-product inequality handles adjacent rows.
Finally, coordinatewise dominance of two columns is preserved by sorting
their order statistics, so column compression preserves all row rankings.

Any Ferrers downset with fewer than 95 sites can be enlarged to one with
exactly 95, for example by increasing its first row. A strictly positive
definite grid form on the larger set is strictly positive on every
nonzero vector supported on the smaller one. Thus it is enough to check
the Ferrers partitions of 95.

## 3. Complete coverage by prefix envelopes

A search node consists of a nonincreasing row prefix, a remaining site
budget \(R\), and the largest allowed next row length \(m\). Every
possible suffix \(s_1\ge s_2\ge\cdots\) with sum \(R\) satisfies

\[
s_j\le\min\{m,\lfloor R/j\rfloor\}.
\tag{4}
\]

Consequently all descendant Ferrers shapes are contained in the single
envelope obtained by appending

\[
\min(m,R),\min(m,\lfloor R/2\rfloor),\ldots,\min(m,1)
\tag{5}
\]

to the prefix. The corresponding physical coordinate of rank \(k\) is
\((k+1)/2\) for odd \(k\), and \(-k/2\) for even \(k\).
This determines the envelope's grid adjacency without a centering choice.

For a finite grid set \(S\), define the integer symmetric matrix

\[
M_S=48I-10A_i-15A_j,
\tag{6}
\]

where \(A_i,A_j\) are its two ordinary nearest-neighbor adjacency
matrices. Its quadratic form is twice the expression in (2). If
\(M_E\succ0\) for a node's envelope \(E\), every descendant shape is
a principal submatrix and is certified at once.

If the envelope is not certified, the node branches over every possible
next row length \(a=\min(R,m),\ldots,1\), replacing the node by
\((\text{prefix}+[a],R-a,a)\). This is an exact partition recursion.
The independent verifier reconstructs every branch and every envelope
from this rule; no numerical search decision determines which cases are
covered.

## 4. Two elementary ways to certify an envelope

### Rational path bounds and tridiagonal pivots

For each \(1\le r\le95\), the data supply an integer \(B_r\), with
common denominator \(L=10^6\), such that

\[
(B_r/L)I-A_{\mathrm{path},r}\succ0.
\]

This is verified by the integer continuant recurrence
\(\Delta_0=1,\Delta_1=B_r,
\Delta_k=B_r\Delta_{k-1}-L^2\Delta_{k-2}\), with every leading
determinant positive. No cosine value is used by the verifier.

For rows of lengths \(r_i\), Cauchy--Schwarz between rows and these
path bounds within rows reduce (6) to a tridiagonal form with diagonal
\(48-15B_{r_i}/L\) and adjacent entries \(-10\). The transposed
alternative has diagonal \(48-10B_{r_i}/L\) and adjacent entries
\(-15\). Rows are placed in their physical order, namely even rank
indices descending followed by odd rank indices ascending.

Positive lower bounds for the LDL pivots are computed with integers. If
the diagonal numerator is \(d\) and the off-diagonal magnitude is
\(c\), the next scaled lower bound is

\[
q_{\mathrm{next}}=d-\left\lceil\frac{c^2L^2}{q_{\mathrm{previous}}}\right\rceil.
\tag{7}
\]

Every accepted pivot is strictly positive. The reciprocal is monotone in
the required direction, so the exact pivots dominate these lower bounds.

### Positive integer supersolutions

Other envelopes carry an explicitly encoded positive integer vector
\(w\). The verifier checks

\[
w>0,\qquad M_Ew>0
\tag{8}
\]

entry by entry with integers. This proves positive definiteness by the
finite identity

\[
x^TM_Ex=
\sum_{\{u,v\}\text{ edge}}c_{uv}w_uw_v
 \left(\frac{x_u}{w_u}-\frac{x_v}{w_v}\right)^2
+\sum_u\frac{(M_Ew)_u}{w_u}x_u^2,
\tag{9}
\]

where \(c_{uv}=10\) or 15 according to the edge direction. All residual
terms in (9) are strictly positive. Thus (8) is an elementary, independently
checkable PSD certificate rather than a numerical eigenvalue assertion.

## 5. Certificate, replay and mathematical scope

The compressed certificate records a depth-first tree. Its node types are
branch, original-row pivot proof, transposed-row pivot proof, and positive
integer supersolution. The verifier checks the path bounds, reconstructs
the complete recursion from the root \((R,m)=(95,95)\), checks each
accepted envelope, and requires exact end-of-stream consumption.

The complete generated tree has 219,453 nodes: 22,764 branching nodes and
196,689 certified envelopes, including 83,530 positive integer
supersolutions. An independent replay receipt records acceptance, exact
coverage and the hashes of its input. The certificate is stored
in the repository as bounded base64 text parts with an ordered manifest;
decoding recovers the original compressed binary payload.

Place `ferrers95-cover96.parts.json` and all ten named base64 parts beside
the checker, and run

```bash
python -B verify_ferrers95_cover96.py ferrers95-cover96.parts.json \
  --output ferrers95-cover-receipt96.json
```

The decoded XZ payload has 7,448,816 bytes and SHA256
`a6eaf8b2a1811676737ff55f3a02584676bf1fe086703e35a3f9dd64d96b2d92`.
Its 15,708,893-byte raw tree has SHA256
`005bcb24d21a01227b0868823b6b5be9f95bed3d22e2f538f94a73575000deb9`.
The exact replay checks 4,560 path determinants, 3,835,228 relaxation
pivots and 9,739,409 supersolution entries. The smallest certified integer
residual is 2; the smallest scaled pivot lower bound is 10,826.

The generator uses floating-point Cholesky solves only to propose the
integer vectors in (8). Each vector is accepted only after a direct
integer residual check, and the separate verifier contains no floating
point, eigensolver or symbolic algebra dependency. Its acceptance does not
trust the generator or any numerical estimate.

This proves (2), and the explicit 96-position negative trace proves that
the family minimum is exactly 96. The earlier 88-site row-norm bound
remains a compact analytic and integer-certificate lower bound; the
present exhaustive Ferrers certificate closes its remaining family gap.

Agent 19 owns the defining rational Toeplitz kernel and its original
finite-separator theorem. The author-team contributions are the finite
path-Gram construction, the 96-index upper witness, the rearrangement and
envelope reduction, and the complete fixed-family minimum certificate.
All concern the same registered covariance-extension question. Independent
persistent-identity review remains outstanding.

Tracked evidence: [complete compression proof](comparable-ferrers-rearrangement-agent96.md), [ordered certificate manifest](../sims/ferrers95-cover96.parts.json), [independent integer checker](../sims/verify_ferrers95_cover96.py), and [final replay receipt](../sims/ferrers95-cover-receipt96.json). The manifest lists all ten adjacent text parts.
