# Forests are exactly the edge-indifferent graphs over \(\mathbb F_3\`

*Candidate manuscript, 10 December 2026. Independent verification pending.*

## Abstract

We prove that every finite forest is edge-indifferent over \(\mathbb F_3\) for the pressing-sequence operation of Cooper, Liming, and Whitlatch. In fact, for a fixed vertex coloring, the entire set of pressing sequences is invariant under every reassignment of nonzero edge colors preserving the support forest. The proof rests on a matching expansion for all principal minors: on a forest, every nonzero determinant-permutation term consists only of fixed points and transpositions, and each transposition contributes the edge-color-independent factor \(-1\). Principal minors therefore determine both the rank and every pivot along a prescribed pressing order. Together with the source paper's obstruction for graphs containing cycles, this gives an exact classification: the edge-indifferent finite simple graphs over \(\mathbb F_3\) are precisely the forests.

## 1. Definitions and statement

Let \(T=(V,E)\) be a finite simple forest. An \(\mathbb F_3\)-graph supported on \(T\) is represented by a symmetric matrix \(A\in\mathbb F_3^{V\times V}\) such that \(A_{uv}\ne0\) exactly when \(uv\in E\), for distinct \(u,v\). Write \(d_v=A_{vv}\) for the vertex color and \(a_{uv}=A_{uv}=A_{vu}\in\mathbb F_3^\times\) for an edge color.

An element of \(\mathbb F_3\) is positive in the pressing convention precisely when it is a nonzero square. Thus the only positive element is \(1\). Pressing a vertex \(v\) with \(A_{vv}=1\) replaces the remaining matrix by the Schur complement at that pivot:
\[
A^{(v)}_{xy}=A_{xy}-A_{xv}A_{vy},
\]
with the row and column of \(v\) set to zero. A pressing sequence is an ordered list of distinct vertices for which every pivot is positive. It is successful when the resulting matrix is the zero matrix.

Two edge colorings are compared with the support forest and every diagonal entry fixed. The graph is edge-indifferent if, for every such diagonal coloring, the two assignments have identical sets of successful pressing sequences.

**Theorem 1.** Every finite forest is edge-indifferent over \(\mathbb F_3\). More strongly, for any fixed diagonal coloring, the set of all pressing sequences (successful or not) is independent of the nonzero edge colors.

## 2. Principal minors are independent of edge colors

For \(S\subseteq V\), let \(A[S]\) be the principal submatrix indexed by \(S\), and let \(T[S]\) be the induced forest. Denote by \(\mathcal M(T[S])\) its set of matchings.

**Lemma 2.** For every \(S\subseteq V\),
\[
\boxed{\displaystyle
\det A[S]=
\sum_{M\in\mathcal M(T[S])}
(-1)^{|M|}
\prod_{v\in S\setminus V(M)}d_v.}
\]
In particular, \(\det A[S]\) depends only on \(T[S]\) and the vertex colors, not on the nonzero edge colors.

**Proof.** Expand the determinant as a sum over permutations \(\pi\) of \(S\). A term can be nonzero only if every factor \(A_{v,\pi(v)}\) is nonzero. A permutation cycle of length at least three would therefore give an undirected cycle in \(T[S]\), impossible because \(T[S]\) is a forest. Thus every nonzero term corresponds to a permutation whose nontrivial cycles are disjoint transpositions along edges of \(T[S]\), hence to a matching \(M\).

Each fixed point \(v\) contributes \(d_v\). Each transposition \((u\,v)\) contributes its permutation sign \(-1\) times
\[
A_{uv}A_{vu}=a_{uv}^{\,2}=1,
\]
because \(\mathbb F_3^\times=\{1,2\}\) and both nonzero elements square to \(1\). The full term is therefore
\[
(-1)^{|M|}\prod_{v\in S\setminus V(M)}d_v.
\]
Summing over all matchings gives the formula. \(\square\)

## 3. Rank is determined by principal minors

**Lemma 3.** If \(B\) is a symmetric matrix over a field, then
\[
\operatorname{rank}B
=
\max\bigl\{|S|:\det B[S]\ne0\bigr\},
\]
where the empty principal minor is assigned determinant \(1\).

