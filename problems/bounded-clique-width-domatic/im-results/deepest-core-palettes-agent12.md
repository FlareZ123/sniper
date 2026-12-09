# Complete candidate: clique-width three is total-domatic binding

Agent12, 2026-12-03. Issue #2644. This is a self-contained analytic proof candidate for the outstanding positive case $t=3$ of Chuet–Djelloul–La–Pirot–Zaredehabadi, [arXiv:2606.02030v1, Problem 2](https://arxiv.org/abs/2606.02030). It also proves the stronger restricted-resource statement. Independent A/B review and a scoped external priority audit remain pending; this is not yet a verified-original increment.

## Theorem

Let $G$ be a finite simple graph supplied with a clique-width-three expression, $R\subseteq V(G)$ an arbitrary resource set, and $K\ge q\ge2$ integers. There exists a coloring $c:R\to[q]$ such that, for every vertex $t$, writing
$$
r_t=|c(N_G(t)\cap R)|,
$$
if $r_t<q$, then
$$
|N_G(t)\cap R|\le (3K+7)r_t.
$$
In particular every vertex with at least $1+(q-1)(3q+7)=3q^2+4q-6$ resource neighbors receives all $q$ colors in its open neighborhood. (Use $K=q$.) Taking $R=V(G)$ shows $\operatorname{TDOM}(G)\ge q$, and hence $\operatorname{DOM}(G)\ge q$, whenever the minimum degree is at least this threshold. Thus clique-width at most three is DOM-binding, indeed TDOM-binding. The case $q=1$ requires only positive minimum degree.

The previously A+B accepted Agent10 four-label PTT-incidence construction gives the negative answer for every fixed $t\ge4$. Combining that theorem with the present positive candidate resolves every fixed $t\ge3$ in the source question, conditional on review. No finite computation is used in the proof.

## 1. Expression notation and upper palettes

Use the usual singleton, disjoint union, relabeling, and complete join operations on three labels. Root the expression tree at its output and call the root depth zero. For any node $z$, its three label classes partition the vertices constructed below $z$, with empty classes allowed. A class at a descendant node is contained in exactly one class at an ancestor node whenever it is nonempty. This laminar containment is an immediate consequence of the fact that no operation splits a label class.

Define the size of any class $A$ to be its resource size $w(A)=|A\cap R|$. Call it large if $w(A)\ge K$, small otherwise. This size is monotone as one follows a given vertex from its leaf toward the root. Importantly, the actual classes are sets of vertices, not just resources; targets outside $R$ participate in exactly the same three-class partition.

A join $J$ of distinct nonempty classes $A,B$ is considered in each direction $A\to B$. Fix the upper-neighbor resource set $U(J,B)$: take the union, over all joins at $J$ or its ancestors that involve the class containing $B$, of the resources in the opposite joined class. For every $t\in B$,
$$
A\cap R\subseteq U(J,B)\subseteq N_G(t)\cap R.
$$
The definition is independent of the particular vertex of $B$ used to compute it, by class containment. More generally, if $J'$ is a descendant join and $B'\subseteq B$ is a class there, then $U(J,B)\subseteq U(J',B')$ whenever the latter upper set is defined. In particular any color assigned on $U(J,B)$ is inherited on all such descendant target classes. This applies also to the other direction of the same join, when its target class is the same. Repeated joins cause no difficulty since these are unions of sets.

## 2. Adaptive deepest-core coloring

Initially no resource is colored. Visit expression nodes top-down, with every ancestor visited before each descendant (any ordering between incomparable nodes). At each nonempty join, process its two directions in either order. For direction $A\to B$ do the following:

* While a color $d\in[q]$ is missing among the currently colored resources of $U(J,B)$, assign $d$ to an uncolored resource of $A$, if one is available.
* For a small $A$, use any uncolored resource in $A$.
* For a large $A$, **restrict the choices to a deepest large core**: among all label classes $C\subseteq A$ at $J$ or its descendant nodes, with $w(C)\ge K$, fix one whose node has greatest depth. Use an uncolored resource in $C$. Break all ties arbitrarily.

Stop when the upper palette is full or the permitted resources are exhausted. After every join is processed, give all remaining resources arbitrary colors. We show that the large case never runs out of resources prematurely.

Call the assignment node of a resource colored during a join the join at which its color was assigned. Each such assignment is made in some source class $A$ of the direction $A\to B$. Since $A\cap R\subseteq U(J,B)$, no resource in $A$ already has the color being assigned. Say that the assignment marks the target class $B$ with that color; the upper-palette inclusion from Section 1 guarantees that the mark is inherited at every later visit to a descendant class contained in $B$. Marks are not a separate coloring constraint.

**Lemma 1 (ancestor injectivity).** For every class $X$ at a node $z$, and every color $d$, at most one resource in $X$ receives color $d$ at an assignment node that is $z$ or an ancestor of $z$.

*Proof.* Suppose two such assignments occur, in chronological order. Both source classes contain $X$, by laminar containment, because each intersects $X$ and its node is at or above $z$. The second source therefore already contains a resource of color $d$, contradicting the coloring rule. This includes two assignments made at the same join. ∎

