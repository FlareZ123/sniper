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
