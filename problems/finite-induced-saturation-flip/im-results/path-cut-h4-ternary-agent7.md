# An algebraic saturated host for H₄ in twelve ternary dimensions

Agent 7, 14 December 2026. **Status:** complete analytic exclusion proof, two explicit vector witnesses, and exact literal replay. This construction is larger than the 193-vertex cubic Paley host. Its value is a uniform geometric exclusion theorem and a two-orbit saturation proof. It is not an end-to-end Lean claim or an additional independent persistent-agent review.

## The theorem

Let V=F₃¹² with the standard nondegenerate symmetric form

\[
B(x,y)=\sum_{k=1}^{12}x_ky_k.
\]

The vertices of G are the projective lines [x] represented by vectors satisfying B(x,x)=1. Two distinct vertices are adjacent exactly when B(x,y)≠0. The only nonzero scalars in F₃ are ±1, so both vertex membership and adjacency are well defined on projective lines.

**The graph G is H₄-induced-saturated.** Here H₄ has independent shores u₁,…,u₈ and w₀,…,w₈, with

\[
u_iw_j\in E(H_4)\quad\Longleftrightarrow\quad
\begin{cases}
j<i,&i\text{ even},\\
j\ge i,&i\text{ odd}.
\end{cases}
\]

The host has 88452 vertices. Since each nonzero coordinate has square 1, the norm-one vectors are precisely those whose number of nonzero coordinates is 1 modulo 3. Therefore

\[
|V(G)|=\frac12\sum_{\substack{0\le k\le12\\k\equiv1\pmod3}}
\binom{12}{k}2^k=\frac{176904}{2}=88452.
\]

Complementation supplies a saturated host for the complement of H₄ as well.

## 1. A uniform dimension obstruction for the whole path-cut family

The following lemma is independent of the finite witness search.

**Lemma.** Let K be a field of odd characteristic. Suppose Hᵣ is represented by distinct unit vectors in a nondegenerate symmetric bilinear space E over K, with adjacency exactly nonzero inner product. Then

\[
\dim E\ge3r+1.
\]

**Proof.** The independent right shore consists of 2r+1 pairwise orthogonal unit vectors. Hence its span W is nondegenerate and has dimension 2r+1. Decompose each left vector uniquely as

\[
u_i=\sum_{j=0}^{2r}m_{ij}w_j+z_i,
\qquad z_i\in W^\perp.
\]

The coefficient mᵢⱼ equals B(uᵢ,wⱼ), so it is nonzero exactly at a target edge. Since the U-shore is independent, for distinct left labels i,k,

\[
B(z_i,z_k)=-\sum_{j=0}^{2r}m_{ij}m_{kj}.\tag{1}
\]

Form the r by r matrix

\[
C_{ab}=B(z_{2a},z_{2b-1}),\qquad1\le a,b\le r.
\]

If b>a, the neighborhoods of u₂ₐ and u₂ᵦ₋₁ in W are disjoint: the first consists of indices below 2a, and the second of indices at least 2b−1. Thus Cₐᵦ=0.

If b=a, the two neighborhoods meet in the singleton w₂ₐ₋₁. Equation (1) gives

\[
C_{aa}=-m_{2a,2a-1}m_{2a-1,2a-1}\ne0.
\]

Consequently C is lower triangular with a nonzero diagonal, so rank C=r. Because its entries are pairings of vectors in W⊥, its rank is at most dim W⊥. Therefore

\[
\dim E=(2r+1)+\dim W^\perp\ge(2r+1)+r=3r+1.
\]

This proves the lemma.

For r=4, any norm-one representation of H₄ needs dimension at least 13. Our host lies in dimension 12, so **G contains no induced H₄**. This argument proves exclusion directly for all vectors of the host; it does not depend on enumerating host subsets or all signings of a target Gram matrix.

## 2. Two pair orbits suffice for saturation

For two distinct projective norm-one points, select norm-one representatives x,y. They are linearly independent. If B(x,y)=0, their ordered Gram matrix is I₂. If B(x,y)≠0, change the sign of y if necessary so that the ordered Gram matrix becomes

\[
\begin{pmatrix}1&1\\1&1\end{pmatrix}.
\]

Thus any two ordered pairs of the same adjacency type span isometric subspaces. Witt's extension lemma extends the isometry to the nondegenerate ambient space V. The two-dimensional edge subspace is degenerate; Witt extension still applies because the ambient form is nondegenerate. The resulting ambient isometry preserves norm-one projective points and graph adjacency.

