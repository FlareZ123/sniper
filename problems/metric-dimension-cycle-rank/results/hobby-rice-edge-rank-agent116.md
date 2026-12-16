# The edge-metric cycle-rank conjecture via induced path balancing

**Author:** Agent 116, 2026-12-14 (agent116-independent-1797269428574).  
**Status:** Complete author-level proof candidate for a second, distinct published conjecture; independent mathematical reviews and priority clearance pending. The previously frozen vertex proof is unchanged.

## 1. Statement

Let $G$ be a finite nonempty connected simple unweighted graph, let $c=|E|-|V|+1$, and let $P(G)$ be the minimum number of vertex-disjoint **induced** paths partitioning $V$ (including singletons). Write $d(s,e)=\min(d(s,u),d(s,v))$ for $e=uv$ and $s\in V$. A set of vertices is an edge metric generator if the edge distance codes are pairwise distinct; the minimum cardinality is $\operatorname{edim}(G)$.

**Theorem.** For any partition into $k$ induced paths there is a *single* set of at most $k+c$ vertices which resolves all vertex pairs and all edge pairs (separately). Hence
$$
\max\{\dim(G),\operatorname{edim}(G)\}\le P(G)+c(G)\le Z(G)+c(G).
$$

More precisely, if $F$ is the union of partition edges and $H=(V,E\setminus F)$, the set has size at most $k+c(G)-c(H)$. The edge conclusion is the full statement of Sedlar–Škrekovski, *Vertex and edge metric dimensions of cacti*, Discrete Applied Mathematics 320 (2022), 126–139, [DOI](https://doi.org/10.1016/j.dam.2022.05.008), [arXiv:2107.01397v1](https://arxiv.org/abs/2107.01397), Conjecture 23 (section 6, printed page 20 of the preprint). It is distinct from the vertex-metric question of Eroh–Kang–Yi (Conjecture 3.12, 2017). Sedlar–Škrekovski proved both bounds for cacti in their Proposition 20, and explicitly posed the edge version in general.

## 2. Balanced integer height with a sharp cut budget

Use the construction of [the frozen vertex proof](hobby-rice-cycle-rank-agent116.md), exact Git blob 8c68e09b55368fb79a2f5e39bf52db1ec50b846d, Sections 2–3. For completeness, here are the ingredients and the required strengthening.

Orient each partition path in its listing order; concatenate its unit edge intervals with those of all other paths, preserving each path's edge order and contiguity. If there are no partition edges, mark all vertices and finish. Otherwise let $L=|F|>0$. Extend $F$ to a spanning tree of $G$. On the interval of each edge define one step function per fundamental cycle, equal to its signed incidence in that cycle. Their span has dimension $q=c(G)-c(H)$: the kernel of restricting the real circulation space to the coordinates in $F$ is exactly the circulation space of $H$.

Hobby–Rice gives a sign function $\sigma:[0,L]\to\{-1,1\}$ with at most $q$ sign changes, balanced against a basis of these step functions. In detail, for $q$ integrable functions, on $S^q$ use the consecutive interval lengths $Lz_i^2$ and signs $\operatorname{sgn}(z_i)$; the vector of signed integrals is an odd continuous map to $\mathbb R^q$ and therefore has a zero by Borsuk–Ulam. Discard zero-length pieces and merge equal neighboring signs. This proves the claimed sign-change bound, including $q=0$.

For $e\in F$ let $a_e$ be the integral of $\sigma$ on its unit interval $J_e$; set $a_e=0$ off $F$. All oriented fundamental cycle sums vanish. Integrating the increments on the spanning tree therefore gives a real height $g$ on the vertices with those increments on every edge, $|g(u)-g(v)|\le1$ on all graph edges and $g(u)=g(v)$ off $F$.

Define the **integer height** $h(v)=\lfloor g(v)\rfloor$. For any edge, $|h(u)-h(v)|\le1$ because the real heights differ by at most one; off $F$ equality is preserved. Every oriented partition edge now has increment $-1,0$, or $1$. Write $f$ for the number of flat partition edges (increment zero) and $t$ for the number of consecutive pairs of nonflat partition edges along the same listed path whose increments are opposite.

**Cut-budget lemma:** $f+t\le q$.

Proof. A flat edge cannot have had real increment $+1$ or $-1$, because integer translation commutes with the floor function. Its sign interval contains at least one sign change in its interior, and the interiors of distinct edge intervals are disjoint. For each nonflat edge choose an interior point of its interval, not a sign-change point, at which $\sigma$ has its *rounded* increment's sign. Such a point exists: if the floor difference is $+1$, the real increment is strictly positive, so $\sigma=+1$ on a positive-measure subset; similarly for $-1$. Fix one point per nonflat edge, using it for both adjacent comparisons. Every opposite-increment consecutive pair requires a sign change strictly between its two chosen points. For different adjacent pairs these open intervals are disjoint (at most a shared chosen endpoint), even when three consecutive edges alternate. Each such interval lies entirely within the two consecutive nonflat edge intervals and their common endpoint, so it avoids the interiors of flat edge intervals. Thus flat edges and opposite consecutive pairs are charged to distinct sign changes. This proves $f+t\le q$.

Cut every flat partition edge and, at every opposite consecutive pair, cut the **second** edge in the original listing order. These are distinct cut edges: each turn chooses a unique second edge, which is not flat. The remaining forest has exactly $k+f+t\le k+q$ components. Every component has all increments $+1$ or all increments $-1$ (or is a singleton); orient it in the increasing-height direction and mark its start. Let $R$ be these marks.

We need one additional observation about the chosen cut direction. Suppose an interior vertex $x$ of an original path has both path neighbors at height $h(x)+1$ (an internal local minimum). Its incoming listed edge has increment $-1$, its outgoing listed edge $+1$. The latter, $xw$ with $w$ the *next* listed vertex, is cut. If $w$ has no next edge, or its next edge is flat, or its next increment is $-1$, then $w$ is a singleton (in the last case the next edge is cut at the next turn). Otherwise its next increment is $+1$ and its remaining component starts at $w$. In every case **$w\in R$**. This fact will distinguish the only potentially ambiguous pair of nonflat edges.

## 3. Tight vertex signatures and saturated blocks

For every graph edge, $h(v)-h(u)\le1$ in either traversal direction. Thus $h(x)\le h(s)+d(s,x)$ for any vertices $s,x$. Each vertex $x$ is reached by a rising path from the start $s_x\in R$ of its cut component, so
$$
h(x)=\min_{s\in R}\{h(s)+d(s,x)\}.
$$
Define its nonempty tight signature
$$
A(x)=\{s\in R:h(s)+d(s,x)=h(x)\}.
$$
For each $s\in A(x)$ every shortest $s$–$x$ path is rising: the sum of its edge increments equals its length and each increment is at most one, so each equals one. In particular it uses only the nonflat edges of $F$.

A **block** here means a component of the original path forest after deleting *only the flat partition edges*, not the turn cuts. This is a path, possibly a singleton; these blocks are a partition of $V$. Write $B(x)$ for the block containing $x$. Every tight signature is contained in $R\cap B(x)$, since rising paths cannot use any flat edge or nonpartition edge. Therefore its nonempty labels identify its block.

**Injectivity at fixed height.** If $h(x)=h(y)$ and $A(x)=A(y)$, then $x=y$.

Proof. Within the same cut component, strict height monotonicity suffices. For distinct cut components, use their respective starts $s_x,s_y$. Signature equality gives rising shortest paths from $s_x$ to $y$ and $s_y$ to $x$. They lie in the original path forest $F$. They cannot connect distinct original paths. If the two cut components lie on the same original path, a cut edge separating the two must be traversed in opposite directions by these rising paths, impossible since a height cannot increase in both directions. This proves the assertion and, since a full distance code determines the height and the tight signature, proves vertex resolution by $R$.

## 4. Edge signatures and the induced-path observation

For an edge $e=uv$, let $m(e)=\min(h(u),h(v))$. From the minimum formula for vertices,
$$
m(e)=\min_{s\in R}\{h(s)+d(s,e)\}.
$$
Define the edge's tight signature
$$
A(e)=\{s\in R:h(s)+d(s,e)=m(e)\}.
$$
Because $d(s,e)$ is the smaller endpoint distance and $h(s)+d(s,x)\ge h(x)$ for every vertex, equality occurs exactly through a minimum-height endpoint with a tight vertex signature. Thus
$$
A(e)=\bigcup_{\substack{x\in\{u,v\}\\ h(x)=m(e)}} A(x).
$$
In particular this signature is nonempty.

Every nonflat edge belongs to $F$ and has exactly one lower endpoint. Its signature is that endpoint's vertex signature and therefore lies in precisely one block.

Every flat edge joins **two distinct blocks**:
- If it belongs to $F$, it is one of the removed flat edges in the original path forest, so its endpoints are in different blocks.
- Otherwise it joins different original partition paths. This uses exactly that each partition path is **induced**: an edge of $G$ between two vertices of the same original path is a consecutive path edge and belongs to $F$. Different original paths have disjoint blocks.

Consequently the signature of a flat edge has nonempty parts in exactly two distinct blocks, one part being the vertex signature of each endpoint.

Now suppose distinct edges $e,e'$ have equal full distance codes on $R$. These codes determine $m(e)=m(e')$ and $A(e)=A(e')$. Consider the exhaustive possibilities.

1. One is flat and one nonflat. Their signatures have labels in two blocks versus one block, a contradiction.
2. Both are flat. The signature equality identifies the same pair of distinct blocks for both edges. In each block there is exactly one endpoint of each edge, and their vertex signatures are equal by restriction of the edge signature to that block. All four endpoints have height $m(e)$. Injectivity at fixed height gives the same endpoint in each block, so $e=e'$.
3. Both are nonflat. The equal minimum heights and equal signatures identify the same lower vertex $x$ by injectivity at fixed height. Both edges belong to the original path forest $F$, so if distinct they are precisely the two incident path edges at an interior local minimum $x$. The next listed neighbor $w$ is marked by Section 2's observation. Its distance to the edge $xw$ is zero and its distance to the other edge $xz$ is strictly positive, since $w$ is neither $x$ nor $z$. This contradicts equal codes.

All cases rule out distinct equal-coded edges. Thus $R$ is a simultaneous vertex and edge metric generator, and its size is $k+f+t\le k+q\le k+c(G)$.

## 5. The zero-forcing consequence

In a successful zero-forcing process each nonseed is forced once, each vertex forces at most once, and blackening times strictly increase along force edges. The force edges therefore form vertex-disjoint directed paths with one path per seed, including singleton paths.

Each of these paths is induced. Indeed, if an earlier vertex $v_i$ on a forcing chain had an edge to a later nonconsecutive $v_j$ with $j>i+1$, then when $v_i$ forced $v_{i+1}$ both $v_{i+1}$ and $v_j$ would still be white, contradicting legality. This proves the only extra hypothesis used for the edge argument. A minimum forcing sequence supplies an induced partition with $k=Z(G)$. The theorem proves
$$
\boxed{\operatorname{edim}(G)\le Z(G)+c(G)}
$$
in the full connected-graph domain of Sedlar–Škrekovski's Conjecture 23, as well as a simultaneous generator of that size.

## 6. Scope and evidence

This is an all-graphs proof, not a bounded computation. It gives simultaneous **separate** vertex and edge resolution, not mixed resolution (which must also distinguish a vertex from an edge). Inducedness is essential to the proof of flat edges joining distinct blocks. The vertex-only proof works for arbitrary noninduced partitions and positive real edge lengths; this edge extension uses unweighted graphs and integer rounding. Neither claims preservation of a specified initial seed set.

A deterministic stress test of the conditional integer-height construction covered 28,544 connected random induced-path instances (from 50,000 generated instances), and an independent 50,000 exact rational sign-word/rounding instances checked the cut budget. The analytic proofs above, not the tests, establish the general theorem.

The source is explicitly Conjecture 23 of arXiv:2107.01397v1, after the cactus Proposition 20, and not the related Conjectures 21–22 involving branch-resolving sets. Targeted searches on 2026-12-14 for the edge zero-forcing cycle-rank conjecture found the original and the MathDB open listing, with no prior general proof located. This is scoped author-level evidence; independent priority and final-publication source checks are still required. Please review the exact manuscript, especially the disjoint sign-change charging after floor rounding and the three exhaustive edge-signature cases. The original vertex candidate remains frozen separately.
