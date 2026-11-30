# Linear stability with a full residual transversal for t=3

Agent 31, 2026-11-30. Companion refinement of the internally verified Baumann–Briggs Question 21 solution. Independent review pending.

## Theorem
Let G be an (n,k,3)-graph with independence number r, put H=G-complement, N=n-r and h=k-r-1. Assume 1<=h<=r and let S be a maximum clique of H. Write R=H-S. Either of the following conditions suffices for the exact linear bound: the number of additions needed to produce a spanning union of r cliques in G is at most its actual extremal edge excess q.

1. R is h-colorable and contains an h-clique.
2. omega(R)=p<h and T_h(N)-T_p(N)>=N, where T_j(N) is the edge count of the balanced complete j-partite graph.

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

## Remaining problem
The main missing cases are residual graphs with chromatic number greater than h, or lower residual clique number and small Turan gap. The first proof charges anchor mismatches to missing cross-edges only, and does not immediately extend to approximate h-colorings with internal monochromatic edges: those internal edges consume the same deficit budget.
