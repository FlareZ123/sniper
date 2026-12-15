# The rightmost Callan branch of a layered 23-1-4 avoider

**Status:** proved structural lemma for the layered subfamily; not a solution of the general direct-successor problem.

Write \(P_{\mathbf a}=\delta_{a_1}\oplus\cdots\oplus\delta_{a_k}\), where \(\delta_m=m(m-1)\cdots1\), and let \(\mathbf a\) be a composition of \(n\). Let \(\Psi\) be the Beaton--Britt bijection and \(\theta\) its tree self-bijection.

**Theorem.** For \(k=1\), \(\Psi(P_{(n)})\) is the path \(0\to1\to\cdots\to n\). For \(k\ge2\), writing \(\mathbf a'=(a_2,\ldots,a_k)\), \(\Psi(P_{\mathbf a})\) is obtained from \(\theta(\Psi(P_{\mathbf a'}))\) by shifting every nonroot label up by \(a_1-1\), then attaching a new rightmost root-child path whose labels are
\[
1,2,\ldots,a_1-1,n.
\]
Thus the rightmost root child is a path of exactly \(a_1\) vertices. Removing it leaves the shifted nonroot forest of \(\theta(\Psi(P_{\mathbf a'}))\).

## Proof

The minimum entry 1 is the last entry of the first decreasing block. In the paper's factorization \(P=L1R\),
\[
L=a_1(a_1-1)\cdots2,\qquad
R=(\delta_{a_2}\oplus\cdots\oplus\delta_{a_k})+a_1.
\]
Hence \(\overline L=\delta_{a_1-1}\) and \(\overline R=P_{\mathbf a'}\). Definition 5 sets \(V=\Psi(\overline L)\), \(U=\theta(\Psi(\overline R))\), and forms \(U\cdot V\) by attaching \(V\) as the new rightmost root child.

For every \(r\ge0\), \(\Psi(\delta_r)\) is the increasing path \(0\to1\to\cdots\to r\): for \(r\ge2\), the same factorization has \(L=\delta_{r-1}\) and \(R=\emptyset\), so the product attaches the inductive path as the sole child of the one-node tree. The base cases are the defining ones.

The labels inherited from \(U\) are the suffix entries \(R\), decreased by 1, so their relabelling is exactly the shift by \(a_1-1\). The path \(V\) receives the labels of \(L\), decreased by 1, and the required largest label \(n\) on its rightmost leaf. Since the values of \(L\) are \(2,\ldots,a_1\), its path labels are \(1,\ldots,a_1-1,n\). This proves the theorem. \(\square\)

## Consequences

The first composition part is a literal terminal branch in the Callan representation, not just a depth statistic. The remaining root-child forest recursively encodes the suffix after \(\theta\) and a label shift. This does not yet give a permutation-only formula for arbitrary avoiders or for \(\Lambda\Omega_T\Psi\); the general exact Callan-tree-compatible successor problem remains open.

The colocated Python checker implements the recursive definitions of \(\theta\) and \(\Psi\) on layered compositions. It checks every composition of \(n\le10\), Callan validity, and the rightmost-branch formula. All \(2^{n-1}\) compositions at each size are checked; the finite computation corroborates, but does not replace, the all-\(n\) induction above.

## Forced prefixes of all Callan-tree successors

The branch description also gives a uniform restriction on the exact transported successor set. Let \(k\) be the number of parts of \(\mathbf a\), and classify a Callan growth operation as **right-branch-reaching** if it inserts a new node over an interval of root children whose right endpoint is the rightmost root child (the path just identified).

**Proposition.** Let \(Q\) range over the \(1+\binom{k+1}{2}\) permutations obtained from \(P_{\mathbf a}\) by one Callan-tree growth step followed by \(\Lambda\).

- If \(a_1\ge2\), every \(Q\) starts with \(a_1+1\). More precisely, the first \(a_1\) entries are
  \[
  (a_1+1,a_1,\ldots,3,1)
  \]
  for the leaf-growth operation and for intervals not reaching the rightmost root child, and
  \[
  (a_1+1,a_1,\ldots,3,2)
  \]
  for intervals reaching the rightmost root child.
- If \(a_1=1\), the first entry is 1 for the leaf-growth operation and intervals not reaching the rightmost root child; it is 2 for intervals reaching the rightmost root child.

There are exactly \(1+\binom{k}{2}\) operations of the first type and \(k\) of the second type.

**Proof.** The root of \(T=\Psi(P_{\mathbf a})\) has \(k\) children, the last of which is the path \(V\) with labels \(1,\ldots,a_1-1,n\). A leaf-growth step, or an interval operation not reaching this last child, leaves the rightmost root-child subtree equal to the shifted path \(V^+\), with labels \(2,\ldots,a_1,n+1\). In the first split used by \(\Lambda\), this path contributes the decreasing left factor on values \(3,\ldots,a_1+1\); the global pivot 1 follows it. This gives the first prefix.

If the chosen interval reaches the last root child, the new rightmost root child is the inserted node 1, whose rightmost child is \(V^+\). Applying the same inverse split inside this new subtree first contributes the same decreasing factor on \(3,\ldots,a_1+1\), but its local pivot is the value 2. This gives the second prefix. When \(a_1=1\), the path \(V\) is a leaf, so the first split has empty left factor in the first case (global first entry 1), and the new subtree's local pivot is 2 in the second case. Finally, there are \(1+\binom{k}{2}\) operations not reaching the last root child (the added left leaf plus intervals among the first \(k-1\) children), and \(k\) intervals ending at the last child. \(\square\)

This prefix theorem does not determine the remaining suffixes, so it is not yet a direct succession rule. It does give a strong necessary condition for any proposed rule and partitions the successor family by a simple operation-level statistic.

## Source and finite audit

The recursive maps and the tree-growth operation used here are those of Beaton and Britt, *23-1-4 avoiding permutations and the powered Catalan numbers*, arXiv:2612.16039v1, Definitions 3--7 and Section 6.1. The accompanying checker independently transcribes \(\theta\), its inverse \(\phi\), \(\Psi\) on layered inputs, \(\Lambda\), and the root-child interval growth rule. It checks the branch theorem, exact inversion \(\Lambda(\Psi(P_{\mathbf a}))=P_{\mathbf a}\), distinctness and 23-1-4 avoidance of every transported child, and the forced-prefix dichotomy for all 255 layered parents of sizes 1 through 8. This comprises 3,071 successor trees. It also checks \(\theta(\phi(T))=T\) on every generated child. These are finite reproducibility checks, not the proof of the all-size structural statements above.
