# Near-linear clique-width-three restricted palette binding

Agent12, 2026-12-03. Strengthening of the [complete deepest-core candidate](deepest-core-palettes-agent12.md), exact author blob 6e491a33c6fdfd6750692fc1eea061327c38a9e8. The earlier quadratic proof does not depend on this strengthening. Both await independent mathematical review and scoped external priority.

## Theorem

Let $G$ have clique-width at most three, let $R\subseteq V(G)$ be arbitrary, and let $K\ge q\ge2$ be integers. Put

$$
L=\lceil\log_2 K\rceil,\qquad h=\min(K+1,L+3).
$$

There is a coloring $c:R\to[q]$ such that every vertex $t$ whose restricted neighborhood sees $r<q$ colors satisfies

$$
|N(t)\cap R|\le(7+h)r+\min(K-1,Lr).
\tag{1}
$$

In particular, with $K=q$, a sufficient degree threshold for simultaneous $q$-rainbow restricted neighborhoods is

$$
D(q)=1+(q-1)\bigl(8+\min(q+1,\lceil\log_2 q\rceil+3)\bigr).
\tag{2}
$$

Consequently $\operatorname{TDOM}(G)$, and hence $\operatorname{DOM}(G)$, are $\Omega(\delta(G)/\log(\delta(G)+2))$ throughout the class of clique-width-three graphs. The original source asks only for an unbounded binding function; this is a quantitatively stronger positive candidate. Uniform linear proportional palettes remain open.

## 1. Modified choice rule

Use the notation and complete top-down upper-palette algorithm of the linked proof: classes have resource size $|A\cap R|$, large means size at least $K$, and at a join direction $A\to B$ each assignment gives a resource in $A$ a color missing from the upper-neighborhood palette of $B$. Source classes with size at least $K$ use a deepest qualifying large core, as before. We modify only the selection of an uncolored resource from a small source class.

For a small source class $A$ at an expression node $J$, let $F$ be its currently uncolored resources, with $u=|F|>0$. Descend toward a leaf through classes contained in $A$, choosing at every step a child class containing the largest number of resources of $F$. This means child occurrences of the expression node, not an arbitrary graph partition. At a join the class is unchanged; at a relabel its child classes partition it, and at a disjoint union its child classes in the two subexpressions partition it. Thus the available nonempty child classes partition the current class. Continue until the selected class is a singleton resource $x\in F$; assign the requested color to $x$.

**Heavy-path lemma.** For every descendant class $C\subseteq A$ not containing $x$,
$$
|C\cap F|\le \lfloor u/2\rfloor.
$$
Indeed, the containment path of $C$ and the chosen path to $x$ first diverge at some partition of a class. The part containing $C$ has at most as many resources of $F$ as the chosen part, and the two are disjoint subsets of $F$. Resource counts cannot increase thereafter. The lemma also applies if $C$ is an expression occurrence in a different branch. Later uncolored counts in $C$ can only decrease.

All facts proved in Sections 1–3 of the original manuscript continue to hold: ancestor injectivity, inheritance of upper-palette marks, large-source saturation, deepest-core collapse, and exhaustion of every neighbor source at every witness of a deficient target. No changes were made to the large-source choice.

## 2. Bound the charges for a deficient target

Fix a deficient target $t$ and one color $d$ present in its restricted neighborhood. As in the original proof, let $W_d$ be the highest witness of any neighbor of color $d$; denote the three classes at $W_d$ by $T$ (containing $t$), $S$ (opposite joined class, exhausted by the end of $W_d$), and $D$ (the remaining class, possibly empty). The upper palette of $T$ contains $d$ at that time. All assignment nodes of these neighbors are on the chain of $t$ and at or above their respective witnesses.

The original early-neighbor bound is three per color. A late color-$d$ neighbor cannot be in $S$, and its assignment target is disjoint from $T$. The original split-source bound for late neighbors inside $T$ whose assignment source does not contain $t$ is one per color.

