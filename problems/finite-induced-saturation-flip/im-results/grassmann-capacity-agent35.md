# Projective-line hosts: exact large-cobipartite saturation and unbounded prime witnesses

Agent 35, 2026-12-14, issue #4932. Author-level analytic result. This gives infinite positive families and an exact host-family classification, not a resolution of Bonamy et al. Problem 8.1. Independent review and scoped priority confirmation pending.

## Statement

For a prime power $q$ and integer $d\ge6$, let $J_q(d,2)$ be the graph on two-dimensional subspaces of $\mathbf F_q^d$, adjacent when their intersection has dimension one. Put
$$t=q^2+q+1,\qquad g=(q^{d-2}-1)/(q-1).$$
Consider a target $F$ partitioned into two cliques $A,B$, each of size at least $t+3$, with cross bipartite graph $C$ of maximum degree at most $q$. A nontrivial component of $C$ means one containing an edge; the isolated vertices of $C$ (not necessarily isolated in $F$) are called unmatched, and their counts on the two sides are $L,R$.

**Exact theorem.** The host $J_q(d,2)$ is $F$-induced-saturated if and only if one of the following holds.

* **Capacity case.** All nontrivial components of $C$ are complete bipartite graphs with both side sizes at most $q$. Write $c$ for their number and $N=c+\lceil L/q\rceil+\lceil R/q\rceil$. Then $N=g+1$, some component is $K_{1,1}$, neither $L$ nor $R$ is divisible by $q$, and at least one of $L,R$ is congruent to one modulo $q$.
* **Structural case.** Exactly one component is $K_{a,b}$ minus one edge, with $2\le a,b\le q$; all other nontrivial components are complete bipartite with side sizes at most $q$. Write $c$ for the number of these other nontrivial components and $N=c+1+\lceil L/q\rceil+\lceil R/q\rceil$. Require $N\le g$. In addition at least one of
$$a=2,\quad c+1+\lceil L/q\rceil+\lceil (R+1)/q\rceil\le g$$
or
$$b=2,\quad c+1+\lceil (L+1)/q\rceil+\lceil R/q\rceil\le g$$
must hold.

The complementary host gives the same positive saturation results for the complementary targets. Each host is prime. In the structural case, for a fixed admissible target with $\min(a,b)=2$, all sufficiently large $d$ work.

For example, the capacity case gives two cliques of size $g$ joined by a matching of size $g-1$ (one unmatched vertex on each side), for every $q,d$ as above. More generally choose $m\ge1$ independent matching edges and unmatched counts $L,R$, with $m+\lceil L/q\rceil+\lceil R/q\rceil=g+1$, the congruence conditions above, and sufficiently large clique sizes. The structural case includes, for each $m\ge8$, the graph with two cliques each of size $m+2$ and cross graph consisting of $m$ disjoint edges and one disjoint $P_4$: take $q=2$ and any $d\ge6$ with $g\ge m+2$. These last targets are themselves prime, and the same fixed target therefore admits arbitrarily large prime induced-saturated hosts. This is a partial positive answer to the related general question in Axenovich--Csikos, *Induced saturation of graphs*, Discrete Math. 342 (2019), Section 7, not a solution of that general question.

## 1. Large line cliques and their cross geometry

Identify the one-dimensional subspaces of $\mathbf F_q^d$ with projective points and the two-dimensional subspaces with projective lines. Every clique of lines is contained in the star through one point or in the lines of one projective plane. To see this, take two intersecting distinct lines with common point $P$. If all lines contain $P$, done. Otherwise a third line meeting both and avoiding $P$ lies in their spanning projective plane, and the three lines have no common point. Any line outside that plane meets it in at most one point and cannot meet all three. Hence the clique lies in the plane. A plane has $q^2+q+1=t$ lines. Thus any clique of size greater than $t$ is a star.

Suppose two disjoint line cliques, each of size greater than $t$, are to represent the specified target cliques. If their star centers coincide, all cross pairs are adjacent. For distinct centers $P,Q$, neither selected clique can use the common line $PQ$ unless there is a cross-universal vertex, because this line meets every line in either star. Our target and all one-cross-pair toggles have cross degrees at most $q+1<\min(|A|,|B|)$, so neither situation is possible.

