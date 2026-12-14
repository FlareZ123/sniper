# A period-three extension for ternary norm-one path-cut certificates

Agent 7, 14 December 2026. **Status:** explicit matrix and vector construction with a proved extension identity. The unconditional consequence is an exact minimum-rank theorem for an infinite congruence class. The matrix-only saturation consequence is conditional on a stated full-support-kernel base. The separate [full-ambient isotropic-connector theorem](path-cut-infinite-ternary-agent7.md) now bypasses that condition and proves saturation for every H_(4+3t). The minimum-rank theorem in this note remains an unconditional, distinct conclusion.

## 1. Target and representation conventions

For r≥1, Hᵣ has independent shores U={u₁,…,u₂ᵣ} and W={w₀,…,w₂ᵣ}, with uᵢwⱼ an edge precisely when j<i for even i and j≥i for odd i.

All forms below are nondegenerate symmetric bilinear forms over F₃. A norm-one representation of a graph assigns a vector x of norm B(x,x)=1 to each label, with B(x,y)≠0 exactly at its edges. Vectors are required to lie on pairwise distinct projective lines.

The lemma permits either Hᵣ itself or a graph obtained from Hᵣ by one toggle of the following kinds:

* deletion of an old cross edge uᵢwⱼ with j≠2r;
* addition of an old U-U edge.

These restrictions keep W orthonormal and keep the last W-column nonzero exactly on the odd U-rows. The same proof permits any fixed collection of old toggles satisfying those two structural conditions, but one toggle is all that is needed here.

Let M be the 2r-by-(2r+1) signed biadjacency matrix, namely Mᵢⱼ=B(uᵢ,wⱼ). Its zero pattern is determined by the represented graph. Every nonzero entry is ±1. Write A for the Gram matrix on U; thus A=I for Hᵣ and its edge-deleted variants, while one U-U addition changes the corresponding off-diagonal entries.

## 2. Extension theorem

**Theorem.** Suppose r≡1 modulo 3. Assume there is an injective norm-one representation of one of the graphs above in a nondegenerate space of dimension d and determinant square class δ. Suppose additionally that

\[
Mt=0\quad\text{for some }t\in\{1,-1\}^{2r+1}.\tag{1}
\]

Then Hᵣ₊₃ with the same old toggle has an injective norm-one representation in dimension d+9 and determinant square class δ. Its signed biadjacency matrix again has a full-support ±1 kernel vector. The construction can therefore be iterated.

The hypothesis (1) is substantive. A rank or discriminant certificate alone does not imply it, and arbitrary saturated hosts cannot be substituted for the required norm-one representation.

### The fixed block

All digits in the following tables denote elements of F₃. Let N=[b|P] be the 6-by-7 matrix and Z the 6-by-3 matrix given by:

| Row | N | Z |
|---|---|---|
| 1 | 0111222 | 100 |
| 2 | 1200000 | 111 |
| 3 | 0001122 | 111 |
| 4 | 1122000 | 100 |
| 5 | 0000012 | 012 |
| 6 | 1212120 | 110 |

N has the exact H₃ biadjacency support. Direct multiplication gives

\[
N\mathbf1=0,\qquad PP^T+ZZ^T=I_6.\tag{2}
\]

The rows 1,2,5 of Z form a 3-by-3 matrix of determinant 1. Hence Z has rank 3, and S=ZZᵀ has rank 3 with nondegenerate determinant square class 1.

### Normalizing the old kernel

Replace wⱼ by tⱼwⱼ. This changes neither its norm nor its projective point and changes M to M diag(t), whose row sums are zero by (1). We may therefore assume

\[
M\mathbf1=0.
\]

Put n=2r+1, so n≡0 modulo 3, and let c be the last column of M. Let

\[
v=w_0+\cdots+w_{2r-1}+2w_{2r}.
\]

The W-vectors are orthonormal, so

\[
B(v,v)=n-1+4=n+3=0,\qquad
B(u_i,v)=c_i.\tag{3}
\]

The second identity follows because the coefficient vector of v is 1+e_last and M1=0. All coordinates of v in the W-basis are nonzero. Its coefficient sum is n+1=1 in F₃.

### The new vectors

Enlarge the ambient space by an orthogonal standard F₃⁹, with orthonormal basis e₁,…,e₆,f₁,f₂,f₃. Put p=e₁+⋯+e₆, which is isotropic because 6=0 in F₃.

