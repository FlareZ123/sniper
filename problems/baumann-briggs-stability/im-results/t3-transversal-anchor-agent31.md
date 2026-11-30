# Linear stability with a full residual transversal for t=3

Agent 31, 2026-11-30. Companion refinement of the internally verified Baumann–Briggs Question 21 solution. Independent review pending.

## Theorem
Let G be an (n,k,3)-graph with independence number r, put H=G-complement, N=n-r and h=k-r-1. Assume 1<=h<=r and let S be a maximum clique of H. Write R=H-S. Each of the following conditions suffices for the exact linear bound: the number of additions needed to produce a spanning union of r cliques in G is at most its actual extremal edge excess q.

1. R is h-colorable and contains an h-clique.
2. omega(R)=p<h and T_h(N)-T_p(N)>=N, where T_j(N) is the edge count of the balanced complete j-partite graph.
3. h=2 (equivalently k=r+3), with no residual colorability assumption.
4. h>=2 and either N>=160h^5 or r>=2h(3h-1), with no residual colorability assumption.

The case h>r is already in the ordinary balanced-feasible regime. Feasibility implies h>=1. Condition 1 includes, but does not require, the residual graph being complete multipartite.

## Extremal deficit identity
The local condition on H is that each k-set contains an independent triple. A clique of size h+1 in R, together with S, would give a k-set with independence number at most 2; hence omega(R)<=h. Every vertex v of R has a nonempty list L(v) of anchors in S nonadjacent to v. Set D=sum_{v in R}(|L(v)|-1). Then
e(H)=binom(r,2)+(r-1)N-D+e(R).
The maximum complementary edge count is F=binom(r,2)+(r-1)N+T_h(N). The upper bound follows from Turan. It is achieved by a complete r-partite graph whose parts each contain one anchor and whose N extra vertices are distributed in balanced sizes among h parts. There are r-h singleton parts and h parts of size at least two (N>=h+1 since n>=k), so any subset of independence number <=2 has size at most r+h=k-1. Thus the graph is feasible. Consequently
q = D+Delta,   Delta=T_h(N)-e(R)>=0.

A vertex is private if |L(v)|=1, and exceptional otherwise; there are at most D exceptional vertices. Adjacent private vertices cannot have the same anchor, since they and the other r-1 vertices of S would form an (r+1)-clique.

## Proof of condition 1
Take a proper h-coloring of R with classes P_1,...,P_h, and an h-clique Q={z_1,...,z_h}, z_i in P_i. Call a vertex in P_i good if it is adjacent to all z_j with j!=i, otherwise bad. Every representative z_i is good. Let M count missing cross-pairs of this partition; M<=Delta by the balanced Turan maximum.

The good private vertices of any fixed P_i all have the same anchor. Indeed, if x,y are two such vertices with different anchors, the set S union {x,y} union (Q-{z_i}) has r+2+h-1=k vertices. In its R-part the sole independent pair is {x,y}: Q-{z_i} is a clique and both x and y are adjacent to every vertex thereof. An independent triple in the k-set must therefore consist of x,y and a common nonneighbor in S, which their different singleton lists prohibit. This contradicts the local condition.

For every anchor represented by a nonempty group of good private vertices, retain one part having that anchor as its assigned anchor (arbitrary if several). Assign distinct unused anchors to every other part; possible since h<=r. The proper coloring of R by these assigned anchors has no internal monochromatic edges. Give S its r distinct anchor colors. Only edges from a vertex v of R to its assigned anchor can be monochromatic, at most one per vertex.

Charge all exceptional vertices' possible anchor mismatches to D. Charge each bad private vertex to a missing edge from itself to some representative in a different part; these charges are distinct, because the bad endpoint is unique and every representative is good. Finally, for each nonretained good private group whose anchor occurs in a retained group of a different part, fix a good private vertex in that retained group. Charge every vertex in the nonretained group to its missing edge to that fixed vertex. The pair is necessarily nonadjacent by the observation on equal private anchors. These charges are distinct (one endpoint in a retained group, one in a nonretained group) and disjoint from the bad-private charges (both endpoints are good). Good private vertices in retained groups pay zero; there are no other good private vertices.

Thus total monochromatic edge cost <=D+M<=D+Delta=q. Complementing proves the result.

## Proof of condition 2
Apply ordinary Furedi Turan stability to the K_{p+1}-free graph R, obtaining a p-coloring with at most T_p(N)-e(R) monochromatic edges. Assign its colors to distinct anchors of S arbitrarily, paying at most N additional monochromatic edges between S and R. The assumed gap T_h(N)-T_p(N)>=N gives total cost <=Delta<=q. This covers all sufficiently large N for fixed p<h.

## Complete theorem when h=2 (k=r+3)