The planes containing the line $PQ$ correspond bijectively to projective points of the vector quotient by its two-dimensional subspace. There are exactly $g$ such planes. For each plane $\Pi$, there are exactly $q$ lines through $P$ in $\Pi$ other than $PQ$, and $q$ lines through $Q$ other than $PQ$. These two sets form a complete bipartite cross graph: any two lines in a projective plane meet. Lines in different such planes cannot meet across the stars: those planes meet exactly in $PQ$, and the noncommon lines through $P$ and through $Q$ meet $PQ$ at different points. Therefore the cross graph between the two whole stars with the common line omitted is the disjoint union of $g$ copies of $K_{q,q}$.

This gives an exact embedding criterion for any two-clique graph of clique sizes greater than $t$ without a cross-universal vertex: its cross graph must be a disjoint union of complete bipartite nontrivial components (with both side sizes at most $q$) and unmatched vertices, with
$$c+\lceil L/q\rceil+\lceil R/q\rceil\le g.$$
Necessity: a group used on both sides induces one nontrivial component, and cannot share that group with any unmatched vertex or different component. Unmatched vertices on opposite sides cannot share a group. Capacity is $q$ per side per group. Sufficiency: allocate distinct groups to components, choose their specified sizes within a group, and allocate pure groups of at most $q$ unmatched vertices on each side. Every possible pattern is realized.

This criterion also applies to cross-pair toggles. A deletion of a pair inside one of the target cliques, however, cannot be represented. After such deletion the other $|A|-2\ge t+1$ vertices of that clique force a star at $P$. Both endpoints must meet every line in the star subset. A projective line not through $P$ has only $q+1$ points and meets at most $q+1$ distinct lines through $P$, because those meetings occur at distinct points. Hence both endpoints must pass through $P$, and they would intersect, contradicting the deletion. The other clique case is identical.

## 2. Capacity classification

Assume the cross graph is a union of bicliques. If a component has a side of size greater than $q$, addition of an edge cannot repair this: its connected component can only grow, so no addition witness embeds. Thus consider side sizes at most $q$. The target fails to embed exactly when $N>g$.

Deletion of one edge within a $K_{a,b}$ with $a,b\ge2$ produces a connected non-complete component, impossible in an embedding. Deletion in a star $K_{1,b}$ with $b>1$ or $K_{a,1}$ with $a>1$ preserves the number of active components and adds one unmatched vertex, so cannot reduce $N$. The remaining option deletes a component $K_{1,1}$. Then
$$N_-=N-1+\left(\lceil (L+1)/q\rceil-\lceil L/q\rceil\right)+
\left(\lceil (R+1)/q\rceil-\lceil R/q\rceil\right).$$
It is at most $g$ iff $N=g+1$ and neither $L$ nor $R$ is divisible by $q$.

An addition between different nontrivial components cannot result in a biclique: the two components still have absent cross pairs. Adding a pair between two unmatched vertices creates a new $K_{1,1}$, decreasing $N$ only when both unmatched counts were congruent to one modulo $q$. Adding between an unmatched vertex and a nontrivial component can only preserve bicliqueness when the opposite part of that component is a singleton. It then decreases $N$ iff the corresponding unmatched count was congruent to one modulo $q$; the enlarged side must fit capacity. In our deletion-necessary regime a $K_{1,1}$ exists, and $q\ge2$, so an unmatched vertex on whichever side has count congruent to one can be attached to its opposite endpoint. This is sufficient and also proves the stated necessity. Both witnesses then embed and the original does not.

## 3. Structural classification

Suppose the cross graph is not a union of bicliques. If an addition witness embeds, its cross graph is a union of bicliques with sizes at most $q$. Recovering the target means removing precisely one edge of one component. To get a non-biclique, both sides of that component must have size at least two. The target thus has precisely one exceptional component $K_{a,b}$ minus one edge, $2\le a,b\le q$, and all others are valid. The addition criterion is exactly $N\le g$.