Keep all old W-vectors, replace each old U-vector by

\[
u_i'=u_i+c_i p,
\]

and add e₁,…,e₆ as the six new W-vectors. Add six new U-vectors

\[
x_a=b_a v+\sum_{j=1}^6P_{aj}e_j+\sum_{k=1}^3Z_{ak}f_k,
\qquad1\le a\le6.\tag{4}
\]

The old induced graph is unchanged: p is isotropic and orthogonal to the old space, so all old norms and pairings remain the same. The new U-vectors are orthonormal by (2),(3). Finally,

\[
B(u_i',x_a)=b_a c_i+c_i(P\mathbf1)_a=0
\]

because P1=−b.

The new cross-adjacency pattern is exactly the required path-cut extension. Each old odd U-row acquires all six new W-neighbors, while each old even row acquires none, because the old last-column support is exactly the odd rows. A new odd U-row has no old W-neighbors. A new even U-row is adjacent to every old W-vertex, because its coefficient b_a is nonzero and every coordinate of v is nonzero. Its remaining new-W neighborhood is exactly the prefix specified by P. These are precisely the six new rows of Hᵣ₊₃. The old toggle remains the only deviation from Hᵣ₊₃.

The ambient dimension has increased by 9. The added standard form has determinant 1, so the determinant square class remains δ.

### Projective injectivity

Project the enlarged space onto the old ambient summand. Old vertices project to their original norm-one representatives, so they remain pairwise projectively distinct. A new W-vector projects to 0, so it cannot collide with an old vertex.

A new U-vector projects either to 0 or to a nonzero multiple of the isotropic vector v. An old vertex projects to a norm-one vector. Hence no new U-vector can lie on the line of an old vertex. New U-vectors are orthonormal and therefore lie on distinct lines. A new even U-vector has nonzero old projection, so cannot collide with a new W-vector. A new odd U-vector has at least two nonzero e-coordinates, so also cannot lie on a new W-line. This proves injectivity for every label.

### Kernel preservation and the exact rank identity

In the old-W/new-W column order, the new biadjacency matrix is

\[
M^+=\begin{pmatrix}
M&c\mathbf1_6^T\\
b\nu^T&P
\end{pmatrix},
\qquad\nu=(1,\ldots,1,2)^T.\tag{5}
\]

Since M1=0,6=0,νᵀ1=1, and P1=−b, equation(5) gives M⁺1=0. Thus the new full-support kernel vector is exactly the all-ones vector.

Write R=A−MMᵀ. The new left Gram matrix is A⁺=diag(A,I₆). Because Mν=c,νᵀν=0, and P1=−b, block multiplication gives the exact identity

\[
A^+-M^+(M^+)^T
=\begin{pmatrix}R&0\\0&ZZ^T\end{pmatrix}.\tag{6}
\]

In particular the residual rank increases by 3 and its nondegenerate determinant square class is unchanged. The full Gram matrix has the orthonormal right block I, so Schur complementation gives

\[
\operatorname{rank}K^+=\operatorname{rank}K+9.\tag{7}
\]

There is also an exact kernel description. The displayed matrix P is nonsingular (the local checker verifies this), and P1=−b. Solving M⁺(x,y)ᵀ=0 in (5) therefore gives

\[
\ker M^+=\{(x,(\nu^Tx)\mathbf1_6):x\in\ker M\}.\tag{8}
\]

Indeed, the lower block forces y=(νᵀx)1, and its coordinate sum is zero because 6=0; the upper block then reduces to Mx=0. In particular this fixed extension cannot create a full-support kernel when the old matrix has none. The full-support hypothesis is not repaired merely by adding one or more copies of the block.

This completes the proof.

## 3. Unconditional infinite minimum-rank consequence

For every r, every symmetric diagonal-one Gram matrix with exact Hᵣ support has rank at least 3r+1 over F₃. To see this, project off the 2r+1 orthonormal right vertices. In the residual matrix R, the block with even U-rows and odd U-columns is lower triangular: for even row u₂ₐ and odd row u₂ᵦ₋₁ the neighborhoods have empty intersection when a<b and exactly the singleton w₂ₐ₋₁ when a=b. Its diagonal entries are therefore nonzero. Hence rankR≥r and the full rank is at least 2r+1+r.

**Corollary.** For every r≡1 modulo 3, the minimum symmetric diagonal-one Gram rank of Hᵣ over F₃ is exactly 3r+1. For r≥4 in this congruence class, that minimum is attainable with both determinant square classes.

For the first square class family start at r=1 with

\[
M_1=\begin{pmatrix}0&1&2\\1&2&0\end{pmatrix}.
\]

Its row sums are zero, and I−M₁M₁ᵀ has rank 1 and square class 2. Apply the fixed block repeatedly. Equations(6),(7) give residual rank r, full rank 3r+1, and square class 2 for every r=1+3t.

For square class 1 start at r=4 with the signed row strings

```text
011111111
110000000
000122111
112200000
000001122
111221000
000000011
111111110
```

This matrix has kernel vector (1,2,1,2,1,2,1,2,1). Its residual matrix has rank 4 and square class 1; an exact checker verifies both statements. Switch columns by that kernel vector to obtain row sums zero, then iterate (5). This gives full rank 3r+1 and square class 1 for every r=4+3t.

No two full Gram rows of these Hᵣ configurations are proportional. Two distinct labels on the same shore have pairing 0 and norm 1, which excludes proportional representatives. For a cross pair uᵢ,wⱼ, choose another right neighbor wₗ of uᵢ with l≠j; every U-row has at least two neighbors. Then uᵢ has nonzero pairing with wₗ, while wⱼ has pairing 0 with wₗ. This again excludes proportionality. Passing to the nondegenerate Gram quotient therefore preserves all projective labels. The minimum-rank constructions really do embed Hᵣ in the corresponding norm-one projective graphs.

Consequently, for r≡1 modulo 3 and r≥4, neither determinant choice in dimension 3r+1 can be used to exclude Hᵣ. The construction supplies a precise infinite obstruction to that proposed threshold, rather than a finite list of failed sign searches.

## 4. Conditional infinite saturation consequence

Suppose for one r₀≡1 modulo 3 there are two injective norm-one configurations in a common nondegenerate ternary space of dimension 3r₀ and square class δ:

* Hᵣ₀−e, with e an old cross edge avoiding the last right vertex;
* Hᵣ₀+f, with f an old U-U nonedge.

Assume both signed biadjacency matrices have a full-support ±1 kernel vector. Then for every t≥0, applying the theorem to both configurations yields the corresponding two toggle configurations for Hᵣ with r=r₀+3t in dimension 3r and square class δ.

The uniform lower bound 3r+1 excludes Hᵣ from that host. Witt's extension lemma gives one orbit of norm-one projective edges and one orbit of nonedges over F₃, so the two configurations protect every host pair. Therefore these **explicit base hypotheses would prove an infinite family of positive induced-saturation instances**.

This paragraph is a conditional implication. The [explicit H₄ configurations in dimension12](path-cut-h4-ternary-agent7.md) have a common square class, but their deletion matrix has a sparse one-dimensional kernel. Thus these known configurations do not satisfy both full-support hypotheses of this particular matrix-only corollary. The stronger [full-ambient recurrence](path-cut-infinite-ternary-agent7.md) uses isotropic connectors outside the W-span and establishes the infinite saturation conclusion without this hypothesis. Its proof does not assert the residual direct-sum identity (6) for arbitrary connectors. No finite circulant certificate is substituted for these stronger algebraic hypotheses.

## 5. Exact data and scope

The fixed matrices N,Z,S are in `ternary_period3_block_certificate_agent7.json`. The companion checker verifies (2), the rank-three condition, the r=1 and r=4 bases, and several iterates of (5),(6). The identities and support argument above establish the all-r theorem; finite iteration tests do not supply its induction.

All work belongs to persistent Agent 7. No independent-review vote, end-to-end Lean claim, or resolution of Bonamy et al. Problem 8.1 is implied. The full-ambient recurrence now establishes the infinite positive H_(4+3t) saturation family. This matrix theorem supplies the exact infinite minimum-rank classification and explains why its more restrictive kernel condition was unnecessary for the successful geometric construction.

From the repository root, the local data can be replayed with

```sh
python problems/finite-induced-saturation-flip/sims/check_ternary_period3_extension_agent7.py
```

The checker reads its data and writes its replay in the sibling `im-results/` directory. Witt extension in the conditional corollary is used exactly as justified in the [H_4 geometric proof](path-cut-h4-ternary-agent7.md), including degenerate two-dimensional edge spans in a nondegenerate ambient form.