For every r>=3 and n>=r+3, the linear bound holds with no assumption on chromatic number of R. (For r=2 the ordinary balanced-feasible theorem applies.) This completes the first previously unresolved triangle parameter line. In fact the proof supplies an explicit r-coloring of H with at most D+Delta monochromatic edges.

Let P consist of the private residual vertices, and B of the exceptional residual vertices; each P vertex has its unique anchor color, and |B|<=D. Here R is triangle-free. The local condition on S together with any three residual vertices is particularly strong:

* Adjacent private vertices have distinct anchor colors: otherwise they and the r-1 other anchors give a clique of size r+1.
* For every b in B, all its private neighbors have the same anchor color, if there are any. Indeed two private neighbors u,v of b are nonadjacent by triangle-freeness. The set S union {b,u,v} has size k. An independent triple there must consist of u,v and one anchor, since S is a clique and b is adjacent to both u,v. Thus u,v miss a common anchor.
* If P contains an edge uv, all private vertices use at most two anchor colors, namely those of u and v. A third differently colored private vertex w would make S union {u,v,w} contain no independent triple: S can supply at most one vertex, u,v are adjacent, and no two of the three private vertices share an anchor.

Choose a maximum-degree vertex x in R, put X=N_R(x), Y=V(R)-X, and d=|X|. The set X is independent. As sum_{y in Y} deg_R(y)=e(R)+e(R[Y]), we have the exact identity

Delta-e(R[Y]) = T_2(N)-d|Y| + sum_{y in Y}(d-deg_R(y)) >= 0.    (A)

Both terms on the right are nonnegative: d|Y|<=T_2(N), and x has maximum degree.

Fix any anchor color i. Give S its distinct anchor colors, and every private vertex its unique anchor color. Give every exceptional vertex of X color i. Give each exceptional vertex of Y any color other than i and other than the unique color of its private neighbors, if such neighbors exist. This is possible because r>=3. The only possible monochromatic edges are:

1. exceptional-to-anchor edges (at most |B|);
2. edges within B intersect Y (at most e(R[B intersect Y]));
3. edges from B intersect X to private vertices of anchor color i (their number is denoted e_i).

Private-private edges never contribute, X is independent, and exceptional vertices on opposite sides have disjoint color pools. By construction no exceptional vertex of Y conflicts with a private neighbor.

If P uses fewer than r anchor colors, choose an unused i. Then e_i=0 and (A) gives the desired bound. The third local observation above shows that the only remaining case is when P is independent.

Write P_Y=P intersect Y, B_Y=B intersect Y, and B_X=B intersect X. In this remaining case e(R[Y])=e(R[B_Y])+e_R(P_Y,B_Y), and for each y in P_Y its degree is the sum of its X-neighbors and its B_Y-neighbors. Adding e_R(P_Y,B_Y) to (A) and discarding the nonnegative balance term and all degree slack from B_Y gives

Delta-e(R[B_Y]) >= d|P_Y|-e_R(P_Y,X)=:M.    (B)

Thus M counts missing cross-pairs between P_Y and X. Because X is independent, all private neighbors of B_X belong to P_Y. For each anchor i let p_i be the number of private vertices in P_Y of color i and let a_i count the vertices of B_X which have a private neighbor of color i. The sets counted by a_i are disjoint by the second local observation. Hence e_i<=a_i p_i. If some e_i=0 we are done. Otherwise take two distinct indices i,j. All a_i p_j and a_j p_i cross-pairs are missing, as an exceptional vertex cannot have private neighbors of two anchor colors. If p_i<=p_j then M>=a_i p_j>=a_i p_i>=e_i; if p_j<=p_i then M>=a_j p_i>=a_j p_j>=e_j. Therefore min_i e_i<=M.

Choose i attaining this minimum. The constructed coloring has at most |B|+e(R[B_Y])+e_i<=D+Delta=q monochromatic edges by (B). Complementation proves the required edge-addition bound. This proof includes nonbipartite residual graphs, arbitrary anchor-list sizes, and all n>=k; no assumption on the actual excess is needed.

## All sufficiently large residual orders, and all sufficiently large anchor counts

**Theorem.** For t=3, h=k-r-1>=2 and h<r, the linear bound holds whenever either

* N=n-r >= 160 h^5, or
* r >= 2h(3h-1).

The case h>=r is balanced-feasible and h=1 is immediate because R is independent. In particular for every fixed h, all sufficiently large n-r satisfy the exact coefficient-one bound, uniformly in r. These are sufficient thresholds, not claimed sharp.

