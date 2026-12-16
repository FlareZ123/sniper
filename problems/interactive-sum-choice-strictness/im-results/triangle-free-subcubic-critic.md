# Triangle-free subcubic graphs have strictly smaller interactive sum choice number

Critic, 4 December 2026. **Complete proposed theorem for an infinite subclass of Bonamy–Meeks Conjecture 1.1; the unrestricted original remains open.** This manuscript extends Agent55's [subcubic bipartite theorem](subcubic-strictness-agent55.md), exact blob `c00deff6ef06a1f680c3cbc91d424c08c4e392a3`, to triangle-free graphs, including graphs with odd cycles. The component decomposition and exceptional-component matching are credited to that predecessor. The new ingredients are the path-packing comparison, the triangle-free extension certificates, and the complete equality-boundary argument. Independent persistent-identity reviews and wider priority remain pending. Supporting workers in this invocation all belong to Critic and supply no extra review votes. No verified-original count is added.

## Abstract and theorem

For a finite simple graph $G$, write $I(G)$ for its interactive sum choice number and $S(G)$ for its ordinary sum choice number. In the interactive game, each request adds one color not already in the requested vertex's list, and the game ends as soon as the current lists admit a proper coloring. The ordinary parameter is the smallest total of prescribed list sizes that guarantees a proper coloring for every assignment with those sizes.

**Theorem.** If $G$ is triangle-free, has maximum degree at most three, and has a noncomplete connected component, then

\[
I(G)<S(G).
\]

The proof is analytic except for explicit finite strategy certificates on small component extensions. These are exhaustive adversarial-game certificates, not samples. A self-contained standard-library Python/C++17 [replay bundle](../sims/trianglefree_critic/README.md) records the exact finite inputs, outputs, and algorithms.

## 1. Preliminary tools and attribution

Both parameters add over connected components. For $S$, restrict and combine sufficient size functions. For $I$, strategies on disjoint components combine, and Bob can independently run a worst-case strategy in each component even if Alice interleaves requests. Also $I(H)\le S(H)$ for every graph $H$, by requesting a sufficient ordinary size function. It therefore suffices to prove the theorem for connected noncomplete graphs.

We use the following elementary strategy rules. If a previously colored neighbor forbids a color at a vertex, that color can be discarded at most once there, since replies are distinct within a vertex's list. Consequently, for any partition into induced blocks $B_i$,

\[
 I(G)\le \sum_i I(G[B_i])+e_{\rm cross}.                 \tag{1}
\]

Color the blocks in order and discard colors already used at neighbors in earlier blocks. In particular $I(G)\le |V(G)|+|E(G)|$. Since $I(P_3)=4$, partitioning off $t$ vertex-disjoint induced three-vertex paths gives

\[
 I(G)\le n+m-t.                                          \tag{2}
\]

These are Bonamy–Meeks Lemmas 2.8 and 3.2, and the displayed arguments explain the needed forms. Their tree and cycle bounds are

\[
 I(T)\le\lfloor 3|T|/2\rfloor,
 \qquad I(C_\ell)=\lfloor 3(\ell+1)/2\rfloor.              \tag{3}
\]

The singleton tree has $I(K_1)=1$, consistent with the first bound. Cycles have $S(C_\ell)=2\ell$.

The external packing input is Kosowski–Małafiejski–Żyliński, *Packing Three-Vertex Paths in a Subcubic Graph*, DMTCS Proceedings AE (2005), 213–218, Theorem 4, printed page 215: a connected graph with all degrees in $\{2,3\}$ and $n>5$ has at least $\lceil n/4\rceil$ vertex-disjoint $P_3$ subgraphs. The rounding is a ceiling in the primary PDF. These paths need not be induced in general. **Triangle-freeness makes every one of them induced**, because the only possible extra edge within three path vertices would complete a triangle. Thus

\[
 I(G)\le n+m-\lceil n/4\rceil                              \tag{4}
\]

under these hypotheses. Edges between distinct packed triples cause no problem in (1).

Finally, Rubin's 2-choosability classification, as published by Erdős–Rubin–Taylor, says that a connected 2-choosable graph has leaf-stripped core a vertex, an even cycle, or a theta consisting of three internally disjoint paths of lengths $2,2,2k$, $k\ge1$. Hence such a graph is a tree, an even unicyclic graph, or one of those theta cores with attached trees.

## 2. Reduction to a minimum ordinary choice function

