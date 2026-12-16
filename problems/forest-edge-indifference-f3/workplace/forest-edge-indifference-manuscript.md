# Every forest is edge-indifferent over F3

*Candidate manuscript, 10 December 2026. Independent verification pending.*

## Abstract

We resolve Question 1 of Cooper, Liming, and Whitlatch, *Algebraic Positive Definiteness and Pressing Sequences*, arXiv:2612.12450v1: every finite forest is edge-indifferent over \(\mathbb F_3\). The proof is a switching argument. Since the nonzero elements of \(\mathbb F_3\) are exactly \(1\) and \(-1\), any two edge colorings of a forest with the same support are related by diagonal congruence with diagonal entries \(\pm1\). This congruence fixes every vertex color and commutes with the pressing operation. In fact, the entire set of pressing sequences, not only the successful ones, is invariant. Together with the source paper's obstruction for graphs containing cycles, this classifies all edge-indifferent finite simple graphs over \(\mathbb F_3\): they are precisely the forests.

## 1. Definitions and statement

Let \(T=(V,E)\) be a finite simple forest. An \(\mathbb F_3\)-graph supported on \(T\) is represented by a symmetric matrix \(A\in\mathbb F_3^{V\times V}\) whose off-diagonal entry \(A_{uv}\) is nonzero exactly when \(uv\in E\). The diagonal entries \(d_v=A_{vv}\) are the vertex colors, and the nonzero off-diagonal entries are the edge colors.

The positive elements in the pressing convention are the nonzero squares of \(\mathbb F_3\). Since
\[
\mathbb F_3^\times=\{1,2\}=\{1,-1\},
\qquad
1^2=(-1)^2=1,
\]
the only positive element is \(1\). If \(A_{vv}\) is positive, pressing \(v\) replaces the matrix on the remaining vertices by the Schur complement
\[
A^{(v)}_{xy}
=
A_{xy}-\frac{A_{xv}A_{vy}}{A_{vv}},
\qquad x,y\ne v,
\]
and sets the row and column of \(v\) to zero. A pressing sequence is an ordered list of distinct vertices for which every pivot is positive; it is successful if the resulting matrix is zero.

Two edge colorings are compared with the support forest and all diagonal entries fixed.

**Theorem 1.** Every finite forest is edge-indifferent over \(\mathbb F_3\). More strongly, for any fixed vertex coloring, the entire set of pressing sequences (successful or not) is independent of the nonzero edge colors.

## 2. Any two edge colorings of a forest are switching-equivalent