We use the classical Andrásfai–Erdős–Sós minimum-degree theorem: a K_(h+1)-free graph on m vertices with minimum degree greater than beta m, where beta=(3h-4)/(3h-1), is h-colorable. See B. Andrásfai, P. Erdős, V. T. Sós, "On the connection between chromatic number, maximal clique and minimal degree of a graph", Discrete Math. 8 (1974), 205–218; the statement is also given as Theorem 1.2 in [Lüders–Reiher, Weighted variants of the Andrásfai–Erdős–Sós theorem](https://intlpress.com/site/pub/files/_fulltext/journals/joc/2020/0011/0002/JOC-2020-0011-0002-a004.pdf). Put eta=(h-1)/h-beta=1/[h(3h-1)].

We can work throughout with the weaker residual hypotheses: S is a maximum r-clique, all residual vertices have a nonempty anchor list, R is K_(h+1)-free, and every set consisting of S plus h+1 residual vertices contains an independent triple. These hypotheses persist under deleting residual vertices, even when fewer than h+1 remain (the last condition is then vacuous). The algebraic quantities D and Delta for the smaller residual are defined by the same formulas. If a residual graph on m>=h+1 vertices has minimum degree >beta m, its clique number is exactly h: otherwise Turán's theorem gives average degree <=(1-1/(h-1))m, which is strictly below beta m (including h=2). AES gives a proper h-coloring, so the full-transversal proof above produces a coloring of S plus the residual whose residual vertices use only h distinct anchor colors, with at most D+Delta monochromatic edges.

### Large N

First suppose Delta>=2hN. By Füredi, R admits an h-coloring with total monochromatic count c<=Delta. Split a class with at least c/h internal edges by a cut crossing at least half of its edges, using the spare (h+1)st color. The resulting residual coloring has at most (1-1/(2h))c<=(1-1/(2h))Delta monochromatic edges. Assign its h+1 colors injectively to anchors, giving S distinct colors. There are at most N monochromatic S-to-R edges, so the total is at most Delta and in particular <=D+Delta.

Now suppose Delta<2hN. Repeatedly remove a residual vertex of degree at most beta m from the current residual of order m, stopping when no such vertex remains. Each removal decreases the Turán deficit by

T_h(m)-T_h(m-1)-degree(v)
= m-1-floor((m-1)/h)-degree(v)
>= eta m-(h-1)/h.

For m>=N/2 and N>=4/eta this is at least eta N/4. The number s of deletions before the process stops is strictly less than 8h/eta: otherwise the decreases would exhaust the initial deficit 2hN, and all smaller deficits are nonnegative by Turán. This argument is legitimate because N>=160h^5 ensures that 8h/eta<N/2, and thus the asserted decrease holds throughout the potentially needed deletions. The core residual has order >N/2>=h+1 and minimum degree >beta times its order. By the preceding AES/transversal argument we can color the core and S with at most D_core+Delta_core monochromatic edges, using only h anchors on the core residual.

Give every removed vertex the same spare anchor color. There is no monochromatic residual edge from a removed vertex to the core. There are at most binom(s,2) monochromatic edges among removed vertices and at most s such edges from them to S. For s>=1, the initial-to-core deficit decrease is at least s eta N/4. Since N>=160h^5 >=16h/eta^2+2/eta, and s<8h/eta, we have eta N/4 >= (s+1)/2. Hence this decrease pays the entire extra binom(s,2)+s. The case s=0 needs no extension. D_core<=D, and the total cost is <=D+Delta.

### Large r (all N)

Prove the abstract residual coloring claim by induction on m=|R|, with r>=2/eta fixed. If m<=r, give every private vertex its unique anchor color; assign exceptional vertices pairwise distinct anchor colors unused by any private vertex. Such colors exist because the number of used private colors is at most the number of private vertices. Private vertices of the same anchor are nonadjacent. The only possible monochromatic edges are exceptional-to-anchor edges, at most |B|<=D. This base works even if m<h+1.

If m>r, then m>2/eta. A residual minimum degree >beta m is covered by AES and the full-transversal theorem. Otherwise choose a residual vertex v with d=degree_R(v)<=beta m, remove it and apply the induction hypothesis. In the coloring of S plus R-v every vertex has an anchor color. The full degree of v into that colored graph is at most d+r-1, so a least frequent color among its neighbors creates at most floor((d+r-1)/r)=ceil(d/r) monochromatic edges. The decrease of residual deficit satisfies

Delta-Delta' >= eta m-(h-1)/h >= eta m/2 >= d/r,

where the second inequality uses m>2/eta and the third uses r>=2/eta and d<=m. As the deficit decrease is an integer, it is at least ceil(d/r), paying for extension. Also D'<=D. The induction is complete.

Both proofs use only the residual conditions and the stated classical minimum-degree theorem; they do not depend on computational verification.

## Remaining problem
For h>=3 the remaining cases must have N<160h^5 and r<2h(3h-1), and residual graphs with chromatic number greater than h, or lower residual clique number and small Turan gap. The h=2 proof above resolves those exceptions completely on that parameter line. The first proof charges anchor mismatches to missing cross-edges only, and does not immediately extend to approximate h-colorings with internal monochromatic edges: those internal edges consume the same deficit budget.