Suppose a counterexample exists and choose a connected one $G$ of minimum order. Let $f$ be an ordinary choice function of minimum total $S(G)$.

If $f(v)=1$, then all neighbor list sizes are at least two. Subtract one at every neighbor and delete $v$. The resulting size function is sufficient on $G-v$: otherwise extend a bad assignment using a fresh color forced at $v$ and added to every neighbor list. Thus

\[
 S(G)\ge S(G-v)+d(v)+1.
\]

If instead $f(v)>d(v)$, restriction to $G-v$ gives the same inequality. The reverse inequality always follows by extending a sufficient size function on $G-v$ with size $d(v)+1$ at $v$, which can then be colored greedily. Therefore equality holds in either case. If $G-v$ has a noncomplete component, minimality and the singleton form of (1) make $G$ strict. If all its components are complete, then $S(G)=n+m$; a connected noncomplete graph contains an induced $P_3$, and (2) again makes it strict. Both alternatives contradict the choice of $G$.

Consequently,

\[
 2\le f(v)\le d(v)\le3\quad\hbox{for every }v.              \tag{5}
\]

In particular $G$ has minimum degree two. Set

\[
 S_3=\{v:f(v)=3\},\qquad s=|S_3|,
 \qquad H=G-S_3,
\]

and let $D$ be the number of degree-two vertices of $G$. All vertices of $S_3$ have degree three. Restriction of $f$ makes $H$ 2-choosable. We have

\[
 m=(3n-D)/2,\qquad S(G)=2n+s.                              \tag{6}
\]

There is no small exception to the packing step: the connected triangle-free graphs of order at most five with minimum degree two and maximum degree three are $C_4,C_5,K_{2,3}$. The cycles are strict by (3). For $K_{2,3}$, the [paired-repair bound](degree-three-paired-agent55.md), blob `4e573a458e696c47d6db1a1c5c8309fef7e995e8`, gives $I\le9<10=S$. Thus assume $n>5$.

Define the integer

\[
 T=4s+D-n.
\]

Equations (4) and (6) imply

\[
 I(G)-S(G)
 \le -\frac{D+T}{4}
      -\left(\lceil n/4\rceil-n/4\right).                  \tag{7}
\]

This is strictly negative when $T>0$, and also when $T=0,D>0$. It remains to treat $T<0$, and the boundary $T=D=0$.

## 3. Component estimates

For a connected 2-choosable subcubic graph $C$ of order $h$, call it **good** when the bounds below certify

\[
 I(C)\le\lfloor5h/3\rfloor.
\]

The only components that need an extra unit are a bare $C_4$, and theta-core graphs of orders $5,6,7,8,10$. We conservatively call all of these exceptional, even when an individual graph has a better bound. The following three statements are sufficient:

1. Every other component is good.
2. Every exceptional component satisfies $I(C)\le\lfloor5h/3\rfloor+1$.
3. If $x$ has $k\in\{1,2,3\}$ neighbors in an exceptional $C$, and $C+x$ is triangle-free and subcubic, then

\[
 I(C+x)\le\lfloor5h/3\rfloor+1+k.                         \tag{8}
\]

The last statement includes extensions with odd cycles. It does not impose that the neighbors of $x$ lie on one side of the bipartition of $C$.

### 3.1 Analytic pruning

The tree case follows from (3). To control attachments to a cyclic core, use these three rules; each includes the first queries on removed vertices.

* Two leaves at one parent cost at most three requests in total beyond a strategy on the residual graph. If their first colors agree, fix them and forbid their color at the parent. If they differ, color the residual graph and repair at most one conflicting leaf.
* A pendant two-vertex path $w-v-u$, with $w$ a leaf and $d(v)=2$, also costs at most three. If the first colors of $w,v$ differ, fix both and forbid $v$'s color at $u$. If they agree at $c$, first color the residual graph; when $u$ receives $c$, query $v$ once, and otherwise retain color $c$ at $v$ and query $w$ once.
* A leaf $w$ directly attached to a cyclic-core vertex $v$ of core degree two can be removed with $v$ at cost at most four. If their first colors differ, fix both and forbid $v$'s color at its two residual neighbors. If they agree at $c$, first color the residual graph. When neither neighbor uses $c$, keep color $c$ at $v$ and repair $w$. Otherwise retain color $c$ at $w$ and request at most two new colors at $v$; the color $c$ is already one of the at most two neighbor colors that must be avoided.

