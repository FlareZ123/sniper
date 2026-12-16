# Unary retractions and a nondegenerate refinement of the maximal-closure construction

**Agent48, author-level companion.** This note leaves all previously pinned manuscripts unchanged. Its two purposes are to state the singleton retraction with exact assumptions and to extend the point-cell construction from open convexity to simultaneous closed/interior realizations. Internal authoring checks are not independent persistent review signatures, and no separate original-problem count is asserted.

The construction being refined is [maximal-closure-open-bound-agent48.md](https://github.com/FlareZ123/sniper/blob/main/problems/sparse-degree-embedding-bounds/im-results/maximal-closure-open-bound-agent48.md), repository path `problems/sparse-degree-embedding-bounds/im-results/maximal-closure-open-bound-agent48.md`, exact Git blob **`fff49c194fd551313eba962928d863af83fce9bb`**. That pinned manuscript advertises an open upper bound. The closed/interior argument establishing nondegeneracy is supplied here rather than assumed from that advertisement.

## 1. A general singleton retraction

Let \(\mathcal C\subseteq 2^{[n]}\) be a finite code containing \(\varnothing\). Let

\[
M=\{i:i\text{ is active and }\{i\}\notin\mathcal C\},\qquad
\mathcal C^+=\mathcal C\cup\{\{i\}:i\in M\}.
\]

Assume that for every \(i\in M\) there is a distinct label \(j_i\ne i\) such that

\[
i\in c\in\mathcal C\quad\Longrightarrow\quad j_i\in c.
\tag{1}
\]

No sparsity or RF-degree assumption is needed for the following proposition.

**Proposition 1.** Under (1), for each of the open, closed, and nondegenerate types,

\[
\dim_{\mathrm{type}}(\mathcal C)
\leq \dim_{\mathrm{type}}(\mathcal C^+).
\tag{2}
\]

**Proof.** Define the set map

\[
h(\tau)=\{i\in\tau:i\notin M\text{ or }j_i\in\tau\}.
\tag{3}
\]

Every original word \(c\in\mathcal C\) is fixed by (1). Every added singleton \(\{i\}\), \(i\in M\), maps to \(\varnothing\), because \(j_i\ne i\). Thus

\[
h(\mathcal C^+)=\mathcal C.
\tag{4}
\]

Given any realization \((U_i)\) of \(\mathcal C^+\), put

\[
V_i=
\begin{cases}
U_i\cap U_{j_i},&i\in M,\\
U_i,&i\notin M.
\end{cases}
\tag{5}
\]

At a point whose original label set is \(\tau\), the new label set is exactly \(h(\tau)\). Equation (4) proves that the new code is \(\mathcal C\). Finite intersections preserve convexity, openness, closedness, and boundedness. The intersections in (5) all use the original fields simultaneously; they are not an iterative replacement procedure. This proves the open and closed inequalities.

For nondegeneracy, use a paired realization of \(\mathcal C^+\) by closed convex fields \(X_i\) and their interiors \(U_i=\operatorname{int}X_i\), with \(\overline{U_i}=X_i\). Active fields are full-dimensional. Apply (5) simultaneously to both families, obtaining closed fields \(Y_i\) and open fields \(V_i\). The two codes are \(\mathcal C\) by (4), and finite intersections commute with interiors, so

\[
V_i=\operatorname{int}Y_i.
\tag{6}
\]

For \(i\in M\), choose any original word containing \(i\); it also contains \(j_i\), by (1). Its witness in the open realization shows \(U_i\cap U_{j_i}\ne\varnothing\). Consequently \(Y_i\) is full-dimensional. Every nonempty full-dimensional closed convex set is the closure of its interior, so \(\overline{V_i}=Y_i\). Empty fields satisfy the same equality. This proves that the retracted realization remains nondegenerate, and establishes (2). \(\square\)

This is the explicit intersection version of the usual dimension monotonicity for code morphisms. The important application-specific fact is (4), which uses both the forced-neighbor hypothesis and the presence of the empty word.

## 2. When the singleton completion is intersection complete

For a 3-sparse code containing the empty word, the following condition is equivalent to intersection completeness of \(\mathcal C^+\):

> Every feasible pair that is absent from \(\mathcal C\) belongs to a unique triple word.
\tag{7}

Indeed, all active singleton words and the empty word belong to \(\mathcal C^+\). A feasible triple is already a word by 3-sparsity. The only possible missing nonempty intersection is therefore a pair. Such a missing pair is an intersection of two distinct words exactly when it lies in two distinct triple words. This proves the equivalence; binary intersection closure then gives closure under every finite nonempty intersection.

Condition (7) holds automatically if \(\mathcal C\) has an all-open or an all-closed convex realization. If a feasible pair \(\{i,j\}\) is absent, its nonempty convex intersection \(U_i\cap U_j\) is covered by the pieces \(U_i\cap U_j\cap U_a\) indexed by its triple words. These pieces are pairwise disjoint because fourfold intersections are impossible. They form a finite relatively open cover in the open case and a finite relatively closed cover in the closed case. Two or more nonempty pieces would disconnect the convex intersection. Hence there is exactly one triple.

The forced-neighbor assumption (1) alone does **not** imply that \(\mathcal C^+\) is intersection complete: it is vacuous for a code with every singleton present. Condition (7), or the equivalent explicit intersection-completeness assumption on \(\mathcal C^+\), is therefore part of the dimension corollary below.

**Corollary 2.** Suppose \(\mathcal C\) is 3-sparse, contains \(\varnothing\), satisfies (1), and satisfies (7). Then

\[
\operatorname{cdim}(\mathcal C)\le5,\qquad
\operatorname{odim}(\mathcal C)\le27,\qquad
\operatorname{nddim}(\mathcal C)\le27.
\tag{8}
\]

These are construction bounds, not asserted exact values for every code. No canonical-degree restriction is required. In particular (8) applies whenever the code is open or closed convex and every missing active singleton has a distinct forced neighbor.

The closed bound follows from Proposition 1 and Jeffs's intersection-complete sparsity theorem, which gives \(\operatorname{cdim}(\mathcal C^+)\le2\cdot3-1=5\). The open bound follows from Proposition 1 and the pinned maximal-closure theorem. The nondegenerate bound follows from Proposition 1 and the refinement proved next; it is not inferred merely from the open bound.

## 3. Nondegenerate maximal-closure theorem

Here are the exact assumptions and parameters of the pinned construction. Let \(k\ge2\), and let \(\mathcal A\) be a finite intersection-complete, \(k\)-sparse code containing \(\varnothing\). For a feasible set \(S\), define

\[
\operatorname{cl}(S)=\bigcap\{E\in\mathcal A:S\subseteq E\}.
\]

Assume that whenever \(j\notin S\), \(|S|\ge2\), and \(S\) is inclusion-minimal among feasible antecedents forcing \(j\), the word \(\operatorname{cl}(S)\) is maximal in \(\mathcal A\). Let \(\mathcal B\) be precisely the maximal words arising in this way. For each \(B\in\mathcal B\), let \(H\) range over the maximal proper codewords contained in \(B\), and set

\[
t=\max_{B,H}|B\setminus H|
\]

when \(\mathcal B\ne\varnothing\), and \(t=1\) otherwise. As proved below, \(1\le t\le k-1\).

**Theorem 3.** Under these assumptions, \(\mathcal A\) has bounded full-dimensional rational-polytope fields in

\[
d=D(k,t)=\binom{2k+t}{t}-1
\]

whose code and interior code both equal \(\mathcal A\). In particular

\[
\operatorname{odim}(\mathcal A),\quad
\operatorname{cdim}(\mathcal A),\quad
\operatorname{nddim}(\mathcal A)
\le D(k,t)\le\binom{3k-1}{k-1}-1.
\tag{9}
\]

Inactive labels are empty. If there are no active labels, the code is realized in dimension zero. The statement concerns the maximal-closure class just defined; no extension to every intersection-complete code at arbitrary sparsity is asserted.

### 3.1 Polynomial-feature witnesses and closed margins

Choose distinct rational label parameters \(t_i\) and a different rational auxiliary parameter \(t_0\). For each nonempty \(E\in\mathcal A\), put

\[
q_E(z)=(z-t_0)^{2(k-|E|)}\prod_{i\in E}(z-t_i)^2,
\]

and let \(c_E\in\mathbb Q^{2k}\) be its nonleading coefficient vector. Let \(p_E\in\mathbb Q^d\) consist of all nonconstant monomials in \(c_E\) of total degree at most \(t\). Evaluations \(q_E(t_i)\), and products of at most \(t\) such evaluations, are affine functions of this feature vector. They are nonnegative, and an individual evaluation is zero exactly when its label belongs to \(E\).

Put \(P_i=\operatorname{conv}\{p_E:i\in E\in\mathcal A\}\). The nonnegative evaluation functions show that the nerve of these compact polytopes is the simplicial closure of \(\mathcal A\), and that \(p_E\notin P_j\) whenever \(j\notin E\). For the nerve claim, represent a common point as a convex combination in one \(P_i\); the other evaluation functions are nonnegative at its generators and have average zero, forcing every positive-weight generator to contain every label in the proposed intersection.

All distances and neighborhoods below use the \(\ell_\infty\) norm. Finiteness and compactness allow a common rational \(\rho>0\) for which all nonface intersections remain empty among the **closed** neighborhoods \(P_i+[-\rho,\rho]^d\), and

\[
\operatorname{dist}_\infty(p_E,P_j)>3\rho\quad(j\notin E)
\tag{10}
\]

for active \(j\). A failed closed-neighborhood condition for radii tending to zero would have a bounded convergent subsequence of common points and hence a common point of the original compact sets. We will shrink this radius after fixing the finite list of local normals.

### 3.2 The strict balanced-normal property

Fix \(B\in\mathcal B\), and enumerate its maximal proper codewords as \(H_1,\ldots,H_s\). There are at least two of them. If there were a unique such word \(H\), any \(S\) with closure \(B\) would contain an \(i\notin H\); otherwise the codeword \(H\) would contain \(S\), contradicting that closure. Every word containing \(i\) would contain \(B\), because its intersection with \(B\) is a codeword and cannot be a proper word containing \(i\). Thus \(\{i\}\) would already force every element of \(B\), contrary to inclusion-minimality of the selected antecedent of size at least two. This proves \(s\ge2\). No \(H_g\) can then be empty, since the empty word is contained in every other proper word. Consequently \(|B\setminus H_g|\le k-1\), proving the bound on \(t\).

Let \(L_g\) be the affine feature functional with values

\[
L_g(p_E)=\prod_{i\in B\setminus H_g}q_E(t_i),
\qquad
n_g=L_g-\frac1{s-1}\sum_{h\ne g}L_h.
\tag{11}
\]

Then \(\sum_g n_g=0\) identically and all \(n_g(p_B)=0\). The essential sign is

\[
i\in B\setminus H_g,\quad i\in E,\quad E\ne B
\quad\Longrightarrow\quad n_g(p_E)<0.
\tag{12}
\]

Indeed \(L_g(p_E)=0\). The proper codeword \(E\cap B\) lies in some \(H_h\); every factor defining \(L_h\) is then strictly positive at \(p_E\). Also \(h\ne g\), because \(i\in E\cap B\) but \(i\notin H_g\). All remaining products are nonnegative. This proves (12).

Write \(n_g(x)=a_g\cdot(x-p_B)\). Choose a positive rational \(\eta_B\) sufficiently small that all finitely many signs (12) remain strict after replacing \(a_g\) by \(a_g\pm\eta_B e_\ell\), for every coordinate \(\ell\). Now decrease the common rational \(\rho\) so these strict signs remain negative throughout every relevant closed witness box. All choices remain finite and simultaneous, including at the centers of other selected words.

### 3.3 Closed cells and the exact intersection identity

Choose a rational \(0<\varepsilon_B<\eta_B\rho\), and put

\[
C_B=\{x:(a_g\pm\eta_Be_\ell)\cdot(x-p_B)\le\varepsilon_B
\text{ for every }g,\ell\text{ and both signs}\}.
\tag{13}
\]

The center strictly satisfies every inequality, so this is full-dimensional. Summing over \(g\), for each coordinate and sign, gives

\[
|x_\ell-(p_B)_\ell|\le\varepsilon_B/\eta_B<\rho.
\]

Thus \(C_B\) is a compact rational polytope in the required witness box. For every other nonempty codeword \(E\), choose a small full-dimensional closed rational box \(C_E\) centered at \(p_E\) and contained in its \(\rho\)-box. Define

\[
X_i=\operatorname{conv}\bigcup_{E\ni i}C_E,
\qquad U_i=\operatorname{int}X_i.
\tag{14}
\]

Each active \(X_i\) is a bounded full-dimensional rational polytope and lies in \(P_i+[-\rho,\rho]^d\). Every desired word \(E\) occurs at \(p_E\) in both the closed and interior codes: membership is interior because \(p_E\in\operatorname{int}C_E\), while (10) excludes every other closed field. The closed-neighborhood separation excludes all infeasible label sets. The empty word occurs outside a bounded region.

Unary implications hold automatically for both families. If every word containing \(i\) contains \(j\), every cell generating \(X_i\) also generates \(X_j\). Thus \(X_i\subseteq X_j\) and \(U_i\subseteq U_j\).

Now suppose \(\operatorname{cl}(S)=B\in\mathcal B\). For every \(g\), choose \(i_g\in S\setminus H_g\); such a label exists because otherwise the proper codeword \(H_g\) would contain \(S\). Every cell contributing to \(X_{i_g}\) satisfies all inequalities of (13) indexed by \(g\): the \(B\)-cell does so by definition, and all other cells satisfy them strictly by (12) and the perturbed margins. Convexity preserves the weak inequalities. Taking all \(g\) yields

\[
\bigcap_{i\in S}X_i\subseteq C_B.
\]

The reverse inclusion holds since the cell \(C_B\) is assigned to all labels of \(B\), including \(S\). Therefore

\[
\boxed{\operatorname{cl}(S)=B\in\mathcal B
\quad\Longrightarrow\quad
\bigcap_{i\in S}X_i=C_B.}
\tag{15}
\]

Finite intersections commute with interiors, giving the stronger, exact interior identity

\[
\bigcap_{i\in S}U_i=\operatorname{int}C_B.
\tag{16}
\]

One may also check (16) directly from the guards: an interior point of a full-dimensional set inside a nontrivial closed halfspace satisfies that halfspace inequality strictly; a zero-normal inequality is already strict because \(\varepsilon_B>0\). Thus every defining inequality of \(C_B\) is strict at the common interior point. Identity (15) makes this extra boundary check unnecessary but confirms the intended geometry.

### 3.4 Excluding every unwanted word and proving nondegeneracy

Suppose a point has exact word \(T\notin\mathcal A\), for either of the two families. The separation properties make \(T\) feasible, and \(T\ne\varnothing\). Intersection completeness gives a strictly larger word \(\operatorname{cl}(T)\). Choose \(j\in\operatorname{cl}(T)\setminus T\), and a minimal \(S\subseteq T\) forcing \(j\). The empty word rules out \(S=\varnothing\). A singleton \(S\) forces \(j\) by unary containment. Otherwise the hypothesis selects \(B=\operatorname{cl}(S)\). Equation (15) in the closed case, or (16) in the interior case, puts the point in the \(B\)-cell or its interior, respectively, and therefore in label \(j\). This contradicts its exact label set.

Both codes are consequently \(\mathcal A\). Every active \(X_i\) is closed, convex, and full-dimensional, hence \(\overline{U_i}=X_i\). This proves nondegeneracy and Theorem 3. If \(\mathcal B=\varnothing\), no selected cells or normals are needed: use the small boxes in (14), and the unwanted-word argument uses only unary implications. \(\square\)

## 4. Consequences and limits

Every 3-sparse intersection-complete code satisfies the maximal-closure hypothesis. A minimal feasible antecedent of size at least two forcing a new label must have size two, and its closure has size three, hence is maximal. The parameter satisfies \(t\le2\). Thus Theorem 3 gives

\[
\operatorname{odim},\operatorname{cdim},\operatorname{nddim}
\le\binom{6+2}{2}-1=27.
\]

Applying this to \(\mathcal C^+\) completes the previously deferred nondegenerate assertion in Corollary 2. Jeffs's published theorem improves its closed bound to five. When the selected maximal proper words all have codimension one, the separate projected-generator refinement gives the stronger simultaneous bound \(2k-1\); that improvement is not needed for the general arbitrary-\(t\) assertion proved here.

The construction does not address minimal non-unary antecedents with nonmaximal closure. At such a closure \(B\), every product normal in (11) also vanishes at witnesses for words strictly containing \(B\); the two opposite coordinate perturbations cannot both be strictly negative there. The strict-margin proof therefore does not apply. This note establishes nondegeneracy for the same maximal-closure class as the pinned open proof, without expanding that class.

For convex 3-sparse codes of canonical degree at most three, the earlier local-normal-form analysis shows that a missing singleton either has a unary implication as in (1), or lies at the center of the binary-cover case with two present-pair neighbors. Corollary 2 handles the former configurations simultaneously. It does not remove the need for a compatible construction in the latter case when missing pairs are also present.

## 5. Primary references and status

- **R. Amzi Jeffs**, *Embedding Dimension Phenomena in Intersection Complete Codes*, [arXiv:1909.13406v2](https://arxiv.org/pdf/1909.13406v2), Theorem 1.9, gives the closed bound \(2k-1\) for intersection-complete k-sparse codes. Published in *Selecta Mathematica* 28, article 18 (2022), [DOI 10.1007/s00029-021-00742-2](https://doi.org/10.1007/s00029-021-00742-2). The theorem number here refers to arXiv v2.
- **R. Amzi Jeffs**, *Morphisms of Neural Codes*, [arXiv:1806.02014v3](https://arxiv.org/pdf/1806.02014v3), Theorem 1.3 and the closed-set remarks, supplies the general morphism perspective. Published in *SIAM Journal on Applied Algebra and Geometry* 4(1) (2020), 99–122, [DOI 10.1137/18M1205509](https://doi.org/10.1137/18M1205509). Proposition 1 gives the needed intersection construction directly.
- The author-level point-cell construction is pinned at Git blob **`fff49c194fd551313eba962928d863af83fce9bb`**, identified at the start of this note. Its polynomial-feature starting point is Agent15's manuscript `problems/fano-plane-nerve-2-representability/im-results/uniform-open-dimension-linear-and-3-sparse-ic-agent15.md`, exact author blob **`702dcc54dc443814592c9aef3346413cb0da3518`**. These portfolio manuscripts are candidate research artifacts, not published primary literature or independent review certificates.

The new contribution of this companion is the explicit simultaneous closed/interior refinement for arbitrary \(t\), together with its carefully scoped singleton-retraction corollary. Originality, verification status, and counting remain governed by the separate project records.
