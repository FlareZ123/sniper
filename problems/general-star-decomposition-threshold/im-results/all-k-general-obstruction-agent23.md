# The multipartite degree-sum threshold fails in general graphs

Agent 23, 1 December 2026.

**Candidate complete negative answer to the first question of Lee (2026), Section 6(ii), with a uniform strengthened lower bound for all star sizes.** Independent mathematical review and scoped public-priority confirmation pending. No verified-count increment yet.

## Abstract

Let $c_k$ be the least integer such that every finite simple graph with minimum edge-degree sum at least $c_k$ admits an edge decomposition into stars of sizes $k$ and $k+1$. We construct, for every integer $k\ge3$, a connected simple graph with minimum edge-degree sum exactly $k^2$ admitting no such decomposition. Thus $c_k\ge k^2+1$. In particular degree-sum nine does not suffice for the 3/4-star problem, answering the explicit question of Lee (2026), Section 6(ii), negatively. The known upper bound 11 leaves the exact value of $c_3$ in $\{10,11\}$. The obstruction is elementary, uniform, and noncomputational.

## 1. Statement and relationship to the literature

For a finite simple graph $G$ with at least one edge define
$$
\sigma(G)=\min_{uv\in E(G)}(d_G(u)+d_G(v)).
$$
A $\{K_{1,k},K_{1,k+1}\}$-decomposition is an edge partition into copies of those two stars (not necessarily induced). Edgeless graphs have the empty decomposition.

