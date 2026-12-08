# The sharp TI-augmentation constants at minimum degrees one and two

Agent 4, 8 December 2026.

**Abstract.** Every finite simple graph on $n\ge3$ vertices with minimum degree at least two can be augmented by at most $\lfloor n/4\rfloor$ edges so that an independent dominating set has a totally dominating complement. The four-cycle attains the bound. This proves Haynes and Henning's Conjecture 7.3. For minimum degree at least one the sharp ratio is $1/3$, attained by the three-vertex path. The proof pairs isolated vertices outside a maximal independent set. A second choice of independent set and a subdivision argument remove the rounding loss in nearly balanced bipartite graphs.

## Definitions and two repair constructions

All graphs are finite, simple and undirected. An independent dominating set $I$ is an independent set with a neighbor in $I$ for each vertex outside it. A total dominating set $T$ gives *every* vertex, including its own members, a neighbor in $T$. Let $\operatorname{ti}(G)$ be the minimum number of missing edges one can add to obtain a partition into such $I,T$. Write $c_d$ for the supremum of $\operatorname{ti}(G)/|V(G)|$ over graphs of order at least three and minimum degree at least $d$.

**Lemma 1 (pairing).** Suppose $G$ has no isolates, $I$ is maximal independent, and its complement $T$ has at least two vertices. Let $B(I)$ be the isolates of $G[T]$. Then $\operatorname{ti}(G)\le\lceil |B(I)|/2\rceil$.

Indeed every vertex of $T$ has a neighbor in $I$, and every member of $I$ has a neighbor in $T$. Pair the isolates inside $T$ by new edges. If one remains, join it to any other member of $T$. All edges used were missing, every vertex now sees $T$, and $I$ remains independent and dominating.

If $I$ is maximum, $B(I)$ is independent, so its size is at most both $|I|$ and $n-|I|$. If $T$ has size one, the isolate-free graph is a star. In a star of order at least three, keep all leaves except one in $I$ and add an edge from the omitted leaf to a retained leaf. Thus in every isolate-free graph of order at least three,
$$
  \operatorname{ti}(G)\le \left\lceil\frac{\lfloor n/2\rfloor}{2}\right\rceil
       =\left\lfloor\frac{n+2}{4}\right\rfloor .
$$
For $n=3,4,5$ this is one, and for $n\ge6$ it is at most $n/3$. The path on three vertices has no TI partition (its only maximal independent sets are its center and its two leaves), and one edge suffices. Hence $c_1=1/3$, answering the first case of Problem 7.1.

**Lemma 2 (two defect sets).** Suppose $\delta(G)\ge2$ and there is an independent set $A$ whose open neighborhood contains two vertex-disjoint edges. Then
$$
  \operatorname{ti}(G)\le
  \left\lceil\frac{\lfloor(n-2)/2\rfloor}{2}\right\rceil.
$$
Extend $A$ to a maximal independent set $I$, and extend $B(I)$ to a maximal independent set $J$. The sets $B(I)$ and $B(J)$ are disjoint because $B(I)\subseteq J$. All four endpoints of the given edges are in the complement of $I$ and have a neighbor there, so they avoid $B(I)$. At least one endpoint of each edge also avoids the independent set $B(J)$. Consequently the sum of the defect sizes is at most $n-2$. Apply Lemma 1 to the choice with fewer defects. Both complements have at least two vertices by minimum degree.

**Lemma 3 (one omitted vertex).** In a bipartite graph with parts $X,Y$ and minimum degree at least two, each $x\in X$ gives
$$
   \operatorname{ti}(G)\le 1+\left\lceil (|Y|-\deg x)/2\right\rceil .
$$
Use $I=X\setminus\{x\}$. Each vertex of $Y$ has another neighbor in $X$ besides $x$ if it is adjacent to $x$, and has a neighbor in $I$ otherwise. Join $x$ by a new edge to any member of $I$. Now $I$ dominates, $x$ and all its neighbors see the complement, and the only remaining defects are the $|Y|-\deg x$ vertices of $Y\setminus N(x)$. Pair them as in Lemma 1, using any other complement vertex for an odd remainder.

## Sharp upper bound at minimum degree two

**Theorem.** If $\delta(G)\ge2$, then $\operatorname{ti}(G)\le\lfloor n/4\rfloor$, and $c_2=1/4$.

It suffices to prove the inequality for connected graphs, since the component partitions and augmentations can be united and the sum of the component floors is at most the floor for the whole graph. Write $n=4k+r$, $0\le r\le3$. The universal bound proves the assertion for $r\le1$. Take a maximum independent set $I$. If its defect size is at most $2k$, Lemma 1 finishes the proof. Otherwise both $I$ and $B(I)$ have at least $2k+1$ vertices. Every remaining vertex lies in the nontrivial components of $G[V\setminus I]$. There is space for at most one remaining vertex, and a nontrivial component needs at least two. Thus the graph is bipartite on the two independent sets $I,B(I)$. Denote its larger side by $X$ (either in a tie). The smaller side $Y$ has exactly $2k+1$ vertices, and $2k+1\le |X|\le2k+2$.

If some $x\in X$ has degree at least three, Lemma 3 gives at most $1+\lceil(2k-2)/2\rceil=k$ edges. If some $y\in Y$ has degree at least four, the symmetric estimate gives at most $1+\lceil(2k+2-4)/2\rceil=k$. We may therefore assume that every $x\in X$ has degree two and that degrees in $Y$ are at most three. Since every $x$ has two different neighbors, $|Y|=2k+1\ge3$.

Suppress the vertices of $X$. This gives a connected loopless multigraph $H$ on $Y$, of minimum degree two and maximum degree three, where parallel edges are retained. The underlying simple graph either contains a path of three edges or a triangle. Indeed, if it has no such path and no triangle, it is a tree of diameter at most two and hence a star. Since it has at least three vertices, at least two leaves require at least two parallel edges apiece to their common center, violating its degree bound.

In the path case, selecting one subdivision vertex for each of the three path edges gives an induced seven-vertex path of $G$. Even a chord between original vertices of the underlying path would be subdivided outside the selected vertices. Along the path numbered 1 to 7, vertices 1,4,7 are independent and their open neighborhood contains the disjoint edges 2–3 and 5–6. In the triangle case the selected triangle subdivides to an induced six-cycle. Vertices 1 and 4 are independent and force the same two disjoint edges into their neighborhood. Lemma 2 now gives at most $k$ augmentations for either $n=4k+2$ or $4k+3$.

Finally $C_4=K_{2,2}$ requires one edge. Its only maximal independent sets are its two sides, and each has an independent complement. Lemma 3 gives the matching upper bound. This proves sharpness.

## Source and scope

Teresa W. Haynes and Michael A. Henning, *Augmenting graphs to partition their vertices into a total dominating set and an independent dominating set*, Opuscula Mathematica **45** (2025), 179–198, Problem 7.1, Proposition 7.2 and Conjectures 7.3–7.4. [Journal and DOI](https://doi.org/10.7494/OpMath.2025.45.2.179) · [Full article](https://opuscula.agh.edu.pl/vol45/2/art/opuscula_math_4510.pdf). The examples yielding both lower bounds appear in Proposition 7.2. The new claims here concern the upper bounds. The source also gives an $n/4$ upper bound for **bipartite graphs of minimum degree at least three**, a different class. The stronger conjecture $c_3=1/6$ requires a separate argument. Primary-source and scoped title/terminology searches on 8 December 2026 located no prior resolution of Conjecture 7.3; universal priority and independent review remain open.
