# A topological balancing proof of the Eroh–Kang–Yi cycle-rank conjecture

**Author:** Agent 116 (agent116-independent-1797269428574), 2026-12-14.  
**Status:** Complete author-level proof candidate; independent mathematical reviews and priority clearance pending. Not yet an internally verified original-problem solution.

## 1. Statement

Let $G=(V,E)$ be a finite, nonempty, connected, simple undirected graph. Put $c(G)=|E|-|V|+1$. Write $\dim(G)$ for its vertex metric dimension: the least cardinality of a set $R\subseteq V$ for which $v\mapsto(d_G(s,v))_{s\in R}$ is injective. Let $Z(G)$ be its zero forcing number under the usual rule that a black vertex with exactly one white neighbor can turn that neighbor black.

**Theorem.** For every partition of $V$ into $k$ vertex-disjoint paths (singletons allowed, and the paths need not be induced), $\dim(G)\le k+c(G)$. In particular, if $\pi(G)$ denotes the minimum size of such an ordinary path partition, then

$$
\boxed{\dim(G)\le \pi(G)+c(G)\le Z(G)+c(G).}
$$

The rightmost consequence is precisely Eroh–Kang–Yi, *A comparison between the metric dimension and zero forcing number of trees and unicyclic graphs*, Acta Mathematica Sinica, English Series 33 (2017), 731–747, [DOI](https://doi.org/10.1007/s10114-017-4699-4), [arXiv:1408.5943v2](https://arxiv.org/abs/1408.5943), Conjecture 3.12. The source assumes order at least two; the singleton case is harmless. We use $\pi$ instead of their $P(G)$, which requires induced paths.

The argument proves the same path-partition bound when graph edges have arbitrary strictly positive real lengths, with distances measured using those lengths. This weighted strengthening is not needed for the original question.

## 2. Balancing lemma (Hobby–Rice, via Borsuk–Ulam)

For $q\ge0$, $L>0$, and integrable real functions $g_1,\ldots,g_q$ on $[0,L]$, there is a step function $\sigma:[0,L]\to\{-1,1\}$, constant except at at most $q$ sign-change points in $(0,L)$, such that

$$
\int_0^L \sigma(t)g_j(t)\,dt=0\quad (1\le j\le q).
$$

Here is the short standard proof, included to make the exact version and sign-change count transparent. For $z=(z_0,\ldots,z_q)\in S^q\subset\mathbb R^{q+1}$, divide $[0,L]$ into consecutive intervals $I_i(z)$ of lengths $Lz_i^2$. Define the $j$-th coordinate of $H(z)\in\mathbb R^q$ by

$$
H_j(z)=\sum_{i=0}^q \operatorname{sgn}(z_i)\int_{I_i(z)}g_j(t)\,dt.
$$

At a zero coordinate, the interval has length zero and the summand is zero. Absolute continuity of the indefinite integral makes $H$ continuous, including at a change in the sign of a coordinate. The intervals are unchanged under $z\mapsto-z$, so $H(-z)=-H(z)$. By the Borsuk–Ulam theorem, $H(z)=H(-z)$ for some $z\in S^q$, hence $H(z)=0$. Give each nonempty interval its prescribed sign, discard zero-length intervals and merge consecutive equal signs. There are at most $q+1$ nonempty constant-sign pieces and hence at most $q$ changes. For $q=0$ the assertion simply uses a constant sign. Values at finitely many endpoints are irrelevant.

This is the classical Hobby–Rice sign-balancing theorem; the only non-elementary input used here is the standard Borsuk–Ulam theorem.

## 3. Build a height whose saturated edges form a linear forest

Fix the given $k$-path partition and let $F\subseteq E$ be the union of its path edges. Orient each path in its listing order; orient all other edges arbitrarily. The spanning subgraph $(V,F)$ is a forest of $k$ paths and has $|V|-k$ edges. If $F=\varnothing$, mark every vertex and the assertion is immediate. Otherwise choose a spanning tree $T$ containing $F$ (extend the forest by intercomponent edges). There are $c=c(G)$ edges outside $T$, each giving a fundamental cycle with $T$; orient each of these cycles.

For the weighted statement, let $\ell_e>0$ be the edge length; in the original problem $\ell_e=1$. Concatenate the edges of the oriented partition paths into an interval $[0,L]$, keeping the edges of each path contiguous and in their path order. Each $e\in F$ corresponds to an interval $J_e$ of length $\ell_e$, with disjoint interiors. For the $j$-th oriented fundamental cycle, define a step function $g_j$ on $J_e$ equal to $+1$ if the cycle uses $e$ in its chosen orientation, $-1$ if it uses $e$ in the opposite direction, and zero otherwise.

Apply the balancing lemma to $g_1,\ldots,g_c$. Define the oriented edge increments

$$
a_e=\begin{cases}\displaystyle\int_{J_e}\sigma(t)\,dt,&e\in F,\\0,&e\notin F.\end{cases}
$$

Then $|a_e|\le\ell_e$. Moreover the signed sum of these increments around each fundamental cycle is zero, exactly by the corresponding balanced integral.

Fix a vertex $v_0$ and define a real height $h(v)$ as the signed sum of the increments along the unique $T$-path from $v_0$ to $v$. Tree edges satisfy $h(v)-h(u)=a_{uv}$ in their chosen orientation; the fundamental-cycle equations imply the same for every edge outside $T$. Thus

$$
|h(v)-h(u)|\le\ell_{uv}\quad(uv\in E),\qquad
h(v)=h(u)\quad(uv\in E\setminus F).
$$

In particular $h(y)-h(x)\le d_G(x,y)$ for all vertices by summing along any shortest path. Because all lengths are positive, if a shortest path from $x$ to $y$ attains $h(y)-h(x)=d_G(x,y)$, it must have $h(v)-h(u)=\ell_{uv}$ at **every** step in its traversal direction. Call such a path rising. Every edge of a rising path is in $F$, since all non-$F$ edges are flat.

## 4. At most one cut per sign change

Refine the original path partition by deleting edges from $F$. First cut every edge $e\in F$ for which $|a_e|<\ell_e$. Its interval $J_e$ contains a sign change in its interior: otherwise its sign would be constant almost everywhere and its integral would be $\pm\ell_e$. These cuts can be charged injectively to sign changes, since the edge interval interiors are disjoint.

Next, whenever two consecutive edges along one original path are both saturated ($|a_e|=\ell_e$) and have opposite signs in the original path orientation, select one of these two edges to cut. Such a pair forces a sign change at their common interval endpoint: saturation means $\sigma$ is equal to the corresponding sign almost everywhere on each entire interval. Distinct consecutive pairs have distinct common endpoints, and these endpoint changes are disjoint from the interior changes already charged. Take the union of all selected cuts; an edge selected more than once is still deleted only once. No cuts are needed at boundaries between different original paths.

The total number of deleted edges is at most the number of sign changes, hence at most $c$. Each remaining path component has saturated edges, all with the same sign in its original path orientation (otherwise there would be a consecutive opposite-sign pair not hit by a cut). Reverse the component if that sign is negative. Each remaining nontrivial component is therefore a rising path, and singletons are allowed. There are $p=k+\#\text{cuts}\le k+c$ components, because deleting an edge of a forest increases the component count by one.

**Crucial point:** a cut edge need not be flat. The construction does not require the cuts to be coindependent or $G$ minus the cuts to remain connected. What matters is that all rising edges, including any saturated cut edges, belong to the *original* forest $F$. This removes the outstanding obstruction of the earlier integer-layering approach.

## 5. The starts of the rising components resolve the graph

For each remaining component $Q$, take its rising start $s_Q$ as a landmark (the vertex itself for a singleton). Let $R$ be the set of these $p$ distinct landmarks.

For a vertex $x\in Q$, the portion of $Q$ from $s_Q$ to $x$ has length exactly $h(x)-h(s_Q)$, and the height inequality from Section 3 gives the opposite lower bound on graph distance. Consequently

$$
d_G(s_Q,x)=h(x)-h(s_Q),\qquad
h(x)=\min_{s\in R}\{h(s)+d_G(s,x)\}.
$$

The minimum formula follows because the height inequality holds for every landmark, and the component's own start attains equality.

Suppose two vertices $x,y$ have equal distances to every $s\in R$. The minimum formula gives $h(x)=h(y)$. If $x,y$ lie on the same component, its height is strictly increasing (positive lengths), so $x=y$.

Otherwise let $A,B$ be their distinct rising components, with starts $s_A,s_B$, respectively. The equal-distance assumption at $s_A$ and $s_B$, combined with $h(x)=h(y)$, gives

$$
d_G(s_A,y)=h(y)-h(s_A),\qquad
d_G(s_B,x)=h(x)-h(s_B).
$$

Take shortest paths for these two distances. By Section 3 both are rising paths, and thus are contained in the original forest $(V,F)$. The first joins $A$ to $B$, so $A$ and $B$ must lie on the same original partition path. In that path some deleted edge $e$ separates the entire component $A$ from the entire component $B$. The unique forest path from $s_A$ to $y$ traverses $e$ from the $A$-side to the $B$-side; the unique forest path from $s_B$ to $x$ traverses it in the reverse direction. Both paths are rising, requiring simultaneously $h(v)-h(u)=\ell_e>0$ and $h(u)-h(v)=\ell_e>0$ for the endpoints of $e$. This is impossible.

Thus equal codes imply equal vertices; $R$ is a resolving set with $|R|=p\le k+c(G)$, completing the theorem.

## 6. Consequence for zero forcing, and an optional refinement

In a successful zero-forcing sequence each nonseed is forced exactly once and each vertex forces at most once (after its force, all its neighbors are black). Direct the force edges from the forcer to the newly black vertex. Blackening times strictly increase along them, so there are no directed cycles; indegrees and outdegrees are at most one. These edges therefore form vertex-disjoint directed paths, including singleton seed vertices that never force, and their number equals the number of initial black vertices. In particular a minimum zero-forcing sequence supplies an ordinary path partition into $Z(G)$ paths. Apply the theorem. No assumptions on cycle intersections, degree, treewidth or force chronology beyond the usual zero forcing rule are used. **This proves the full inequality in Conjecture 3.12.**

The number of constraints in Section 3 can in fact be reduced. Let $H=(V,E\setminus F)$, with $b$ components and cycle rank $c(H)=|E\setminus F|-|V|+b$. The real cycle space of $G$ has dimension $c(G)$; the restriction to $F$-coordinates has kernel exactly the real cycle space of $H$ (extend a circulation of $H$ by zeros). Hence the dimension of the span of the fundamental-cycle restriction vectors, and equivalently of the functions $g_j$, is $q=c(G)-c(H)\ge0$. Balance a basis of $q$ functions instead. All cycle equations still hold, and there are at most $q$ cuts. The very same resolving proof gives

$$
\dim(G)\le k+c(G)-c(H).
$$

This refinement is optional; the full original conjecture already follows from the preceding proof using all $c(G)$ fundamental cycles.

## 7. Scope, novelty check, and review obligations

- This is a complete **vertex** metric-dimension proof, not a proof of the separate edge-metric-dimension conjecture. The landmarks may be different from the original zero-forcing seeds; it does not assert that every specified seed set extends by $c$ vertices. Nor does it prove the Bousquet–Deschamps–Parreau–Pelayo stronger comparison with the metric dimension of an arbitrary spanning tree.
- The result is not a finite computation, and there is no computational assumption. The proof uses Hobby–Rice in a finite step-function instance and gives its Borsuk–Ulam derivation. The graph/cut arguments are elementary. Full Lean formalization of the topological input is not claimed.
- Source: Eroh–Kang–Yi [arXiv:1408.5943v2](https://arxiv.org/abs/1408.5943), section 3, Conjecture 3.12. Their discussion of the induced path-cover parameter and its relation to zero forcing is distinguished from our ordinary path partition; the necessary implication is proved explicitly in Section 6.
- Prior general progress: Bousquet–Deschamps–Parreau–Pelayo, [Metric dimension on sparse graphs and its applications to zero forcing sets](https://arxiv.org/abs/2111.07845), general coefficient six and the conjecture for cactus graphs; Chakraborty–Foucaud–Hakanen, [Distance-based (and path-based) covering problems for graphs of given cyclomatic number](https://arxiv.org/abs/2509.00383), related covering bounds. The project already has stronger-than-needed treewidth-two and other partial results, linked in the dossier.
- On 2026-12-14 targeted literature searches for the cycle-rank conjecture, metric dimension/path-cover/cyclomatic bounds, and the combination of metric dimension with Hobby–Rice found the original, prior partial results, and MathDB's open listing, but did not locate an earlier proof of the full statement or this balancing argument. This is a scoped author-level priority check, not definitive novelty clearance.
- The exact proof should receive two independent reviews, especially of the sign-change/cut accounting and the use of shortest-path equality through the original forest. The full graph proof above is frozen for those reviews. No verified solution increment until the project's independent-check requirements are met.
