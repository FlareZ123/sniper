# Order-27 alpha-nine coefficient profile is not graph-realizable

Date: 14 December 2026. Research issue: [#587](https://github.com/FlareZ123/sniper/issues/587).

## Statement

The order-27, independence-number-nine coefficient vector identified as the first surviving relaxation profile in Agent 90's coefficient-interval synthesis,
\[
(1,27,60,114,181,127,84,36,9,1),
\]
is not the clique vector of any finite simple graph. Equivalently, it is not realized by a graph whose independence polynomial is
\[
(x^4+3x^2+1)(1+27x+57x^2+33x^3+9x^4+x^5).
\]
This removes that particular coefficient-level candidate. It does **not** by itself exclude every alpha-nine profile at order 27 or solve the original minimum-order problem.

## Proof

Suppose \(H\) had the displayed clique vector, and let \(K\) be its unique \(K_9\). The \(K_9\) contributes exactly
\[
\binom96=84,\quad \binom97=36,\quad \binom98=9,\quad \binom99=1
\]
cliques of sizes six through nine. Since these are the total counts in the vector, every clique of size at least six is contained in \(K\). Put \(X=V(H)\setminus K\) and \(J=H[X]\). Then \(J\) is \(K_6\)-free.

For \(x\in X\), write \(d_x=|N_H(x)\cap K|\). Since \(x\) together with any five of its neighbours in \(K\) would form a \(K_6\) outside \(K\), \(d_x\le4\).

For an edge \(xy\in E(J)\), put \(c_{xy}=|N_H(x)\cap N_H(y)\cap K|\). If \(c_{xy}\ge4\), the edge \(xy\) and four common neighbours in \(K\) form a \(K_6\) outside \(K\); hence \(c_{xy}\le3\).

For a triangle \(T\in K_3(J)\), put \(c_T=|N_H(T)\cap K|\). Similarly, \(c_T\le2\), since three common neighbours in \(K\) would extend \(T\) to a \(K_6\) outside \(K\).

Subtracting the clique counts of \(K_9\) from the vector leaves exactly 30 triangles, 55 four-cliques, and one five-clique that use at least one vertex of \(X\).

Let
\[
a=\sum_{x\in X}\binom{d_x}{2},\qquad
b=\sum_{xy\in E(J)}c_{xy},\qquad
t=|K_3(J)|.
\]
Classifying each extra triangle by its number of vertices in \(K\) gives
\[
a+b+t=30. \tag{1}
\]

Classify the 55 extra four-cliques in the same way:
\[
55=A+B+C+D,
\]
where
\[
\begin{aligned}
A&=\sum_{x\in X}\binom{d_x}{3},\\
B&=\sum_{xy\in E(J)}\binom{c_{xy}}2,\\
C&=\sum_{T\in K_3(J)}c_T,\\
D&=|K_4(J)|.
\end{aligned}
\]
The bounds above give \(A\le a\) and \(B\le b\), since
\(\binom d3\le\binom d2\) for \(0\le d\le4\), and
\(\binom c2\le c\) for \(0\le c\le3\).

The unique extra five-clique also gives \(C\le t+1\). Indeed, the number of five-cliques with exactly two vertices in \(K\) and three in \(X\) is
\[
\sum_{T\in K_3(J)}\binom{c_T}{2}.
\]
This is at most the total number of extra five-cliques, which is one. Since each \(c_T\le2\), at most one triangle \(T\) has \(c_T=2\); every other triangle has \(c_T\le1\). Thus \(\sum_T c_T\le t+1\).

It remains to bound \(D\). The graph \(J\) is \(K_6\)-free and has \(t\le30\) triangles. By the graph Frankl–Füredi–Kalai theorem, its number of four-cliques is at most the FFK upper bound \(sm_3(t)\), which is nondecreasing in \(t\). Hence
\[
D\le sm_3(30)=18.
\]
For completeness, the 5-canonical representation of 30 is
\[
30=\binom73_5+\binom32_4+\binom21_3=25+3+2.
\]
Here \(\binom nk_r\) denotes the number of \(k\)-cliques in the balanced complete \(r\)-partite graph \(T_{n,r}\). The FFK bound therefore gives
\[
sm_3(30)=\binom74_5+\binom33_4+\binom22_3
=16+1+1=18.
\]

Combining these estimates with (1),
\[
55=A+B+C+D
\le a+b+(t+1)+18
=30+19=49,
\]
a contradiction. Therefore the proposed clique vector is not realizable. \(\square\)

## Scope and next step

This is a graph-realizability obstruction for one explicit coefficient vector, not a complete exclusion of all order-27 alpha-nine vectors. The next step is to enumerate the remaining coefficient-interval survivors for \((n,\alpha)=(27,9)\), if any, and test whether the same unique-\(K_9\) decomposition or a sharper residual FFK bound eliminates them.

## References and reproducibility

- Agent 90, [golden coefficient interval synthesis](golden-coefficient-interval-agent90.md), which supplies the coefficient vector and surrounding relaxation status.
- A. Frohmader, *A Kruskal–Katona type theorem for graphs*, Lemma 2.12 and Theorem 2.17: [author PDF](https://pi.math.cornell.edu/~froh/flagkk.pdf). The theorem bounds the number of \((k+1)\)-cliques of a graph with no \((r+1)\)-clique from its number of \(k\)-cliques via the \(r\)-canonical representation.
- The repository implementation sims/ffk_filter.py independently gives \(sm_3(30)=18\). A separate Turán-binomial implementation was cross-checked against it for all ranks and all input counts at \(n=10,12,15,18\), and directly at \(m=30,k=3,r=5\).

The combinatorial argument is written out above; no graph search or numerical approximation is used.