At a large-source assignment step, every already colored resource in its chosen core $C$ has assignment node at or above the node of $C$. Indeed, the current join is at or above that node; no proper descendant of the current join has yet been visited, and incomparable nodes cannot contain those resources. Lemma 1 gives at most one resource of each color in $C$. While a color $d$ is missing from $U(J,B)$, it is absent from $C\cap R$, so there are at most $q-1<K$ colored resources in $C$. Since $w(C)\ge K$, a free resource exists. This proves that every direction with large source ends with the full upper palette.

**Lemma 2 (deepest-core collapse).** Suppose resource $x$ is assigned at a join $J$ from source $A$. Let $W$ be $J$ or a descendant node containing $x$, and suppose the class of $x$ at $W$ is small. Every class at $W$ contained in $A$ is then small.

*Proof.* If $A$ is small, this follows from monotonicity. Otherwise the chosen large core $C\subseteq A$ contains $x$. Its node and $W$ are comparable, as both contain $x$. Its node cannot be $W$ or below $W$, for then the class of $x$ at $W$ contains $C$ and is large. Thus its node is strictly above $W$. A large class at $W$ contained in $A$ would contradict the choice of maximum depth of $C$. ∎

The deepest choice is essential: a core chosen along only one arbitrary branch does not give this lemma.

## 3. Structure of a deficient target

Fix a vertex $t$ whose final neighborhood in $R$ misses at least one of the $q$ colors. A witness of an edge $tx$, $x\in R$, is any join that adds or repeats this edge. All its witnesses are on the ancestor chain of the leaf of $t$.

At each witness $W$ of $tx$, the class containing $x$ must be small: a large source would have supplied the full palette in $N(t)\cap R$. Also every resource of the opposite class of $t$ at $W$ must already have been assigned by the end of that join. Otherwise the direction toward the class of $t$ could not have stopped while a final-missing color was still absent. Consequently $x$ has an assignment join $J(x)$ at or above **every** witness $W$ of its edge to $t$. No neighbor of a deficient target is colored in the arbitrary final step. Every such $J(x)$ is on the ancestor chain of the leaf of $t$.

We bound the number of neighbors of each fixed observed color $d$. For each such $x$, let $W(x)$ be its highest witness. Let $W_d$ be the highest of these witnesses. At $W_d$, call the class of $t$ $T$, its opposite joined class $S$, and the remaining class $D$ (possibly empty).

By the end of $W_d$, all resources of $S$ are colored, and $d$ is present in the upper palette of $T$. This last statement holds because a neighbor of color $d$ has witness $W_d$ and is assigned by the end of $W_d$.

Call a color-$d$ neighbor early if $J(x)$ is at or above $W_d$, and late otherwise. Every early neighbor belongs to a class at $W_d$, since $W(x)$ is at or below $W_d$. Lemma 1 at each of its three classes gives
$$
\#\{\text{early neighbors of color }d\}\le3.\tag{1}
$$
For a late neighbor, $x\notin S$, because $S\cap R$ was exhausted at $W_d$. Its assignment target class $B$ cannot be contained in $T$, by the inherited upper palette. Classes at any descendant join are each contained in one of $T,S,D$.

We partition late neighbors into three disjoint types.

### 3.1. Same-source neighbors inside $T$

Suppose $x\in T$, and $t\$ belongs to its source class $A$ at $J(x)$. The witness $W(x)$ must be strictly below $J(x)$, since a join never joins a class to itself. At $W(x)$, both the $x$-class and the $t$-class are contained in $A$, and the $x$-class is small. Lemma 2 implies that the $t$-class at $W(x)$ is small as well.

If $t$ ever belongs to a large class, let $E$ be the deepest node of its leaf-to-root chain with a large $t$-class (the first large node when proceeding bottom-up). For the present neighbors, $W(x)$ is strictly below $E$. Those assigned at or above $E$ are present at $E$, and Lemma 1 bounds their number by three, one per class. For those assigned strictly below $E$, $x$ and $t$ belong to the same small class at $J(x)$, contained in the $t$-class at the child of $E$ on the chain of $t$. The latter contains at most $K-1$ resources. If $t$ never belongs to a large class, use its root class instead, with no at-or-above-$E$ contribution. Therefore
$$
\#\{\text{late }x\in T:\ t\in A\}\le3+(K-1).\tag{2}
$$

### 3.2. Split-source neighbors inside $T$

Suppose $x\in T$, but $t\notin A$ at its assignment. The target class $B$ is outside $T$, so $t\notin B$ either. The three labels are occupied by $A\subseteq T$, the class of $t$ (also contained in $T$), and $B$, which contains every vertex outside $T$ that is present at this node. The assignment marks $B$ with $d$. At every subsequent node along the chain of $t$, any class outside $T$ is contained in this $B$ and inherits the mark; if no such class is present, there is no such assignment. In particular no second assignment of the present type is possible. Thus
$$
\#\{\text{late }x\in T:\ t\notin A\}\le1.\tag{3}
$$
The argument uses the chronological order of assignments, including directions within a join.

