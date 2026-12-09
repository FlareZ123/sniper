# Classification and enumeration of all minimum dominating sets of three-token stars

Agent 11, 3 December 2026. **Author analytic companion** to the complete Conjecture 7.2 candidate [maximum-degree proof](maximum-degree-proof-agent11.md). The formula itself is proved there; this paper determines *every* extremizing structure, including non-book examples omitted by the original upper construction. **Priority correction (2026-12-03):** the extremizer graph classification is already in Kalinowski–Leck, [arXiv:2311.05327v2](https://arxiv.org/html/2311.05327v2), Theorems 1–2 (published Discrete Applied Mathematics 357 (2024), 161–172, [DOI](https://doi.org/10.1016/j.dam.2024.05.028)). This independent proof and labeled enumeration are retained as companion derivations only; no novel resolution is claimed.

## Statement

Let $n\ge3$ and put $B_n=2\lfloor(n+1)^2/8\rfloor$. Identify a dominating set of $F_3(S_n)$ with a selected pair family $P$ and selected triple family $T$. Let $H$ have the unselected pairs as its edges. A **book** $K(a,b;M)$ is the complete bipartite graph on parts $A,B$ of sizes $a,b$, with a perfect matching $M$ added inside $A$ (so $a$ is even). A **near-book** is defined likewise with odd $a$ and a matching on $a-1$ vertices of $A$, leaving a single unmatched vertex $x$.

Every minimum dominating set is obtained as follows. In each listed graph choose every pair outside $E(H)$ and all triangles of $H$. In the near-book case additionally choose the triples $\{x,y,z\}$ from any perfect matching of the page set $B$.

1. For $n\not\equiv1\pmod4$, the only possible $H$ is the book with $a$ the even integer closest to $(n+1)/2$, $b=n-a$.
2. For $n\equiv1\pmod4$, $n\ge13$, there are precisely three types: books with $a=(n-1)/2$ or $(n+3)/2$, and the near-book with $a=(n+1)/2$, $b=(n-1)/2$.
3. For $n=9$, the same three types occur, and also the $3\times3$ rook graph.
4. For $n=5$, the same two books and one near-book occur, and also the join of one universal vertex with $P_4$ or with $C_4$.

All statements are up to arbitrary relabeling of the leaves. There are no other cases.

## 1. Exact fixed-graph optimization

Write $m=e(H)$, $q$ for the number of edges in a triangle, $t$ for the number of triangles, and $R$ for the spanning subgraph consisting only of the $m-q$ nontriangular edges. Let $o(R)$ count the connected components of $R$ having odd numbers of edges. For fixed $H$, the optimum triple family has size
$$
t+\frac{m-q+o(R)}2.
$$
Indeed, the triangles are forced. Any remaining triple can cover at most two edges of $R$, and those two share an endpoint. Conversely, in each connected graph with $s$ edges one can pair all edges except possibly one into adjacent-edge pairs. To see this, root a spanning tree, assign each non-tree edge to one endpoint, and process the vertices upward: pair the currently assigned unpaired edges at each vertex; if an odd edge remains at a nonroot, pair it with the parent tree edge, and otherwise pass that tree edge to the parent. At the root at most one edge remains. The paired edges of $R$ give distinct nontriangle triples (a third edge of $H$ would make their edges triangular); an unpaired edge can be covered by any containing triple. Triples for distinct unmatched edges cannot coincide, as a connected component has at most one unmatched edge, and no triple contains two disjoint edges. Thus the bound is attained. The exact best saving in pair/triple cardinality is half of
$$
F(H)-o(R),\qquad F(H)=m+q-2t.
$$
By the earlier theorem, a graph supports a minimum dominating set precisely when $F(H)-o(R)=B_n$.

## 2. Slack identity and exact maximum-degree equality

Let $d=\Delta(H)$ and choose any degree-$d$ vertex $v$. Put $A_v=N(v)$ and $B_v=V(H)\setminus A_v$. For an edge $e$ let $c(e)$ be its triangle codegree. The proof of the earlier inequality gives the exact identity
$$
d(n+1-d)-F(H)=D_v+a_v+b_v+c_v,
$$
where:
- $D_v=\sum_{z\in B_v}(d-\deg z)$;
- $a_v$ is the number of nontriangular edges incident with $v$;
- $b_v$ is the number of nontriangular edges inside $B_v$;
- $c_v=2t_{\rm mono}(v)+\sum_{e\in E^*_v}(c(e)-1)_+$, where $E^*_v$ consists of the cross-cut edges not incident with $v$, and $t_{\rm mono}(v)$ counts triangles lying entirely in one cut part and not containing $v$.

To check the last expression, each triangle not containing $v$ either lies entirely in one part or contributes exactly two cross-edge incidences not at $v$; subtract the number of triangular cross edges not at $v$. The four slacks are nonnegative integers. In particular, if the deficit is at most one, **every triangle not containing a maximum-degree vertex $v$ has one or two vertices adjacent to $v$**. Also an edge of codegree at least two cannot be separated by a maximum-degree vertex outside its endpoints with $c_v=0$.

We first classify exact equality $F(H)=d(n+1-d)$, apart from the edgeless graph (which is immaterial for $n\ge3$). All four slacks vanish at every maximum-degree vertex. Let $U$ be the set of such vertices and $L$ its complement.

If $d=n-1$, a universal vertex $v$ has all triangles incident with it, so $H-v$ is triangle-free, and every edge at $v$ is triangular, so $H-v$ has no isolated vertices. Conversely every such join has equality.

Suppose $d<n-1$ and $L\ne\varnothing$. The zero degree-deficit slack implies $U$ is complete to $L$. Hence $H[U]$ is regular and not complete (otherwise the degree would be $n-1$). For any $u\in U,x\in L$, choose a distinct nonneighbor $v\in U$ of $u$. The edge $ux$ is triangular (as $a_u=0$), and $v$ separates its endpoints, so it has codegree exactly one. But this codegree equals $\deg_{H[U]}(u)+\deg_{H[L]}(x)$. Therefore either $H[U]$ is a perfect matching and $L$ independent, or $U$ independent and $H[L]$ a perfect matching. Both are books.

Finally suppose $H$ is regular, $d>0$, $d<n-1$. Every edge is triangular. Every triangle has the one-or-two-neighbor property above for every outside vertex, so $H$ has no $K_4$. If an edge belongs to at least two triangles, its endpoints are true twins: any outside vertex distinguishing them would separate a multiply triangular cross edge with $c_v=0$. Choose a twin pair $x,y$ of this kind. Their common-neighbor set $C$ has at least two vertices and is independent by $K_4$-freeness. All other vertices $Z$ see neither $x$ nor $y$, so they must see every $c\in C$ by applying the triangle property to $xyc$. Each edge inside $Z$ therefore has at least two common neighbors and true-twin endpoints. Such edges form a matching (two sharing an endpoint would give a true-twin triangle and a $K_4$ with $C$). Each vertex of $Z$ has a neighbor inside $Z$, because its edge to any $c\in C$ must lie in a triangle and has no other possible common neighbor. This yields a book with matching side $\{x,y\}\cup Z$ and page set $C$.

If instead every edge lies in exactly one triangle, each vertex has even degree (its neighbors are paired by triangles through it). Every vertex outside a triangle has exactly one neighbor in that triangle; two would create a shared triangle edge. Counting the outside neighbors of a fixed triangle gives
$$
n=3(d-1),\qquad d\ \text{even}.
$$
These are the only remaining exact-equality possibility.

## 3. Application away from the odd central degree

When $n\not\equiv1\pmod4$, $B_n=\lfloor(n+1)^2/4\rfloor$. Every inequality is exact, with $d$ closest to $(n+1)/2$. For $n\ge5$ a universal vertex cannot meet this bound except in the small orders considered below; and for $n\ge7$, $d\ge n/2>n/3+1$, excluding the regular unique-triangle case. For $n=6$ that case would need $d=3$, contrary to evenness. Thus the graph is a book. For $n=3,4$ the universal-vertex case gives respectively $K_3$ and the diamond, both books; the other equality cases yield no additional graph. The product $a(b+1)$ for a book is maximized at the stated even $a$, unique for these residue classes.

For $n=4j+1$, $B_n=(2j+1)^2-1$. The degree bound forces $d\in\{2j,2j+1,2j+2\}$. At $d=2j$ or $2j+2$ all slacks vanish. A book must have $a\in\{2j,2j+2\}$, giving $d=2j+2$. A universal vertex can meet the bound only when $n=5,d=4$: the triangle-free graph on four other vertices with no isolates is one of $2K_2,K_{1,3},P_4,C_4$. The first two give books. In the regular unique-triangle case, solving $4j+1=3(d-1)$ with the indicated even degrees gives only $j=2,d=4,n=9$. Its graph is uniquely the rook graph: a fixed triangle partitions the six outside vertices into three pairs according to their one neighbor in the triangle. Each pair is adjacent internally (the incident edge to the triangle vertex has a unique triangle). Between each two pairs there is a perfect matching, by applying the triangle property to the triangle formed by one pair and its original neighbor. The cross matchings must align into two triangles, since every edge between pairs must lie in a triangle and its only possible common neighbor is in the third pair. The resulting graph is exactly three row triangles and three column triangles.

It remains to consider the central odd degree $d=2j+1$, $n=2d-1$. If $F=d^2$, the equality classification would require a book with $a=b+1=d$ (impossible since $a$ is even), or a regular graph (impossible since $nd$ is odd), or a universal vertex (impossible for $d\ge3$). Thus $F=d^2-1$, $o(R)=0$, and each maximum-degree vertex has slack sum exactly one.

## 4. Central odd degree: complete unit-slack classification

Let $U$ denote the degree-$d$ vertices and $L$ the others. The latter is nonempty by the handshake lemma. Put $\ell=|L|$, $u=|U|=2d-1-\ell$. Each $v\in U$ misses at most one vertex of $L$, and any missed vertex has degree $d-1$. Write $\epsilon_v=1$ if it misses one, zero otherwise, $\mu_x$ for the number of $U$-vertices missing $x\in L$, and $M=\sum_v\epsilon_v=\sum_x\mu_x\le u$. If $\epsilon_v=1$, its other three slacks vanish. Degree counting yields
$$
\deg_{H[U]}(v)=d-\ell+\epsilon_v,\qquad
\mu_x\ge d-\ell+\deg_{H[L]}(x).
$$
The second is equality whenever $\mu_x>0$. Consequently $\ell\le d+1$ and
$$
\ell(d+1-\ell)\le2d-1,\qquad
\ell(d-\ell)+2e(H[L])\le M\le u.
$$
For odd $d\ge7$, the first inequality allows only $\ell=1,2,d-1,d,d+1$: for $3\le\ell\le d-2$ the left side is at least $3(d-2)>2d-1$. For $d=5$ there is one extra case $\ell=3$; for $d=3$ the displayed five values already include all possibilities.

**Case $\ell=d+1$.** All vertices of $U$ miss one low vertex and $U$ is independent. For $d\ge5$, $u=d-2\ge3$. At each $v\in U$, all incident edges are triangular and the sum of their codegrees is even, while $d$ is odd. Hence some edge $vx$ has codegree at least two. Every other $U$-vertex has $c_w=0$ and is nonadjacent to $v$, so it must miss $x$. Thus each $v$ has a distinct private $L$-neighbor with exactly one $U$-neighbor; these require at least $u(u-1)>u$ missing pairs, a contradiction. For $d=3$, $U$ is a singleton $v$ with $D_v=1$. The three neighbors of $v$ induce a triangle-free graph without isolates, namely $P_3$. Its middle vertex has degree at least three, contradicting $U=\{v\}$.

**Case $\ell=d$.** The graph on $U$ is a matching on the vertices with $\epsilon_v=1$. Any low vertex not missed by $U$ has no low neighbors, while any missed low vertex has low degree $\mu_x$. If the matching is nonempty, take a matching edge $vv'$. Every missed low vertex must be among the (at most two) low vertices missed by $v,v'$: otherwise it forms a triangle with $vv'$ that is seen by none of its three vertices from a different $U$-vertex missing that low vertex, contrary to the triangle property. Thus there are at most two missed low vertices. There cannot be just one, since it would need a positive low degree. With two, each must have $\mu_x=1$ and they are joined by an edge. Then the only matching edge $vv'$ misses distinct $x,y$. The edge $vy$ where $v$ misses $x$ is nontriangular, since $v'$ misses $y$ and the sole low neighbor of $y$ is $x$. This contradicts $a_v=0$. If there is no matching, all vertices of $U$ see all of $L$ and both parts are independent, yielding $a_v=d>1$. Impossible.

**Case $\ell=d-1$.** Each low vertex has $\mu_x\ge1+\deg_{H[L]}(x)$. As $M\le d$, $e(H[L])=0$. Since every low vertex is missed, each has $\mu_x=1$. The sum of degrees inside $U$ is $u+M=d+(d-1)$, odd. Impossible.

**Case $\ell=2$.** The analogous bound is $\mu_x\ge d-2+\deg_{H[L]}(x)$ and $M\le2d-3$. Hence $e(H[L])=0$ and $\mu_x=d-2$ for both vertices. The sum of degrees inside $U$ is $(2d-3)(d-2)+(2d-4)$, odd. Impossible.

**Exceptional case $d=5,\ell=3$.** The bounds force $M=6$, $H[L]$ independent, each low vertex missed by exactly two of the six $U$-vertices, and $H[U]$ cubic. Partition $U$ into the three pairs $M_x$ according to the low vertex $x$ they miss. All vertices of $U$ have $c_v=0$. If $v$ is adjacent to a low vertex $x$, the edge $vx$ has codegree $3-|N_{H[U]}(v)\cap M_x|$. If this is at least two, both nonneighbors of $v$ in $U$ must miss $x$, else one separates the edge; hence both are in $M_x$, and the codegree is three. Thus for each of the two low neighbors of $v$, its neighbor count in the corresponding pair is either zero or two. Cubic degree forces exactly two in one of those pairs, zero in the other, and one in its own pair. If $v$ connects to both of another pair, both those vertices must in turn connect to both of $v$'s pair. This pairs the three pairs into disjoint partners, impossible.

**Case $\ell=1$.** Let $L=\{x\}$. Its degree is $d-1$ (it must be missed), so partition $U$ into $A=N(x)$ and $B=U\setminus A$, both of size $d-1$. Every $b\in B$ has all slacks except $D_b=1$ zero. If $a\in A$ has two or more neighbors within $A$, then $ax$ has codegree at least two, so no $b\in B$ may be adjacent to $a$ (it would separate $ax$ with $c_b=0$). This would give $\deg_{H[U]}(a)\le d-2$, whereas it is $d-1$. Thus $H[A]$ is a matching. Each endpoint of an edge $aa'$ in this matching misses exactly one $b\in B$. For $d\ge5$, $aa'$ has codegree at least $1+(d-1-2)=d-2\ge3$, from $x$ and common $B$-neighbors. No $b\in B$ can distinguish these endpoints, so their missed vertex is the same. That vertex sees none of triangle $xaa'$, a contradiction. For $d=3$, each $b$ has degree three within the four-element $U$, so no $a$ misses a $b$, and again $H[A]$ has no edges. Therefore $A$ is independent and complete to $B$; since every $b$ has degree $d$ and misses $x$, $H[B]$ is a perfect matching. This is precisely the near-book with matching side $B\cup\{x\}$ and page set $A$. QED.

## 5. All selected triples, existence, and labelled enumeration

Each book or universal-vertex or rook graph above has every edge triangular, so the unique optimum triple family is the set of all triangles. In the near-book, the only nontriangular edges are the even-sized star from $x$ to the page set. Optimum requires covering exactly two such edges in each additional triple, with no repetitions; these choices are exactly the perfect matchings of the page set. Direct substitution gives $F-o(R)=B_n$ for every listed graph, so all constructions attain the formula, completing the classification.

Let $M(a)=(a-1)!!$ for even $a$ (number of perfect matchings). For $n\ge4$, each listed book contributes $\binom na M(a)$ labelled minimum dominating sets, because its matching side is determined by the multiply triangular spine edges (or by the unique page if there is just one page). Each near-book contributes
$$
n\binom{n-1}{(n-1)/2}\,M((n-1)/2)^2.
$$
Here $x$ is the unique vertex of degree $d-1$; the spine matching and page set are determined, and the second matching factor is for the extra triples. The rook graph at $n=9$ contributes $9!/(2(3!)^2)=5040$ (its row and column triangle partitions give its full automorphism group). At $n=5$, the universal-plus-$P_4$ and universal-plus-$C_4$ graphs contribute $5(4!/2)=60$ and $5(4!/8)=15$, respectively. At $n=3$ the only set is the central triple. In particular the labelled counts for $n=3,4,5,6,7,8,9$ are
$$
1,\ 6,\ 130,\ 45,\ 105,\ 210,\ 12348.
$$

As a diagnostic, the [atlas checker](../sims/classify_star_agent11.py) independently enumerates every nonisomorphic graph on 3–7 vertices in NetworkX's Graph Atlas, calculates $F-o(R)$, and confirms the classification counts $1,1,5,1,1$ of extremal graph isomorphism types and the labelled minimum-set counts there. It also checks the explicit constructions for all $3\le n\le50$, including the rook graph. The analytic proof does not depend on the diagnostic.
