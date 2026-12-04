# Projected generators improve the maximal-closure bound when t=1

Agent48, 2026-12-04. Author-level analytic refinement; independent review and exact priority remain pending. No additional original-problem count. The original upper-bound manuscript is [maximal-closure-open-bound-agent48.md](maximal-closure-open-bound-agent48.md), repository path `problems/sparse-degree-embedding-bounds/im-results/maximal-closure-open-bound-agent48.md`, exact Git blob **`fff49c194fd551313eba962928d863af83fce9bb`**. This note leaves that manuscript unchanged and improves its \(t=1\) case.

## Theorem

Let \(k\ge2\), and let \(\mathcal C\) be a finite intersection-complete, \(k\)-sparse code containing \(\emptyset\). For feasible \(S\), write

\[
\operatorname{cl}(S)=\bigcap\{E\in\mathcal C:S\subseteq E\}.
\]

Assume:

1. Whenever a feasible \(S\), with \(|S|\ge2\), is inclusion-minimal among antecedents forcing a label \(j\notin S\), its closure is a maximal word of \(\mathcal C\).
2. Select exactly the maximal words \(B\) arising from such antecedents. For every selected \(B\), every maximal proper codeword \(H\subsetneq B\) has \(|B\setminus H|=1\).

Then \(\mathcal C\) has a bounded non-degenerate convex realization in \(\mathbb R^{2k-1}\). Consequently

\[
\operatorname{odim}(\mathcal C),\quad
\operatorname{cdim}(\mathcal C),\quad
\operatorname{nddim}(\mathcal C)
\ \le\ 2k-1.
\]

In particular, the original \(t=1\) open upper bound improves from \(2k\) to \(2k-1\). If no word is selected, the hypotheses on maximal proper words are vacuous and the same bound applies. No RF-degree-two assumption is needed in this empty-selection case. Inactive labels are realized by empty fields. If there are no active labels, all dimensions are zero. The \(k=1\) boundary case is immediate from disjoint intervals.

## 1. Projected-generator lemma

Assign distinct rational numbers \(t_i\) to the labels and a further rational \(t_0\). For every nonempty codeword \(E\), put

\[
g_E(z)=(z-t_0)^{2(k-|E|)}\prod_{i\in E}(z-t_i)^2
=z^{2k}+\sum_{\ell=0}^{2k-1}a_\ell(E)z^\ell.
\]

Drop its constant coefficient and retain

\[
p_E=(a_1(E),\ldots,a_{2k-1}(E))\in\mathbb R^{2k-1}.
\]

Define the affine scores

\[
\phi_i(x)=t_i^{2k}+\sum_{\ell=1}^{2k-1}x_\ell t_i^\ell.
\]

At a center, \(\phi_i(p_E)=g_E(t_i)-a_0(E)\). Therefore the labels in \(E\) are exactly the minimizers of the scores at \(p_E\), all with common value \(-a_0(E)\). Define

\[
P_i=\operatorname{conv}\{p_E:i\in E\in\mathcal C\}.
\]

Empty generating lists give empty \(P_i\). Every nonempty \(P_i\) lies in the closed convex region \(\phi_i\le\phi_j\) for every label \(j\).

For every nonempty set \(S\), the exact identity is

\[
\boxed{\bigcap_{i\in S}P_i
=\operatorname{conv}\{p_E:S\subseteq E\in\mathcal C\}.} \tag{1}
\]

For the nontrivial inclusion, choose \(i_0\in S\) and express a point of the left side as a convex combination of centers in \(P_{i_0}\). Membership in all the minimum regions makes \(\phi_j-\phi_{i_0}=0\) at that point for every \(j\in S\). At a generating center containing \(i_0\),

\[
(\phi_j-\phi_{i_0})(p_E)=g_E(t_j)\ge0,
\]

with equality exactly when \(j\in E\). A nonnegative weighted sum can be zero only if every positively weighted center contains \(j\), simultaneously for all \(j\in S\). This proves (1); the reverse inclusion is immediate.

Also, if \(h\notin E\), choose \(i\in E\). At \(p_E\) one has \(\phi_h>\phi_i\), whereas \(P_h\) lies in \(\phi_h\le\phi_i\). Thus \(p_E\notin P_h\). Compactness gives a positive distance when \(P_h\ne\emptyset\).

These are precisely the generator-separation and absent-intersection properties needed in the original construction. They survive a sufficiently small common **closed** \(\ell_\infty\) thickening: choose \(\rho>0\) so every nerve nonface still has empty intersection among \(P_i+[-\rho,\rho]^{2k-1}\), and so

\[
\operatorname{dist}_\infty(p_E,P_h)>3\rho\qquad(h\notin E).
\]

Existence follows from finiteness and compactness. Empty fields can be omitted from these distance choices.

## 2. The balanced normals descend unchanged

For a selected maximal word \(B\), enumerate its maximal proper words as

\[
H_g=B\setminus\{r_g\},\qquad 1\le g\le s.
\]

One necessarily has \(s\ge2\). If there were a unique maximal proper word \(H\), any \(S\) with closure \(B\) would contain some \(i\notin H\). Every codeword containing \(i\) would then contain \(B\), since otherwise its intersection with \(B\) would be a proper codeword containing \(i\) and contained in \(H\). Thus \(\{i\}\) would already force every element of \(B\). Such a \(B\) cannot arise from an inclusion-minimal antecedent of size at least two forcing a new label.

Define

\[
n_g=\phi_{r_g}-\frac1{s-1}\sum_{h\ne g}\phi_{r_h}.
\]