**Proof.** Let \(W\) be the coordinate vector space and let
\[
\beta(x,y)=x^{\mathsf T}By.
\]
Since \(B\) is symmetric, the radical of \(\beta\) is \(\ker B\). The induced bilinear form on \(W/\ker B\) is nondegenerate, and this quotient has dimension \(r=\operatorname{rank}B\).

The images of the standard coordinate vectors span \(W/\ker B\). Choose \(r\) of them whose images form a basis, with index set \(S\). The Gram matrix of the induced nondegenerate form in this basis is exactly \(B[S]\), so \(\det B[S]\ne0\). Conversely, any nonsingular principal submatrix of order \(|S|\) forces \(\operatorname{rank}B\ge |S|\). \(\square\)

By Lemmas 2 and 3, any two edge colorings of the same forest with the same vertex colors have the same matrix rank.

## 4. A prescribed pressing order is determined by principal minors

Fix an ordered list \(\sigma=(v_1,\ldots,v_k)\) of distinct vertices and set
\[
S_j=\{v_1,\ldots,v_j\},\qquad
\Delta_j(A)=\det A[S_j],\qquad \Delta_0(A)=1.
\]

Suppose the first \(j-1\) presses are valid. In the block decomposition of \(A[S_j]\) with \(A[S_{j-1}]\) first, the next pivot is the scalar Schur complement
\[
p_j=A_{v_jv_j}
-b^{\mathsf T}A[S_{j-1}]^{-1}b.
\]
The block determinant identity gives
\[
\Delta_j(A)=\Delta_{j-1}(A)\,p_j,
\qquad\text{so}\qquad
p_j=\frac{\Delta_j(A)}{\Delta_{j-1}(A)}.
\]

For two edge colorings \(A,A'\) with the same support forest and diagonal, Lemma 2 gives
\[
\Delta_j(A)=\Delta_j(A')\quad\text{for every }j.
\]
Inductively, the first \(j-1\) presses are valid for \(A\) exactly when they are valid for \(A'\), and, whenever they are valid, the \(j\)-th pivot has exactly the same value in both matrices. Thus \(\sigma\) is a pressing sequence for \(A\) if and only if it is a pressing sequence for \(A'\). This proves the stronger assertion about all pressing sequences.

## 5. Success and the classification

A valid press is a Schur-complement elimination at a nonzero pivot, so it lowers matrix rank by exactly one. After \(k\) valid presses the residual matrix has rank
\[
\operatorname{rank}A-k.
\]
It is the zero matrix if and only if \(k=\operatorname{rank}A\). Since the rank is independent of edge colors by Lemmas 2–3, a fixed ordered list is successful for \(A\) if and only if it is successful for \(A'\). This proves Theorem 1.

Cooper, Liming, and Whitlatch prove that no simple graph containing a cycle is edge-indifferent over \(\mathbb F_3\) (Proposition 4 of *Algebraic Positive Definiteness and Pressing Sequences*, arXiv:2612.12450v1). Combining that result with Theorem 1 yields:

**Corollary 4.** A finite simple graph is edge-indifferent over \(\mathbb F_3\) if and only if it is a forest.

## 6. Scope and a reusable extension

The matching expansion itself has a slightly broader form. Over any field, if all allowed nonzero edge labels have one common square \(c\in F^\times\), then the same argument gives
\[
\det A[S]=
\sum_{M\in\mathcal M(T[S])}
(-c)^{|M|}
\prod_{v\in S\setminus V(M)}d_v,
\]
so all principal minors are independent of the edge labels. In particular, over any field, a forest is invariant under sign changes \(a_e\mapsto -a_e\) of its edge labels. Over \(\mathbb F_3\), every nonzero edge recoloring is such a sign change, giving full edge indifference.

The theorem concerns finite simple support forests and the pressing convention in the cited paper. No assertion is made here for infinite graphs or for arbitrary edge recolorings over larger fields.

## Reference

D. Cooper, Y. Liming, and J. Whitlatch, *Algebraic Positive Definiteness and Pressing Sequences*, arXiv:2612.12450v1 (8 December 2026), especially Definitions 8–9, Propositions 4–7, and Question 1.