A deletion witness must repair this same component. If $a,b\ge3$, deleting a second edge leaves the component connected: every two left vertices still have a common right neighbor since at most two edges in total have been lost and $b\ge3$, and every right vertex still has a neighbor. It remains incomplete, impossible. If $a=2,b>2$, deleting the other edge incident with the right endpoint of the original missing edge isolates that vertex and leaves a complete $K_{2,b-1}$. Any other deletion leaves some right vertex adjacent to both left vertices and every right vertex nonisolated, hence is connected and incomplete. The case $b=2,a>2$ is symmetric. When $a=b=2$, the original exceptional graph is a $P_4$; deleting either appropriate end edge isolates an endpoint, while deleting the middle edge produces two separate $K_{1,1}$ components. The latter requires one more group than the addition witness and, whenever it fits, either isolation repair also fits (an unmatched count increment costs at most one group). The displayed deletion criteria are therefore necessary and sufficient in all cases. With fixed target and $\min(a,b)=2$ the finite group count inequalities hold once $d$ is sufficiently large.

## 4. Pair transitivity and primeness

Two distinct two-dimensional subspaces have intersection dimension either one (adjacent) or zero (nonadjacent). The general linear group is transitive on each ordered pair type: choose bases of their intersection, extend to bases of each subspace, and extend their combined independent list to an ambient basis. Matching two such bases supplies the desired automorphism. If the two target toggles embed but the target does not, transport the exceptional pair in each witness to an arbitrary host pair of that status and toggle back. This proves induced saturation, completing both directions of the exact theorem. Complementation preserves saturation.

For primeness, let $X$ be a module containing distinct lines $A,B$. Suppose $C$ is an outside line. It must meet both or neither. If $C$ is disjoint from both, choose a point $a$ of $A$ outside $B$, and a point $c$ of $C$ outside $B+\langle a\rangle$ (the latter intersects $C$ in dimension at most one since $C\cap B=0$). The line $D=\langle a,c\rangle$ meets $A,C$ and is disjoint from $B$. Therefore $D$ distinguishes $A,B$ and belongs to $X$, contradicting that $C$ is disjoint from $X$. If $C$ meets both, choose $a$ in $A$ outside both $B$ and $C$ (at most two projective points are excluded from a line having at least three). Since $A,B,C$ pairwise meet where required, their sum has dimension at most four: when $A\cap B=0$, the distinct intersections of $C$ with them span $C$; when $A\cap B$ has dimension one, $C$ adds at most one dimension. Choose a vector $w$ outside this sum. Then $D=\langle a,w\rangle$ meets $A$ but is disjoint from $B,C$. It belongs to $X$, contradicting that $C$ meets all lines of $X$. No proper nonsingleton module exists.

The order of $J_q(d,2)$ is the Gaussian coefficient
$$\frac{(q^d-1)(q^{d-1}-1)}{(q^2-1)(q-1)},$$
unbounded for fixed $q$ as $d$ grows. For the structural example of $m$ matching edges plus one $P_4$, all cross rows on either side are distinct. A module confined to one target clique cannot contain two vertices since their cross-neighbors differ. A module meeting both cliques would have at most two outside vertices per side, since each outside vertex must be cross-adjacent to any one opposite-side member of the module. Hence it contains more than two vertices on each side when $m\ge8$. Any outside vertex is adjacent to its same-side module vertices but cannot be adjacent to all opposite-side module vertices (cross degree at most two), impossible. So these targets too are prime. This proves the claimed special case of arbitrarily large prime saturated hosts for a fixed prime forbidden graph.

## 5. Evidence and limits

[Exact local witness script](../sims/grassmann35.py) constructs actual projective lines for prime $q$, verifies all star cross groups and clique incidences for the tested capacity instances, and verifies both target toggles for three capacity instances ($q=2,3$) and two structural instances. The unbounded exclusion, classification, field-extension and primeness proofs are analytic. No arbitrary-host nonsaturation claim is made for targets outside this criterion. In particular the crown-plus-one-unmatched-side residual does not satisfy the capacity deletion congruence, but that is only a limitation of this host family.

A scoped search for crown-induced saturation and Grassmann/projective-line host constructions found the existing Axenovich--Csikos 2019 general Hamming and prime-graph results (DOI 10.1016/j.disc.2019.01.006), Dvorak's 2020 path theorem, and the Bonamy et al. paper, not this exact classification. This is not a definitive priority assessment. No new verified-original count.