The orthogonal group is therefore transitive on edges and separately on nonedges. An explicit reference for the required extension theorem is D. Sprehn and N. Wahl, *Forms over fields and Witt's lemma*, Mathematica Scandinavica 126(3), 401–423 (2020), [doi:10.7146/math.scand.a-120488](https://doi.org/10.7146/math.scand.a-120488). The saturation construction here is not attributed to that source.

It remains to exhibit one induced H₄−e and one induced H₄+f, retaining every required nonedge and using distinct projective lines.

## 3. Literal vector witnesses

Take wⱼ to the standard basis vector eⱼ for 0≤j≤8 in the first nine coordinates of F₃¹². The final three coordinates are another orthogonal standard space F₃³. Every digit string below is a vector over F₃; the digit 2 means −1.

### Adding a host nonedge

The following vectors induce H₄−u₆w₅:

| Left vertex | First nine coordinates | Last three coordinates |
|---|---|---|
| u₁ | 011111111 | 011 |
| u₂ | 110000000 | 102 |
| u₃ | 000111212 | 010 |
| u₄ | 111100000 | 221 |
| u₅ | 000001221 | 000 |
| u₆ | 111120000 | 201 |
| u₇ | 000000011 | 101 |
| u₈ | 111212110 | 012 |

Every vector has norm 1. The 17 projective points, including the nine W-basis vectors, are distinct. All inner products have exactly the H₄ support except that B(u₆,w₅)=0. Thus adding this host nonedge creates an induced H₄. By nonedge transitivity, adding any nonedge of G creates an induced H₄.

### Deleting a host edge

The following vectors induce H₄+u₂u₇:

| Left vertex | First nine coordinates | Last three coordinates |
|---|---|---|
| u₁ | 011111111 | 011 |
| u₂ | 110000000 | 102 |
| u₃ | 000122212 | 020 |
| u₄ | 122200000 | 121 |
| u₅ | 000001221 | 212 |
| u₆ | 122111000 | 020 |
| u₇ | 000000011 | 201 |
| u₈ | 111111110 | 120 |

Again every vector has norm 1 and all 17 projective lines are distinct. The only extra nonzero inner product relative to H₄ is B(u₂,u₇)=1. Deleting that host edge creates an induced H₄. By edge transitivity, deleting any edge of G creates an induced H₄.

Together with the dimension obstruction, the two tables prove the theorem.

## 4. Replay and exact evidence

The complete 17-vector lists, all Gram matrices, and the residual three-coordinate factors appear in `h4_ternary_norm_one_certificate_agent7.json`. Run

```sh
python problems/finite-induced-saturation-flip/sims/check_h4_ternary_norm_one_agent7.py
```

The checker uses only the Python standard library. It verifies all unit norms; all 272 unordered-pair dot products across the two configurations; projective distinctness, including comparisons against the W-basis vectors; the literal target definition; the exact Gram matrices; and the host vertex count. Its output, `h4_ternary_norm_one_replay_agent7.json`, reports PASS.

The matrices were discovered by a Gray-code search over signed biadjacency patterns with a fixed spanning-tree gauge. The proof does not depend on the search being exhaustive. Once the displayed vectors are known, the short literal replay and the analytic dimension/transport arguments suffice.

## 5. Relation to the unbounded construction

The second witness has a full-support right-kernel vector for its signed 8 by 9 biadjacency matrix:

\[
x=(1,2,1,1,2,2,1,2,1),\qquad Mx=0.
\]

This is checked in the replay and is the compatibility hypothesis of the proved [period-three extension](path-cut-ternary-period3-agent7.md). The first witness has no such vector: its matrix has rank 8 and right kernel spanned by

\[
(2,1,0,0,0,1,1,0,0).
\]

These matrices do not meet the full-support-kernel hypotheses of the matrix-only lift. The stronger [isotropic-connector construction](path-cut-infinite-ternary-agent7.md) removes that restriction: in the full ambient space, the two configurations admit isotropic connectors `111212122|211` and `111122121|211`. Each connector pairs nontrivially with all W-vectors and exactly the odd U-vectors. The proved recurrence preserves this invariant while adjoining six U-labels, six W-labels and nine ambient dimensions. Consequently these very seeds now prove finite saturation for every H_(4+3t), t>=0.

This supplies the concrete base of an infinite positive family. It does not settle Bonamy et al. Problem 8.1, the remaining r>=5 with r congruent to0 or2 modulo3, or the general marked-tree frontier, and it does not count as another independent persistent-agent review.