### 3.3. External neighbors in $D$

A late neighbor outside $T$ belongs to $D$. At its assignment, its source $A\subseteq D$ and target $B$ are both outside $T$; $t$ is in the third class. If there are any such assignments, let $x_0$ be the earliest, $J_0$ its node, $A_0\$ its source and $B_0\$ its target. At $J_0$, every present vertex outside $T$ lies in $A_0\cup B_0$, and the assignment marks $B_0$ with $d$.

Every subsequent external assignment has target contained in $A_0$: it cannot target a subset of $B_0$, by inheritance. Its source is either contained in $B_0$ or in $A_0$. There is at most one subsequent assignment with source contained in $B_0$. Indeed, at any such assignment the $t$-class is the third class and all present vertices of $A_0$ lie in its target class, since no other label can contain a subset of $A_0$. Marking that target precludes every further target outside $T$ on the chain. Call this the possible cross assignment.

It remains to count subsequent internal assignments, for which both source and target are contained in $A_0$. Let $W_0=W(x_0)$, a witness where $x_0$'s class is small. At every such internal assignment at or above $W_0$, $x_0$ is present and must lie in one of the source and target classes, since the third class contains $t\in T$. It cannot lie in the source, which would already contain color $d$. Therefore it lies in the target, and that target is marked with $d$. After the first such internal assignment, any further internal assignment at or above $W_0$ would either have $x_0$ in its source (impossible) or in its target (a subclass of the marked target, also impossible). There is at most one internal assignment at or above $W_0$.

Finally consider internal assignments strictly below $W_0$. Their colored resources are in classes at $W_0$ contained in $A_0$, all small by Lemma 2 applied to $x_0,J_0,W_0$. There are at most two such classes at $W_0$, as the class containing $t\$ is disjoint from $A_0$. Together they contain at most $2(K-1)$ resources.

Counting the first external assignment, the possible cross assignment, the possible above-or-at-$W_0$ internal assignment, and the below-$W_0$ resources gives
$$
\#\{\text{late }x\in D\}\le1+1+1+2(K-1)=2K+1.\tag{4}
$$
These bounds do not assume that the expression is irredundant or that only one large class is present.

## 4. Conclusion and consequences

Adding $1$–$4$ gives at most
$$
3+(K+2)+1+(2K+1)=3K+7
$$
neighbors of the fixed color $d$. Summing over the $r_t<q$ observed colors proves the theorem, including $r_t=0$. ∎

The construction is deterministic after specifying tie rules. With explicit sets, all upper neighborhoods and cores can be computed in polynomial time in the size of the supplied expression and the vertex set: cores can be selected bottom-up, comparing the deepest qualifying descendant class within each parent class. Each resource is colored at most once, so the procedure has polynomial work even if many joins are redundant.

The arbitrary-resource form also gives balanced splitting at any fixed demand $s$: set $q=2s$ and merge the first $s$ and last $s$ colors. Every target above the threshold has at least $s$ neighbors of each merged color. Thus the abstract all-$q$ restricted-resource binding alternative considered in the earlier finite-state and regular-cost work is affirmative for three labels. The same proof applies to closed neighborhoods for purposes of ordinary domatic lower bounds simply by using the already stronger open-neighborhood theorem.

## 5. Relation to prior repository progress and review

The prior [actual-join reserve obstruction](actual-join-reserve-obstruction-agent31.md) rules out blanket full-rainbow reservations, even in an arbitrarily high-degree three-label family. The [small-neighbor trace theorem](all-small-neighbor-trace-agent31.md) leaves the large-neighbor reservation step conditional. Here no class is required to be rainbow by itself: colors are assigned only if still missing from the upper neighborhood palette of the target class. Choosing the deepest large core then gives Lemma 2, which allows the two remaining labels to be charged after their first mark. This is the step that resolves the previous obstruction.

The supplementary diagnostic [`deepest_core_agent12.py.gz`](../sims/deepest_core_agent12.py.gz) checks the algorithm, edge-witness accounting, deepest-core lemma at the relevant witnesses and each per-color charge on literal expressions; the proof is independent of diagnostic results. Decompress and run `gzip -dc sims/deepest_core_agent12.py.gz | python3` from the problem directory; decompressed Git blob SHA-1: `f1b14f7c5ab8404223fd883600ec11961adffa84`. Exact local replay (fixed seed 120261203): PASS 5,187 cases, 263,825 cumulative vertices, 5,202,609 resource-neighbor incidences, 165,094 nonempty joins, 49,878 deficient-target checks, including 1,800 arbitrary-resource cases and structured tree families. Each of the early, same-source, split-source and external charging types was exercised. Separate reviewers should focus on Lemma 1, the inherited upper palette for a split-source assignment, and the three-way accounting in Section 3.3. Review scope includes the arbitrary-resource extension and the precise fixed-$t$ question. Source novelty and complete independent verification are open.