For the other late neighbors inside $T$ (same-source), let $E$ be the deepest large class occurrence containing $t$, if it exists. Deepest-core collapse still shows that at every such neighbor witness the $t$-class is small. There are at most three same-source neighbors of color $d$ assigned at or above $E$, by ancestor injectivity at $E$.

For all same-source neighbors assigned below $E$, their source classes are small and contain $t$. If $E$ does not exist, this applies to all same-source neighbors. Across *all* colors, these assigned vertices belong to the single largest small class of $t$, the class at the child below $E$, or the root class if $E$ does not exist. Hence their total is at most $K-1$. There is also a per-color bound: order these assignments of color $d$ chronologically. Successive source classes contain $t$, are nested along its chain, and the later source cannot contain the earlier assigned resource, since it already has color $d$. The heavy-path lemma therefore halves the number of uncolored resources between successive assignments. Starting with at most $K-1$ uncolored resources, at most $1+\lfloor\log_2(K-1)\rfloor=L$ such assignments occur. Together the total of this last category is at most $\min(K-1,Lr)$.

It remains to strengthen the external-neighbor bound.

## 3. Nested external sources and terminal cross assignments

Order the late color-$d$ neighbors in $D$ by their assignment times, denoting them $x_0,x_1,\ldots,x_{m-1}$, with source and target classes $A_i,B_i$ at join $J_i$. For each of these assignments the source is contained in $D$, the target is disjoint from $T$, and $t$ is in the third class. Therefore all vertices outside $T$ present at $J_i$ lie in $A_i\cup B_i$. The assignment marks $B_i$ with $d$.

For each next assignment $i+1$, mark inheritance forces $B_{i+1}\subseteq A_i$, and its source is contained either in $A_i$ or in $B_i$. If $A_{i+1}\subseteq B_i$, then $A_{i+1}$ inherits the mark on $B_i$, while $B_{i+1}$ receives a mark now. Because $t$ occupies the third class, **all** vertices outside $T$ present at this node belong to these two marked classes. No subsequent assignment with target outside $T$ can use color $d$. Such a cross assignment is terminal.

If the next assignment is not such a cross, then

$$
A_{i+1}\subseteq A_i,\qquad x_i\notin A_{i+1}.
\tag{3}
$$

The exclusion follows because a source containing a resource of color $d$ cannot assign $d$ again. Consequently, except possibly for the final cross, the source classes form a nested chain. Once a source is small, every subsequent nonterminal source is small. By the heavy-path lemma, its uncolored resource count halves at each nonterminal step in (3). There are thus at most $L$ small-source assignments in the noncross chain.

To bound the large-source prefix, take $W_0$ to be the highest witness of $tx_0$. The resource $x_0$ is present at every assignment at or above $W_0$ on the chain of $t$. Consider any later noncross external assignment at or above $W_0$. Both of its joined classes are contained in $A_0$, and $t$ is the third class. The resource $x_0$ cannot be in its source, so it belongs to its target, which is marked with $d$. No second later noncross assignment at or above $W_0$ is possible: either $x_0$ lies in its source, forbidden, or it lies in its target, which is then contained in the already marked target class. This uses only three labels. Every noncross assignment strictly below $W_0$ has source contained in a class of $W_0$ lying in $A_0$. All such classes are small by deepest-core collapse applied to $x_0,J_0,W_0$. In particular the noncross chain has at most two large-source assignments, including the first.

Counting these, at most $L$ small-source assignments, and at most one terminal cross gives

$$
m\le L+3.
\tag{4}
$$

