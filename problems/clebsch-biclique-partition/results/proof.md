# The biclique partition number of the Clebsch graph

**Theorem.** Let \(G\) have as vertices the sixteen even-weight words in \(\mathbb F_2^5\), with two vertices adjacent exactly when their Hamming distance is four. Then
\[
\operatorname{bp}(G)=11,
\]
where \(\operatorname{bp}(G)\) is the minimum number of complete bipartite subgraphs whose edge sets partition \(E(G)\).

## Cayley model and spectrum

Let
\[
V=\{x\in\mathbb F_2^5:\;x_1+\cdots+x_5=0\}.
\]
For \(j\in\{1,\ldots,5\}\), put \(g_j=\mathbf 1+e_j\), where \(\mathbf 1=(1,1,1,1,1)\). Each \(g_j\) has weight four, and
\[
G=\operatorname{Cay}(V,\{g_1,\ldots,g_5\}).
\]
Thus \(G\) is a simple 5-regular graph on 16 vertices with 40 edges.

The characters of \(V\) are \(\chi_s(x)=(-1)^{s\cdot x}\), with \(s\in\mathbb F_2^5\) taken modulo the span of \(\mathbf1\). Choose the unique representative of each character having weight \(t\in\{0,1,2\}\). Its adjacency eigenvalue is
\[
\begin{aligned}
\lambda_s
 &=\sum_{j=1}^5\chi_s(g_j)\\
 &=\sum_{j=1}^5(-1)^{s\cdot(\mathbf1+e_j)}\\
 &=(-1)^t\sum_{j=1}^5(-1)^{s_j}\\
 &=(-1)^t(5-2t).
\end{aligned}
\]
There are \(\binom 5t\) representatives of weight \(t\). Hence the spectrum is
\[
5^{(1)},\qquad 1^{(10)},\qquad (-3)^{(5)}.
\]
The positive inertia of the adjacency matrix is 11.

## Lower bound by positive inertia

Suppose the edges are partitioned into \(r\) bicliques \(K_{X_i,Y_i}\). Let \(u_i,v_i\in\mathbb R^{16}\) be the indicator vectors of \(X_i,Y_i\). The adjacency matrix is
\[
A=\sum_{i=1}^r(u_iv_i^{\mathsf T}+v_iu_i^{\mathsf T}).
\]
Let \(E_+\) be the positive eigenspace of \(A\), of dimension 11. If \(r<11\), the \(r\) homogeneous constraints \(u_i^{\mathsf T}z=0\) leave a nonzero \(z\in E_+\). Then
\[
z^{\mathsf T}Az
=2\sum_{i=1}^r(z^{\mathsf T}u_i)(z^{\mathsf T}v_i)=0,
\]
contradicting strict positivity of \(A\) on \(E_+\). Therefore
\[
\operatorname{bp}(G)\ge11.
\]

## Matching upper bound

Let \(S\) be the five weight-four words. Any two distinct members of \(S\) differ in exactly two coordinates, so \(S\) is independent. Its complement \(C=V\setminus S\) is a vertex cover of size 11.

Order \(C\) lexicographically and assign each edge to its first endpoint in \(C\). The edges assigned to a fixed \(c\in C\) form a star centered at \(c\), hence a biclique. Every edge is assigned exactly once because \(C\) is a vertex cover. This partitions \(E(G)\) into at most 11 bicliques, so
\[
\operatorname{bp}(G)\le11.
\]
Together with the inertia lower bound,
\[
\boxed{\operatorname{bp}(G)=11}.
\]

The upper-bound construction is algorithmic and exact; the existing bit-mask checker independently verifies that it gives eleven nonempty stars partitioning all 40 edges.

## Scope

This is the biclique partition number of the **simple** Clebsch graph. It is distinct from the graph-addressing parameter studied by Cioabă, Elzinga, Markiewitz, Vander Meulen and Vanderwoerd (2017), which equals the biclique partition number of the Clebsch graph's **distance multigraph**. The result here does not resolve that separate problem.
