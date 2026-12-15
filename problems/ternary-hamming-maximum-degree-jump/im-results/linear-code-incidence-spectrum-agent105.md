# Spectrum of the incidence graph from a linear maximum code

**Classification:** Exact algebraic computation; exploratory reduction only.

Let
\[
C=\{x\in\mathbb F_3^n:\sum_i x_i=0\}.
\]
This is a maximum independent set of \(K_3^{\Box n}\), of size \(M=3^{n-1}\). Let \(C_s=\{x:\sum_i x_i=s\}\), \(s=1,2\). Every vertex in \(C_s\) has exactly \(n\) neighbors in \(C\), one obtained by changing each coordinate in the unique direction that corrects the syndrome.

Fix \(s=1\), and let \(B\) be the \(M\times M\) incidence matrix between \(C\) and \(C_1\). The diagonal entries of \(BB^\top\) are \(n\). Two distinct codewords \(c,c'\in C\) have a common neighbor in \(C_1\) exactly when their Hamming distance is two, in which case that common neighbor is unique: the two common neighbors of a distance-two pair lie one in each nonzero syndrome class. Therefore
\[
BB^\top=nI+A_D,
\]
where \(D\) is the Cayley graph on the additive group \(C\cong\mathbb F_3^{n-1}\) with generators \(e_i-e_j\), \(i\ne j\). Its degree is \(n(n-1)\).

Characters of \(C\) are indexed by \(a=(a_1,\ldots,a_n)\in\mathbb F_3^n\), modulo adding a constant vector. If \(n_r=|\{i:a_i=r\}|\), then the corresponding eigenvalue of \(A_D\) is
\[
\lambda(a)
=2\sum_{r=0}^2 {n_r\choose2}
-\sum_{0\le r<s\le2}n_rn_s
=\frac{3(n_0^2+n_1^2+n_2^2)-n^2-2n}{2}.
\]
Indeed, each generator pair \(e_i-e_j,e_j-e_i\) contributes \(2\) when \(a_i=a_j\), and \(-1\) otherwise.

The trivial character has eigenvalue \(n(n-1)\). The largest nontrivial eigenvalue occurs for symbol counts \((n-1,1,0)\), up to permutation, and equals \(n^2-4n+3\). Hence the largest nontrivial singular value of \(B\) is
\[
\sigma_2(B)=\sqrt{n^2-3n+3},
\]
while \(\sigma_1(B)=n\).

The two syndrome classes give identical incidence matrices up to coordinate relabeling. For the combined incidence matrix \([B_1\ B_2]\), the row Gram matrix is
\[
2nI+2A_D,
\]
so its top singular value is \(\sqrt2\,n\), and its largest nontrivial singular value is \(\sqrt{2n^2-6n+6}\).

## Why this matters

For a candidate complement \(A\) and a fixed maximum code \(C\), the trade sets \(R=C\setminus A\) and \(Y=A\setminus C\) induce a dense bipartite subgraph of this incidence structure whenever \(\mu(A)\) is close to \(n\). The spectrum shows that the normalized second singular value is \(1-\Theta(1/n)\), so a routine expander-mixing estimate is weak in precisely the near-extremal regime. This explains why the quadratic pair-counting bound does not immediately force an exponential-sized trade.

A stronger route likely needs higher-order information about the Hamming association scheme, a sharp edge-isoperimetric inequality for the distance-two Cayley graph, or a stability theorem beyond the ordinary second-eigenvalue bound. This spectral calculation is not itself a lower bound on the conjectured jump.