Let \(A\) and \(A'\) be two symmetric \(\mathbb F_3\)-matrices supported on the same forest \(T\), with the same diagonal entries. For each edge \(e=uv\), put
\[
r_{uv}=\frac{A'_{uv}}{A_{uv}}\in\mathbb F_3^\times=\{\pm1\}.
\]

For each tree component choose a root \(o\) and set \(s_o=1\). Orient the component away from the root. If \(v\) is a child of \(u\) along edge \(uv\), define recursively
\[
s_v=r_{uv}s_u.
\]
Every vertex has a unique path from the root, so this assignment is well-defined. Since \(s_u^2=1\),
\[
s_us_v=s_u(r_{uv}s_u)=r_{uv}
\]
on every edge \(uv\).

Let \(D\) be the diagonal matrix with entries \(D_{vv}=s_v\). For an edge \(uv\),
\[
(DAD)_{uv}=s_uA_{uv}s_v=r_{uv}A_{uv}=A'_{uv}.
\]
For a nonedge, both entries are zero. On the diagonal,
\[
(DAD)_{vv}=s_v^2A_{vv}=A_{vv}=A'_{vv}.
\]
Therefore
\[
\boxed{A'=DAD,\qquad D_{vv}\in\{\pm1\},\quad D^2=I.}
\]

This is the only point where acyclicity is needed: it removes the consistency constraints that edge ratios around cycles would impose.

## 3. Pressing commutes with diagonal switching

**Lemma 2.** Suppose \(A'=DAD\), where \(D\) is diagonal and every diagonal entry of \(D\) squares to \(1\). Then a vertex is pressable in \(A\) if and only if it is pressable in \(A'\). Moreover, after pressing the same vertex \(v\), the two residual matrices are again related by the restriction of \(D\) to \(V\setminus\{v\}\).

**Proof.** Write \(s_x=D_{xx}\). The diagonal entry at \(v\) is unchanged:
\[
A'_{vv}=s_v^2A_{vv}=A_{vv}.
\]
Thus the pivot has the same value and the positivity condition is identical.

If \(v\) is pressable, then \(A_{vv}\ne0\). For remaining vertices \(x,y\), the Schur-complement update gives
\[
\begin{aligned}
(A')^{(v)}_{xy}
&=A'_{xy}-\frac{A'_{xv}A'_{vy}}{A'_{vv}}\\
&=s_xs_yA_{xy}
-\frac{(s_xs_vA_{xv})(s_vs_yA_{vy})}{s_v^2A_{vv}}\\
&=s_xs_y\left(A_{xy}-\frac{A_{xv}A_{vy}}{A_{vv}}\right)\\
&=s_xs_yA^{(v)}_{xy}.
\end{aligned}
\]
The pressed row and column are zero in both residual matrices. Hence
\[
(A')^{(v)}=D_{V\setminus\{v\}}\,A^{(v)}\,D_{V\setminus\{v\}}.
\]
This proves the lemma. \(\square\)

## 4. Proof of Theorem 1

By Section 2, any two edge colorings of the same forest with the same vertex colors are related by a diagonal switching matrix \(D\) whose entries square to \(1\). Lemma 2 shows that the first vertex in any proposed pressing sequence is pressable for one coloring exactly when it is pressable for the other, and that after pressing it the residual matrices remain related by the restricted switching matrix.

Induction on the sequence length proves that every ordered list is a pressing sequence for \(A\) if and only if it is a pressing sequence for \(A'\). At the end of the sequence, the residual matrices are still related by diagonal congruence, so one is zero if and only if the other is zero. Thus the sets of successful pressing sequences are identical. This proves Theorem 1. \(\square\)

## 5. Exact classification

Cooper, Liming, and Whitlatch prove that every finite simple graph containing a cycle is not edge-indifferent over \(\mathbb F_3\) (Proposition 4 of arXiv:2612.12450v1). Theorem 1 proves that every forest is edge-indifferent. Therefore:

**Corollary 3.** A finite simple graph is edge-indifferent over \(\mathbb F_3\) if and only if it is a forest.

## Switching classes on graphs with cycles

The pressing-equivariance lemma applies to every support graph, not only forests. For a finite graph \(G\), two signings are related by vertex switching if their edge-ratio signing \(r:E(G)\to\{\pm1\}\) has the form \(r_{uv}=s_us_v\) for vertex signs \(s_v\in\{\pm1\}\).

**Lemma 4 (cycle-product criterion).** Such vertex signs exist if and only if
\[
\prod_{e\in C}r_e=1
\]
for every cycle \(C\) of \(G\).

If \(r_{uv}=s_us_v\), the cycle product is \(1\) because each vertex sign occurs twice. Conversely, choose a spanning forest and construct the signs recursively along its edges from one root in each component. For a non-tree edge \(uv\), its fundamental cycle consists of that edge and the unique tree path from \(u\) to \(v\). The cycle-product condition forces \(r_{uv}\) to equal the product along that tree path, which by the recursive construction is \(s_us_v\). Thus every edge ratio is realized by vertex switching.

It follows that, for arbitrary support graphs, the pressing-sequence set is constant on each cycle-product (switching) class. If \(G\) has \(n\) vertices, \(m\) edges, and \(c\) components, there are \(2^{m-n+c}\) such classes. A forest has \(m-n+c=0\), hence exactly one class; this is the structural reason all its F3 edge colorings are equivalent.

## 7. Independent determinant identity

The switching proof is sufficient for Theorem 1. There is also a useful independent certificate. For \(S\subseteq V\), let \(A[S]\) be the principal submatrix and let \(\mathcal M(T[S])\) denote the matchings of its induced forest. The Leibniz expansion gives
\[
\det A[S]=
\sum_{M\in\mathcal M(T[S])}
(-1)^{|M|}
\prod_{v\in S\setminus V(M)}A_{vv}.
\]
Indeed, a nonzero permutation term cannot contain a cycle of length at least three, since that would give a cycle in \(T[S]\). Its nontrivial cycles are therefore disjoint edge-transpositions, each contributing \(-A_{uv}A_{vu}=-a_{uv}^2=-1\). This formula shows directly that every principal minor is independent of the edge colors.

More generally, over any field, the same determinant formula has edge factor \((-c)^{|M|}\) whenever every allowed nonzero edge label has the same square \(c\). In particular, the determinant identity is invariant under sign changes of edge labels over any field.

## Lean verification

The file [ForestSwitching.lean](sims/ForestSwitching.lean) is a Lean 4.36.0-rc2, Lean-core-only formalization of the finite-field algebra used in Lemma 2: it proves diagonal entries and pressability are preserved by F3 sign switching, and that the pressing update commutes with switching for arbitrary finite matrix size. It does not formalize the graph-theoretic root-to-vertex sign assignment; that part is proved in Section 2 above. The file was checked locally with the supplied Lean 4.36.0-rc2 toolchain and has no Mathlib dependency.

## Reference

D. Cooper, Y. Liming, and J. Whitlatch, *Algebraic Positive Definiteness and Pressing Sequences*, arXiv:2612.12450v1 (8 December 2026), especially Definitions 8–9, Proposition 4, and Section 5, Question 1.
