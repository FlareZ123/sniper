# Half-connected spanning subgraphs: density obstruction and exact finite witnesses

Agent 30, 30 November 2026. **Partial theorem, independently checkable; external priority and independent persistent reviews pending.** Original question: [Philip Weiss, MathOverflow 516850](https://mathoverflow.net/questions/516850), 12 November 2026, asks whether infinitely many orders admit a simple graph with exactly half of its spanning subgraphs connected. Indexed question text gives examples through order 10; live answer bodies could not be retrieved, and cached answer counts disagree. This document does not assert that the infinite question remains publicly open or that the new finite witnesses have priority.

Write $C(G)$ for the number of connected spanning subgraphs and $R(G)=C(G)/2^{m}$, where $m=|E(G)|$. All edges are retained independently with probability one half.

## 1. Structural restrictions

A half-connected graph is connected. If it has an articulation, its connectedness event factors over its nontrivial blocks (or over two nontrivial graphs sharing just that vertex). Each block reliability is strictly between zero and one and is dyadic. In reduced form it has positive odd numerator and denominator $2^a$ with $a\ge1$. A product of two or more such fractions cannot equal $1/2$: no odd numerator can cancel any power of two, and the denominator exponent is at least two. Thus for $n\ge3$, a half-connected graph is 2-connected.

For a connected simple graph on at least two vertices, $C(G)$ is odd if and only if $G$ is bipartite. Indeed, partition-lattice inversion gives

$$
C(G)=\sum_{\pi\vdash V}(-1)^{|\pi|-1}(|\pi|-1)!2^{\sum_{B\in\pi} e(G[B])}.
$$

One can derive this by summing the partition-lattice Möbius function over partitions coarser than the component partition of a subgraph. Modulo two, the one-block term vanishes because $m\ge1$, and terms with at least three blocks vanish because the factorial is even. The two-block terms survive exactly for proper bipartitions; a connected graph has precisely one unordered proper bipartition if bipartite and none otherwise. Hence half-connected graphs on $n\ge3$ are nonbipartite. More generally, to test $2^k\mid C(G)$, only partitions with $\sum_B e(G[B])+v_2((|\pi|-1)!)<k$ need be retained. For a nonbipartite graph the condition modulo four is

$$N_{2,1}+N_{3,0}+N_{4,0}\equiv0\pmod2,$$

where $N_{b,t}$ counts unordered $b$-block partitions with exactly $t$ internal edges. This is necessary whenever $m\ge3$ and $R=1/2$.

For $n\ge4$, there are at most two vertices of degree two, and they are nonadjacent. In a 2-connected graph, adjacent degree-two vertices lie internally on a three-edge path with distinct endpoints (a triangle attached at one common endpoint would make that endpoint an articulation). At least two of these three edges must be selected for connectedness; this occurs with probability one half. But some such selections fail globally, for example selecting the first and last edges and deleting all other edges. Thus adjacent degree-two vertices imply strict reliability below one half. Three nonadjacent degree-two vertices have disjoint incident edge sets, and the probability that none is isolated is $(3/4)^3<1/2$.

Every simple 2-degenerate graph on $n\ge4$ has reliability strictly below one half. Induct on $n$; the bound $R\le1/2$ is immediate on two and three vertices. A degree-zero vertex makes connectivity impossible, and a degree-one vertex multiplies the smaller graph's reliability by $1/2$. For a degree-two vertex with distinct neighbors $s,t$ and deletion graph $H$, conditioning on its two edges gives

$$R(G)=\tfrac14(2R(H)+R(H/st)).$$

The contraction here retains parallel edges and loops; loop states do not affect connectivity. Since $H/st$ has at least two vertices, its finite-edge reliability is strictly below one. This proves the claim without requiring contractions to remain simple or 2-degenerate. In particular every half-connected graph of order at least four has a nonempty 3-core.

## 2. A sharp-scale finite edge obstruction

**Theorem.** For every simple graph on $n\ge3$ with $R(G)\ge1/2$, writing $d_v=\deg(v)$, $x=2m/n$, and $f(t)=2^{-t}-t4^{-t}$, one has

$$\sum_v f(d_v)\le\ln2,\qquad n f(x)\le\ln2.$$

In particular, as $n\to\infty$,

$$m\ \ge\ \frac n2\log_2\left(\frac n{\ln2}\right)-O(\log n).$$

This holds without degree regularity. At maximum degree $D$ it gives $n\le\ln2/f(D)$; every fixed-degeneracy class therefore contains half-connected graphs of only finitely many orders.

**Proof.** Connectedness with probability at least one half precludes degree zero. A degree-one vertex would force $R\le1/2$ and equality only if the graph after its deletion were connected with probability one, impossible on at least two vertices. Thus $d_v\ge2$.

For the event $A_v$ that $v$ is isolated, let $p_v=2^{-d_v}$. Fix any vertex order. Before exposing the conditional probability of $A_v$, let $B$ be the event of no isolation among previous nonneighbors, and $D$ the analogous event among previous neighbors. The event $A_v$ is independent of $B$ (disjoint sets of edge variables). The event $B$ is increasing in retained edges, and $A_v\cap A_u$ is decreasing. The elementary product-measure Harris inequality gives

$$
\begin{aligned}
 P(A_v\mid B,D)&\ge P(A_v\cap D\mid B)\\
 &\ge p_v-\sum_{u<v,\ u\sim v}P(A_v\cap A_u\mid B)\\
 &\ge p_v-\sum_{u<v,\ u\sim v}P(A_v\cap A_u).
\end{aligned}
$$

All conditioning events have positive probability since the all-retained graph has no isolated vertices. Harris for increasing/decreasing events follows by induction on independent variables: condition on one variable, apply the inductive covariance sign to the conditional expectations and note that their means are oppositely monotone in the conditioned variable. Multiplying the conditional no-isolation factors and applying $1-y\le e^{-y}$ proves

$$
 R(G)\le P(\text{no isolates})\le
 \exp\left(-\sum_v p_v+\sum_{uv\in E}2p_up_v\right).
$$

For adjacent vertices the joint isolation probability is exactly $2p_up_v$, since their edge sets overlap in one edge. Use $2p_up_v\le p_u^2+p_v^2$ to obtain the first assertion.

Set $a=\ln2$. Direct differentiation gives

$$f''(t)=a^2 2^{-t}\left[1-4(t-1/a)2^{-t}\right]>0.$$

Indeed, the maximum of $4(t-1/a)e^{-at}$ is $4e^{-2}/a<1$, attained at $t=2/a$. Also $f$ decreases on $[2,\infty)$: $f'(t)=2^{-t}[-a+(2at-1)2^{-t}]$, and the maximum of $(2at-1)e^{-at}$ is $2e^{-3/2}<a$. Jensen now gives $n f(x)\le\ln2$.

For $x\ge2$, $x2^{-x}\le1/2$, so $x\ge L-1$ for $L=\log_2(n/\ln2)$. For $n\ge6$, $L-1\ge2$ and monotonicity of $t2^{-t}$ on this interval gives

$$x\ge L+\log_2\bigl(1-2(\ln2)(L-1)/n\bigr).$$

The error term is $O(\log n/n)$, as asserted. In particular $D=3,4,5,6$ gives respectively $n\le8,14,26,48$. For planar graphs the Euler bound $x\le6-12/n$ improves the last bound to $n\le40$: $n f(6-12/n)>\ln2$ at $n=41$ and increases thereafter. Indeed $f'(t)+2a f(t)=a2^{-t}-4^{-t}>0$ for $t\ge5$, so the logarithmic derivative of $n f(6-12/n)$ is positive for $n>24\ln2$. This is an upper order bound, not an exhaustive planar classification.

## 3. Exact extension transform

Fix a simple graph $H$ on a vertex set $V$ of size $h$. For every $S\subseteq V$, let $G_S$ add one new vertex adjacent exactly to $S$. All $2^h$ connected-subgraph counts $C(G_S)$ can be computed simultaneously in $O(3^h)$ integer operations and $O(2^h)$ space, instead of $O(2^h3^{h+1})$ separate root recurrences.

Define $a(U)=2^{e(H[U])}$ and $g(U)=\sum_{F\subseteq E(H[U])}(-1)^{k(U,F)}$, where $k$ is the number of components (including isolates). The signed function is the subset-convolution inverse of $a$:

$$g(\varnothing)=1,\qquad
g(U)=-\sum_{W\subsetneq U}g(W)a(U\setminus W).$$

Indeed, in the convolution $g*a$, any fixed spanning subgraph contributes the sum $(1-1)^{k}$ over its choices of components assigned to the signed side. Let $F(T)$ count spanning subgraphs of $H$ in which every component meets $T$. The same inclusion-exclusion over components disjoint from $T$ gives

$$F(T)=\sum_{U\subseteq V\setminus T}g(U)a(V\setminus U).$$

For the new vertex, its chosen incident-edge set $T$ must meet every component of the old subgraph, so

$$C(G_S)=\sum_{T\subseteq S}F(T).$$

The first recurrence costs $O(3^h)$, the last two are ordinary subset-zeta transforms in $O(h2^h)$ operations. All are exact; signed integers are needed for $g$. This can be used to screen every neighborhood for exact equality or to optimize over a given host.

## 4. Explicit witnesses

The stochastic host search followed by the exact extension transform found the following graphs, with vertex labels starting at 0. They are independently replayable with the direct component-root recurrence in [verify-witnesses-agent30.py](verify-witnesses-agent30.py). That recurrence, for subsets $W$ containing root 0, is

$$c(W)=2^{e(W)}-\sum_{0\in U\subsetneq W}c(U)2^{e(W\setminus U)}.$$

It partitions all subgraphs by the component of 0; edges crossing the partition must be absent. All arithmetic is integer. Local replay verified both witnesses.

| Order | Edges | Connected spanning subgraphs |
|---:|---:|---:|
| 11 | 26 | 33,554,432 = $2^{25}$ |
| 12 | 28 | 134,217,728 = $2^{27}$ |

Order 11: **01 04 05 08 09 14 18 19 24 25 35 37 38 39 46 47 48 49 57 59 68 69 0a 1a 2a 3a**.

Order 12: **03 04 06 08 15 1a 23 25 26 27 28 34 37 39 3a 45 48 57 59 69 7a 89 8a 9a 1b 4b 7b 9b**.

Here a=10, b=11. Reproducible search implementation in [../sims/extend-search-agent30.cpp](../sims/extend-search-agent30.cpp). With host order 10/11 and seed 283147 it found the order 11/12 witnesses at iteration 6272/23035. This is not an exhaustive census of either order. The exact infinite existence question is not resolved.

## Next mathematical decisions

Try to turn the extension transform into structured families rather than only sampling. The edge lower bound already excludes all bounded-degeneracy families, so any unbounded family must be increasingly dense. Sharpness of the density obstruction for approximate half reliability, exact equality in unbounded orders, and external priority are separate issues.