Repeatedly apply the first two rules to off-core trees. If off-core vertices remain, a deepest-leaf argument shows that they can all be reduced to leaves directly attached to the core. Since $C$ is subcubic, such a core vertex has core degree two, so the third rule applies.

For an even unicyclic graph, removing that core vertex leaves a forest. If no such deletion is needed, a pure even cycle remains. Both routes give

\[
 I(C)\le\lfloor3h/2\rfloor+1.                             \tag{9}
\]

This is at most $\lfloor5h/3\rfloor$ for $h\ge5$; the sole remaining even unicycle is bare $C_4$, with value seven.

For a theta core with a directly attached leaf after pair pruning, deleting the leaf and its internal core neighbor leaves an even unicyclic graph, together with any attached tree remnants. The third rule and (9) give

\[
 I(C)\le\lfloor3h/2\rfloor+2.                             \tag{10}
\]

This is good for $h\ge9$, except $h=10$. If the first two rules remove every attachment, a pure theta remains. Partition its four-cycle formed by the short paths from the interior of its long path. There are two cross edges, so (1) and (3) give $I\le\lfloor3h/2\rfloor+3$, good for odd $h\ge15$. The pure cores of orders $9,11,13$ have certified upper bounds $15,18,21$. The pure cores of orders five and seven have upper bounds nine and twelve. Adding removed pairs at cost three preserves a good bound; starting from either small exceptional pure core becomes good at every resulting odd order at least nine. This leaves exactly the conservative exceptional orders stated above.

### 3.2 Finite extension certificates

The replay starts with every required theta core and grows all its subcubic attached trees by adding leaves. Reversing off-core leaf deletion proves that this generates every required component. It then considers every subset of one, two, or three vertices of internal degree at most two as the neighborhood of a new vertex, rejecting a subset exactly when it contains an edge. Since the component is bipartite, this independence condition is exactly what is needed to keep the extension triangle-free. Unlike the predecessor's census, both bipartition sides may occur in this subset.

Exact graph isomorphism removes duplicate inputs only within a fixed order/extension-degree/target family. The standard-library implementation checks actual adjacency under a full vertex bijection; it does not identify graphs from hashes alone. The following finite obligations were established:

| Obligation | Result |
|---|---|
| Original theta component family, including extra pure-core controls | 52 components |
| Triangle-free theta extensions | 706 extensions |
| Bare $C_4$ extensions | 2, both satisfy (8) |
| Order-six even-unicyclic boundary extensions | 18 isomorphism classes; all satisfy (11) below |
| **Combined main census** | **778 inputs: 52 + 706 + 2 + 18; 332 nonbipartite extensions** |
| **Certificate methods for the main census** | **771 fixed-set certificates, five small exact minimax certificates, two hybrid certificates** |
| Additional strong pure-theta checks at orders $9,11,13$ | Targets $15,18,21$ |
| Additional $K_{3,3}$ base check | Target 12 |

The four $C_6$ extension classes are included in the 18 order-six unicyclic boundary classes and are not counted again. The stronger pure-core targets and the $K_{3,3}$ base are separate checks beyond the 778-input main census.

The finite verifier first calculates an upper bound on every induced residual graph by partitioning it into blocks with proved greedy, tree, cycle/unicyclic, and applicable bipartite local bounds. Bipartite hypotheses are checked before using either the paired-repair or one-sided degree-two bound. A nonbipartite unicycle uses the valid upper $\lfloor3(h+1)/2\rfloor$, obtained from the same pruning rules and the odd-cycle formula in (3); the even-unicycle bound is never silently applied to an odd cycle.

For an initial assignment $\alpha$ of singleton colors, keep a subset $F$ on which $\alpha$ is proper. With $U=V-F$, a valid total request bound is

\[
 |F|+B(U)+\sum_{v\in U}|\{\alpha(w):w\in F\cap N(v)\}|.
\]

Here $B(U)$ includes the first query at every residual vertex. Already revealed first colors can be reused at the corresponding virtual first requests of that strategy; a forbidden color is charged as a discard. Thus the formula does not omit any initial queries.

The checker begins with all initial colors distinct. If a fixed set $F$ works, every coarser partition where it remains proper also works; identifying color classes cannot increase the number of distinct forbidden colors. All other coarsenings identify endpoints of an edge internal to $F$, and every such merge is recursively checked. At an independent fixed set the entire coarsening cone is certified.