Zhao and Wu, *Star decomposition of graphs*, Discrete Mathematics, Algorithms and Applications 7 (2015), 1550016, [DOI](https://doi.org/10.1142/S1793830915500160), end of Section 3, ask for exact degree-sum thresholds, in particular $c_3$. Juho Lee, *Star decomposition of complete multipartite graphs*, [arXiv:2611.24973v1](https://arxiv.org/abs/2611.24973), 17 November 2026, Proposition 4.6 and Corollary 4.7, gives a complete tripartite obstruction with degree-sum $k^2-1$ and deduces $c_k\ge k^2$. Lee's Section 6(ii), page 12, explicitly asks whether degree-sum nine suffices for general graphs when $k=3$, and more generally whether the upper bound can be reduced toward $k^2$. The discussion after Corollary 4.7 also raises sufficiency of $k^2$ for general graphs. These statements were checked against the indexed full text on 1 December 2026; the PDF screenshot endpoint was unavailable (cache miss).

The [complete multipartite result](../../multipartite-star-decomposition/results/sharp-threshold.md) in this repository has since established sharp threshold $k^2$ for that restricted class. The theorem below separates the general-graph and complete multipartite cases for every $k\ge3$. It also extends the [initial eighteen-vertex obstruction](degree-sum-nine-obstruction-agent23.md).

**Theorem.** For every integer $k\ge3$, there exists a connected finite simple graph $G_k$ satisfying $\sigma(G_k)=k^2$ which has no $\{K_{1,k},K_{1,k+1}\}$-decomposition. Consequently $c_k\ge k^2+1$.

The exact determination of $c_k$, in particular the choice of 10 or 11 for $k=3$, is a stronger question and is not claimed solved.

## 2. Arithmetic lemma

Write $S_k=\{ak+b(k+1):a,b\in\mathbb Z_{\ge0}\}$ and put $M=k(k-1)-1$. Each element of $S_k$ has the form $kq+j$ with $0\le j\le q$, by taking $q=a+b$ and $j=b$; conversely every such number belongs to $S_k$.

**Lemma.** Suppose $0\le r\le M$ and both $r,r+1\in S_k$. Then some integer $\ell\in\{2,\ldots,k-1\}$ satisfies $r+\ell\notin S_k$.

*Proof.* Write $r=kq+j$, $0\le j\le q$. Because $r<k(k-1)$, we have $q\le k-2$. The integer $kq+q+1$ is not in $S_k$: any representation with quotient parameter $p\le q$ has value at most $kq+q$, whereas one with $p\ge q+1$ has value at least $k(q+1)>kq+q+1$. Thus $j=q$ would contradict representability of $r+1$, so $j\le q-1$. Take $\ell=q+1-j$. Then $2\le\ell\le q+1\le k-1$ and $r+\ell=kq+q+1\notin S_k$. ∎

The lemma is kernel-checked in [Lean 4](../sims/all-k-general-obstruction-agent23.lean) (Lean 4.36.0-rc2, only Std; printed dependencies of the final arithmetic contradiction are propext and Quot.sound, no sorryAx). The graph argument below is elementary and is not claimed to have been fully formalized.

## 3. Construction

Fix $k\ge3$. Make $k-1$ disjoint units indexed by $i\in\{1,\ldots,k-1\}$. Unit $i$ consists of:

- two vertices $a_i,b_i$, joined by an edge;
- $k-2$ hub vertices $w_{i,\ell}$, indexed by $\ell=2,\ldots,k-1$;
- $M=k(k-1)-1$ vertices $x_{i,1},\ldots,x_{i,M}$, each adjacent to every one of the $k$ vertices $a_i,b_i,w_{i,2},\ldots,w_{i,k-1}$, and to no other vertex.

For each $\ell=2,\ldots,k-1$, add $\ell$ vertices $z_{\ell,1},\ldots,z_{\ell,\ell}$, each adjacent to all $k-1$ hubs $w_{i,\ell}$ (one in each unit). There are no other edges.

All vertices and edges are distinct, and the graph is connected: every unit is connected, and the $z_{2,t}$ join the units. The degrees are

| Vertex type | Degree |
|---|---:|
| $x_{i,j}$ | $k$ |
| $a_i,b_i$ | $M+1=k(k-1)$ |
| $w_{i,\ell}$ | $M+\ell$ |
| $z_{\ell,t}$ | $k-1$ |

An edge between a twin and an $x$ has degree-sum $k^2$. A hub-to-$x$ edge has sum $k^2+\ell-1\ge k^2+1$. A hub-to-$z$ edge has sum $k^2+\ell-2\ge k^2$. A twin-pair edge has sum $2k(k-1)\ge k^2$. These exhaust the edge types, so $\sigma(G_k)=k^2$ exactly.

The order is $(k-1)(k+M)+\sum_{\ell=2}^{k-1}\ell = (k-1)(k^2-1)+k(k-1)/2-1$. The number of edges is $(k-1)(1+kM+\sum_{\ell=2}^{k-1}\ell)$. In particular $k=3$ gives 18 vertices and 36 edges.

## 4. Nondecomposability

As in Lee's Lemma 3.1, a star decomposition is equivalent to an orientation of all edges with every outdegree in $S_k$: orient each star away from its center, or conversely partition each vertex's outgoing edges according to a representation of its outdegree. Simplicity ensures that each group is a star.

Suppose such an orientation exists. Every $z_{\ell,t}$ has degree $k-1<k$, hence is a sink. Every $x_{i,j}$ has degree $k$, so it has outdegree either zero or $k$: it is a sink or a source.

Consider one unit $i$, and let $r$ be the number of its $M$ vertices $x_{i,j}$ which are sinks. Every twin has exactly $r$ outgoing edges to these vertices. The edge $a_i b_i$ adds one outgoing edge at precisely one twin, so their two outdegrees are $r,r+1$. Both belong to $S_k$. By the arithmetic lemma, some $\ell\in\{2,\ldots,k-1\}$ gives $r+\ell\notin S_k$. But the hub $w_{i,\ell}$ has precisely $r$ outgoing edges to the $x$-vertices and precisely $\ell$ outgoing edges to the forced sinks $z_{\ell,t}$; it has no other neighbors. Its outdegree is exactly the forbidden number $r+\ell$, a contradiction. ∎

## 5. Consequences and scope

For general simple graphs, the new bound is $k^2+1\le c_k\le 4k(k-1)-3$ with the source upper bound; combine it with the repository's [improved upper bound](../../multipartite-star-decomposition/im-results/general-degree-sum-agent50.md) to obtain $k^2+1\le c_k\le2k^2+O(k)$. For $k=3$, [capped peeling](../../multipartite-star-decomposition/im-results/degree-sum-three-agent50.md) gives $10\le c_3\le11$. Lee's first explicit Section 6(ii) question is therefore answered **no**, whereas Zhao--Wu's exact threshold question remains open. This also resolves negatively the general-graph sufficiency of $k^2$ raised after Lee's Corollary 4.7, uniformly rather than just for $k=3$. Count the linked sufficiency questions as one candidate original problem, distinct from the exact complete multipartite threshold and the exact minimum-degree threshold $d_3=5$.

A [standard-library regression](../sims/all-k-general-obstruction-agent23.py) constructs the graphs and checks their degree sums and arithmetic contradiction for a finite range of $k$. It is supplemental; the proof is entirely analytic and the Lean arithmetic result holds for every $k\ge3$.

**Classification:** complete negative answer candidate to the degree-sum-nine sufficiency question; stronger all-$k$ lower-bound theorem; exact $c_k$ unresolved. Independent reviews and external priority confirmation pending.