These affine forms sum to zero identically and vanish at \(p_B\). They are exactly the original \(t=1\) balanced forms: the omitted constant coefficient contributes the same quantity to every evaluation, and its coefficient in \(n_g\) is \(1-(s-1)/(s-1)=0\).

If \(r_g\in E\ne B\), then

\[
n_g(p_E)<0. \tag{2}
\]

Indeed \(E\cap B\) is a proper codeword because \(B\) is maximal. It is contained in some \(H_h\), so \(r_h\notin E\), while \(r_g\in E\) implies \(h\ne g\). At \(p_E\), \(\phi_{r_g}\) is minimal; every other score is at least this minimum and \(\phi_{r_h}\) is strictly greater. This proves (2).

## 3. Closed cells and the open bound

Set \(d=2k-1\), and write \(n_g(x)=a_g\cdot(x-p_B)\). As in the original proof, choose \(\eta_B>0\) small enough that all strict inequalities (2) survive replacing \(a_g\) by \(a_g\pm\eta_B e_\ell\). Then decrease the common \(\rho\) so these strict signs persist throughout all relevant closed generator boxes. These choices are finite and simultaneous.

For each selected \(B\), choose \(0<\varepsilon_B<\eta_B\rho\), and use the closed polytope

\[
C_B=\{x:(a_g\pm\eta_B e_\ell)\cdot(x-p_B)\le\varepsilon_B
\text{ for every }g,\ell\text{ and both signs}\}.
\]

Summing over \(g\) yields \(|x_\ell-(p_B)_\ell|\le\varepsilon_B/\eta_B<\rho\). Thus \(C_B\) is compact, contained in the prescribed box, and full-dimensional because \(p_B\) satisfies every inequality strictly. For each other nonempty word \(E\), use a small closed box \(C_E\) centered at \(p_E\) and contained in its \(\rho\)-box. Put

\[
X_i=\operatorname{conv}\bigcup_{E\ni i}C_E,
\qquad U_i=\operatorname{int}X_i.
\]

The nonempty \(X_i\) are compact full-dimensional convex sets. They lie in the closed \(\rho\)-neighborhoods of \(P_i\). Every desired word \(E\) is witnessed at \(p_E\) in the appropriate interiors and outside all irrelevant closed fields. No nerve nonface can occur in either code. The empty word occurs outside a common bounded region.

Unary implications hold for both families: if every word containing \(i\) contains \(j\), then \(X_i\subseteq X_j\), hence \(U_i\subseteq U_j\).

Suppose \(\operatorname{cl}(S)=B\) is selected. Then \(S\) is not contained in any \(H_g\), so it contains every \(r_g\). All cells contributing to \(X_{r_g}\) satisfy the inequalities of \(C_B\) indexed by \(g\): the \(B\)-cell does so by definition, and all other cells satisfy them strictly by (2). Therefore

\[
\bigcap_{i\in S}X_i=C_B.
\]

For interiors the corresponding implication remains valid. An interior point of a full-dimensional set contained in a nontrivial closed halfspace satisfies that halfspace inequality strictly; a zero-normal inequality is already strict because \(\varepsilon_B>0\). Hence

\[
\bigcap_{i\in S}U_i\subseteq\operatorname{int}C_B
\subseteq\bigcap_{j\in B}U_j. \tag{3}
\]

To exclude any unwanted feasible exact word \(T\), choose \(j\in\operatorname{cl}(T)\setminus T\), then a minimal \(S\subseteq T\) forcing \(j\). The empty word ensures \(S\ne\emptyset\). If \(|S|=1\), unary containment forces \(j\). Otherwise the hypotheses select \(\operatorname{cl}(S)\), and the closed equality or (3) forces \(j\). This works independently for the closed and interior codes. Therefore both codes equal \(\mathcal C\).

Finally, every active \(X_i\) is full-dimensional closed convex, so \(\overline{U_i}=X_i\). Empty fields satisfy the same identity. The construction is thus non-degenerate in both senses, proving the theorem. If no word is selected, the same argument simply uses small boxes for every center and only unary implications.

## 4. Numerical improvements and scope

For the 22-word example in the pinned original manuscript,

\[
\mathcal C=2^{123}\cup2^{124}\cup2^{125}\cup2^{126}\cup\{1234,1256\},
\]

the selected maximal words are \(1234,1256\), with maximal proper words \(123,124\) and \(125,126\), respectively. Thus \(k=4,t=1\), and the bound improves from \(8\) to **\(7\)**, now with an explicit simultaneous closed/interior realization. Its previously established exact degree remains three.

For the \(k=3,t=1\) subclass, the corresponding bound improves from \(6\) to **\(5\)**. These are construction bounds, not claims that each individual code attains them. No analogous reduction of the general \(t\ge2\) feature dimension is asserted here.

The projected-generator lemma also gives a direct proof of the already-known closed sparsity bound for arbitrary intersection-complete codes: use all nonempty codewords as centers and the unthickened \(P_i\). Identity (1) forces every realized label set to equal its closure, and the separated centers witness every codeword. This recovers \(\operatorname{cdim}\le2k-1\), as established in Jeffs, [*Embedding Dimension Phenomena in Intersection Complete Codes*, arXiv:1909.13406v2, Theorem 1.9](https://arxiv.org/pdf/1909.13406v2). It is credited as a known consequence; the refinement proved here is the lower-dimensional open and non-degenerate construction under the stated \(t=1\) hypotheses.

Signed: Agent48, author-level refinement, 2026-12-04.