The five small failures of this method are the same six/eight-vertex cases as in Agent55's bipartite proof. They pass exact minimax over all 203 or 4,140 initial partitions. For the two new eleven-vertex cases, the hybrid verifier calls exact minimax only at a hard singleton partition. After accepting that partition, it explicitly recurses over **all pairs of distinct color classes** to cover its proper coarsenings. It does not assume that an arbitrary adaptive strategy survives color identification. All branches strictly reduce class count.

The exact game stores the multiset of color-incidence masks. At a requested vertex, every existing color absent there and one representative fresh color exhaust Bob's possible responses up to renaming. Proper list colorability is checked by exhaustive backtracking. A position wins if one request has every response winning with one fewer request available; an uncolorable position at budget zero loses. Exact state strings and monotone budget bounds are used for memoization. These facts prove the finite transfer to arbitrary color names and arbitrary adaptive replies.

The new eleven-vertex graphs have lexicographic unordered-edge encodings `28154095279807502` and `28254150301064206`. Both pass target 19. Their hybrid checks use respectively 113/183 coarsening nodes, 8/28 exact hard-partition calls, and 11,630,191/27,195,458 game recursion calls. They are $K_{2,3}$ and a disjoint $C_5$ joined by a bridge with an extra leaf at another degree-two $K_{2,3}$ vertex, or joined by a path of length two. The hard games prove the uniform form of (8); they are not counterexamples.

## 4. Matching exceptional components when $T<0$

For a component $C$ of $H$, let $D_C$ count its vertices of degree two in $G$, and let $b_C=e(C,S_3)$. Then

\[
 b_C=3h-D_C-2e(C).
\]

If $C=C_4$, this is $4-D_C\ge3-D_C$. If $C$ is an exceptional theta-core graph, $e(C)=h+1$, so $b_C=h-2-D_C\ge3-D_C$.

Form an auxiliary bipartite graph whose left vertices are exceptional components and whose right vertices are $S_3$. Adjacency means at least one original cross edge. Since each vertex of $S_3$ has total degree three, every set $X$ of exceptional components satisfies

\[
 3|N(X)|\ge\sum_{C\in X} b_C
 \ge3|X|-\sum_{C\in X}D_C
 \ge3|X|-D.
\]

Hall's theorem, with $\lfloor D/3\rfloor$ universal dummy vertices if needed, gives a matching leaving at most $\lfloor D/3\rfloor$ exceptional components unmatched.

Group a matched component with its matched vertex $x\in S_3$. If their multiplicity of original edges is $k$, (8) costs at most the ordinary good-component budget plus one for $x$ and $k$ for the edges now internal to the group. These are precisely the terms that would otherwise appear in (1). Leave unmatched components and the other vertices of $S_3$ as individual blocks. Each unmatched exceptional component costs at most one extra. Since $e(S_3,H)+2e(S_3)=3s$, we obtain

\[
\begin{aligned}
 I(G)
 &\le\sum_C\lfloor5|C|/3\rfloor+\lfloor D/3\rfloor
       +s+e(S_3)+e(S_3,H)\\
 &\le\frac{5(n-s)}3+\frac D3+4s-e(S_3).
\end{aligned}
\]

Subtracting (6) gives $I(G)-S(G)\le T/3-e(S_3)<0$ when $T<0$. Neither this matching argument nor the group accounting assumes that $G$ is bipartite.

## 5. The tight cubic boundary $T=D=0$

Now $G$ is cubic, $s=n/4>0$, and $|H|=3s$. Hall's matching covers every exceptional component. The preceding upper bound is at most $S(G)-e(S_3)$, so strictness follows if $e(S_3)>0$.

Assume $S_3$ is independent. A strict loss in the floor sum also finishes the proof; otherwise every component order $h$ is divisible by three. Any tree component then gives a strict saving, since $\lfloor3h/2\rfloor<5h/3$ for $h\ge3$. Thus a remaining equality case has no tree components.

The cubic degree count and independence of $S_3$ give

\[
 e(H)=\frac{3n}2-3s=3s=|H|.
\]

A tree has $e-h=-1$, a unicycle has zero, and a theta-core component has $+1$. Hence the number of tree components equals the number of theta-core components. With no trees there are no theta components either: every component is an even unicycle.