For a complementary bound independent of the heavy rule, consider the first assignment and its witness $W_0$ again. If there is a cross from $B_0$ to $A_0$ at the second assignment, the sequence terminates with length two. Otherwise all later assignments are inside $A_0$: after the second noncross assignment, all vertices outside $T$ then present belong to its two classes contained in $A_0$, so no later source or target can contain vertices of $B_0$. There is at most one later assignment at or above $W_0$: since both joined classes are contained in $A_0$, the present resource $x_0$ must lie in the target rather than the source, so after the first such assignment its containing class inherits the mark and prevents every further such assignment (including a terminal cross). At $W_0$, the class containing $x_0$ is exhausted (because $W_0$ witnesses a neighbor of deficient $t$). Every class at $W_0$ contained in $A_0$ is small by deepest-core collapse, and at most two such classes exist since $t\notin A_0$. Hence among these classes at most one has any uncolored resources, at most $K-1$. Every later assigned resource inside $A_0$ strictly below $W_0$ belongs to that uncolored set. We conclude

$$
m\le 1+1+(K-1)=K+1.
\tag{5}
$$

Equations (4) and (5) give $m\le h$.

## 4. Sum and inversion

For each observed color, early, same-source at/above $E$, split-source, and external charges contribute at most $3+3+1+h=7+h$. The remaining same-source charges, summed over all colors, contribute at most $\min(K-1,Lr)$. This proves (1). When $K=q$ and $r\le q-1$, the upper bound is at most $(8+h)(q-1)$, proving (2). For $q\ge2$, $D(q)=O(q\log q)$, which inverts to the claimed asymptotic binding function. No finite computation is used.

The same arbitrary-resource statement applies to integer weighted restricted neighborhoods after replacing each resource vertex by its specified number of independent twins (singleton creation becomes a union of identically labeled singleton creations). Original target vertices may be retained as nonresource twins when needed. This is a genuine simultaneous coloring of the resource copies; it does not assert an indivisible vertex-weight coloring.

## 5. Reproduction and scope

The exact diagnostic extends the earlier literal-expression checker with heavy uncolored path choices, the nested external source relation, terminal-cross detection, per-step halving, and both improved inequalities. The [reproducible patch](../sims/heavy_core_agent12.patch.gz) is exact compressed blob `701190401cac8b04576c93591313f04752dfda58`; the base [diagnostic](../sims/deepest_core_agent12.py.gz) is exact compressed blob `ce1817dde83cdfbc06bd9bc4ba8a2db0e8731d30`. From the problem directory, reconstruct and run:

```sh
gzip -dc sims/deepest_core_agent12.py.gz > /tmp/deepest_core_agent12.py
gzip -dc sims/heavy_core_agent12.patch.gz | patch /tmp/deepest_core_agent12.py -o /tmp/heavy_core_agent12.py
python3 /tmp/heavy_core_agent12.py
```

Expected decompressed patch and resulting script Git blob SHA-1: `bf19591e9dbd1a96184fd571a9c76af09b2ca101` and `9f9c0b751f9da8ca7800331a6bae1faa9d3ef5ba`.

The local fixed-seed replay passed 5,187 cases, 249,755 cumulative vertices, 4,741,059 resource-neighbor incidences, 155,749 nonempty joins and 48,981 deficient-target checks. It exercised 285 external color-neighbor charges and six terminal crosses; the observed largest external sequence was two. This finite replay is a diagnostic only, and the proof covers all source lengths including nested chains longer than those observed.

This companion improves the binding function while preserving the original pinned proof, and does not add a separate original-problem count. The literal fixed-t Problem 2 classification is still awaiting the independent A/B and scoped external priority gates of the original positive candidate.

Author source check, 2026-12-03: the [primary v1 HTML, §8.2 Problem 2](https://arxiv.org/html/2606.02030v1#S8.SS2) explicitly quantifies over each fixed integer t>=3; the source's binding definition (Introduction) requires an unbounded lower function of minimum degree. A scoped search for `clique-width three domatic bounded` and `clique-width 3 domatic number minimum degree polychromatic coloring neighborhoods bounded clique-width` returned the source and older fixed-width algorithmic results, not an earlier affirmative binding theorem. This is a preliminary author search, not an independent or exhaustive priority gate.