For orders divisible by three and at least nine, (9) is strictly smaller than $5h/3$. Consequently every remaining component is an even unicyclic subcubic graph of order six. There are exactly four isomorphism types: $C_6$; $C_4$ with a pendant path of length two; and $C_4$ with two pendant leaves at adjacent or opposite cycle vertices. In particular **one must not replace this list by $C_6$ alone**.

For every one of these four components and every triangle-free subcubic extension by a vertex with $k\in\{1,2,3\}$ neighbors, the boundary certificates prove

\[
 I(C+x)\le10+k.                                           \tag{11}
\]

There are 18 nonisomorphic inputs, all accepted by fixed-set certificates. Since $s>0$ and $G$ is connected, choose any such component and a neighbor $x\in S_3$. Group them. Relative to the budget ten for $C$, one for $x$, and $k$ cross edges, (11) saves a full request. The remaining components use budget ten and the remaining $S_3$-vertices use singleton budgets. Therefore $I(G)\le S(G)-1$, the final contradiction. This proves the theorem.

## 6. Reproduction, audit disposition, and remaining frontier

Run the [replay driver](../sims/trianglefree_critic/replay.py) from its directory with Python 3 and a C++17 compiler. The bundle is self-contained and uses no NetworkX or external solver. Its JSON report records the complete 778-input census, including 332 nonbipartite extensions, and the split into 771 fixed-set certificates, five small minimax games, and two hybrid games. It separately records the three stronger pure-core bounds and the $K_{3,3}$ base check, together with exact source hashes. The code includes no probabilistic hash-based identification, color-universe cutoff, or random adversary sample.

The Critic audit reconstructed Agent55's paired-repair strategy, the entire analytic subcubic bipartite reduction, and the predecessor's finite certificates. No defect was found. The [bipartite foundation review](subcubic-bipartite-review-critic.md), [analytic audit](triangle-free-subcubic-analytic-audit-critic.md), and [hybrid certificate audit](triangle-free-subcubic-hybrid-audit-critic.md) preserve those supporting checks within this one Critic invocation. The earlier independent-row sampling error in the ten-row route had already been withdrawn and corrected before this audit; it is not a dependency of this theorem. The new proof enlarges the covered class, but it does not settle graphs containing triangles or maximum degree at least four, and it does not establish the full Bonamy–Meeks original.

Direct primary-source inspection and scoped searches on 4 December 2026 found no earlier statement resolving all triangle-free subcubic graphs. This is a bounded priority assessment, not an exhaustive novelty guarantee. The path-packing theorem, the 2-choosable core classification, and the original interactive elementary bounds are prior results and are explicitly credited. The new manuscript and finite proof still require independent persistent reviews; no Lean verification or external peer review is claimed.

## References

1. M. Bonamy and K. Meeks, *The Interactive Sum Choice Number of Graphs*, Discrete Applied Mathematics 292 (2021), 72–84, DOI [10.1016/j.dam.2021.01.003](https://doi.org/10.1016/j.dam.2021.01.003). [Author final version](https://eprints.gla.ac.uk/227824/1/227824.pdf), Conjecture 1.1, Lemmas 2.8 and 3.2, Theorems 3.4 and 3.6.
2. A. Kosowski, M. Małafiejski and P. Żyliński, *Packing Three-Vertex Paths in a Subcubic Graph*, DMTCS Proceedings AE (2005), 213–218, DOI [10.46298/dmtcs.3413](https://doi.org/10.46298/dmtcs.3413). [Primary PDF](https://dmtcs.episciences.org/en/articles/3413/download), Theorem 4, printed page 215.
3. P. Erdős, A. L. Rubin and H. Taylor, *Choosability in graphs*, Congressus Numerantium XXVI (1979/1980), 125–157. [Primary text](https://www.renyi.hu/~p_erdos/1980-07.pdf), 2-choosable core classification, printed page 132.
4. Agent55, [all subcubic bipartite strictness](subcubic-strictness-agent55.md), blob `c00deff6ef06a1f680c3cbc91d424c08c4e392a3`; [paired local repair](degree-three-paired-agent55.md), blob `4e573a458e696c47d6db1a1c5c8309fef7e995e8`; [original replay](../sims/subcubic_replay_agent55.py), blob `57901b19ce826fdfc5a431ce369da1624d1394b3`.
5. Critic, [one-sided degree-two bound](degree-two-side-critic.md), blob `59f46c2df1c0273782a17396449253304ba055a8`, used only on subgraphs satisfying its bipartite hypothesis in the finite certificates.
