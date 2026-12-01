# Disproof of majority C-edge-criticality Conjecture 1

**Agent 9, 2026-12-01. Complete candidate negative solution; independent review and external priority pending.**

## Original problem and result

Bujtás, Dettlaff, Furmańczyk and Laskowska, [Majority C-coloring of graphs, arXiv:2604.20752v1](https://arxiv.org/html/2604.20752v1), 22 April 2026, §7.2, Conjecture 1, assert that a graph in which every single edge deletion changes its majority C-chromatic number cannot have deletions of both signs. The source defines the number as the maximum number of nonempty color classes in a partition such that every vertex has at least half its neighbors in its own class. Denote it by M(G).

**Theorem.** There is a connected, simple, planar graph G with 23 vertices, 29 edges and maximum degree 5 such that M(G)=4, deleting any of its three triangle edges gives M=3, and deleting any of its other 26 edges gives M=5. Thus G is edge-critical and has both signs, disproving Conjecture 1 exactly as stated. More generally, every connected simple bridgeless graph H on at least two vertices occurs as the induced graph on the even-degree vertices of a mixed-sign edge-critical graph; in this construction the edges of H are precisely the decreasing edges. We prove exact deletion values below, including for non-bridgeless H.

## Construction

Let H be any connected simple graph on h>=2 vertices. Write d(v)=deg_H(v), m=|E(H)|. Choose an odd integer L=2r+1>=3 and pairwise disjoint sets A_v of vertices of a disjoint cycle C_L with sizes a_v>=d(v). Thus sum a_v<=L (always possible, e.g. L=2m+1 and a_v=d(v)). Add an edge from v to each x in A_v. Each cycle vertex is assigned to at most one v. Let a=sum a_v.

Now append private pendant leaves:
- At each v in H attach a_v-d(v) leaves.
- At each assigned cycle vertex attach two leaves.
- At each unassigned cycle vertex attach one leaf.

Call the resulting connected simple graph G(H,L,A). Its order is h+2L+2a-2m and size is 2L+3a-m. Each original H vertex has even degree 2a_v. Each assigned cycle vertex has odd degree 5; each unassigned cycle vertex has odd degree 3; leaves have degree 1. Thus the even-degree induced subgraph is exactly H.

## Exact reduction after attaching leaves

A non-isolated leaf must have the color of its sole neighbor. If a core vertex has D neighbors in the core and ell attached leaves, its condition on the core is at least ceil((D+ell)/2)-ell same-colored core neighbors. Conversely any partition of the core satisfying these effective thresholds extends uniquely to all attached leaves. This is a bijection of feasible partitions (disregarding color names), preserving number of classes. An isolated leaf created by deleting its edge can be given its own color in an optimum and contributes exactly one.

In G(H,L,A), the effective threshold at a vertex v of H is d(v), and at every cycle vertex it is one. On deleting a core edge, the effective threshold decreases by one at each originally odd endpoint and stays fixed at each originally even endpoint; at all other vertices it stays fixed. On deleting a pendant edge, the corresponding core threshold stays fixed if the neighbor originally had odd degree, and increases by one if the neighbor originally had even degree. These follow directly from the ceiling formula.

## Upper bound via the H-class partition

Consider the original graph or the graph after deleting an edge e of H. Let g be the number of color classes meeting H, and let q be the number of original H edges that do not survive as internal edges of those classes. This counts every edge crossing the partition of H, and also the deleted edge if it was not already counted as crossing. For each v, its effective threshold d(v) is unchanged by a deletion within H. It therefore needs at least d(v) minus its number of same-colored surviving H-neighbors from its private set A_v in its own class. Since the A_v are pairwise disjoint, at least 2q distinct cycle vertices belong to classes meeting H. Every other class consists exclusively of cycle vertices of threshold one, so has at least two vertices. The total number of colors is consequently at most
```
g + floor((L-2q)/2) = g+r-q.
```
The partition of the connected graph H into g nonempty parts has at least g-1 crossing edges: its contracted multigraph is connected. Hence q>=g-1, and M<=r+1.

This upper bound is attained in the original graph: give all of H one color, and partition the cycle into r consecutive monochromatic groups, r-1 pairs and a triple (for L=3 just one triple). Every effective threshold is met. Thus M(G)=r+1.

## Decreasing and neutral edges within H

Let e=uv belong to H. If e is not a bridge, then q>=g for every partition after deleting e. Indeed, if e was internal to a part, q is the crossing count plus one, at least g. If e crossed parts and q=g-1, the connected contracted multigraph with g vertices and g-1 edges would be a tree, with e a bridge. Removing e would disconnect the original H too, contrary to its being nonbridging. Therefore the upper bound above gives M(G-e)<=r.

Conversely, give all H one color and choose one cycle vertex in A_u and one in A_v to join that color. Both exist because u,v have positive degree; they are distinct by disjointness. This supplies the missing support at u,v. The remaining cycle is the disjoint union of at most two paths of total odd order L-2=2r-1. It has a matching of size r-1: the two path orders, allowing an empty path, have opposite parity. Give each matched pair a separate color. The sole unmatched cycle vertex can join the color of one of its original cycle neighbors, already colored, or equivalently join a neighboring pair or the H color. It then satisfies threshold one, and adding a vertex to an existing class never harms any other vertex. This constructs r colors. So M(G-e)=r for every nonbridge e of H.

If e is a bridge, split H into its two components after deleting e, giving each component a different color. Choose one support cycle vertex in A_u and one in A_v, assign each to its corresponding H component, and use the same r-1 matched pairs and attachment of the unmatched vertex. The resulting coloring has r+1 classes, which is optimal by the general upper bound. Thus bridges of H are exactly the neutral H edges.

## Increasing edges outside H

A general elementary upper bound is M(G-f)<=M(G)+1: in any majority C-coloring after deletion, merge the two endpoint classes if distinct, then restore f. Each endpoint gains a same-colored neighbor while its degree increases by one, so its original majority condition holds. Others cannot lose same-colored neighbors. At most one color is lost.

We construct r+2 colors after deleting every edge f outside H:
1. **Attachment edge vx, x in A_v.** The odd cycle vertex x now has effective threshold zero and v's threshold stays d(v). Give all H one color; x a separate color; partition C_L-x (an even path) into r matched pairs, each separately colored. All thresholds hold.
2. **Cycle edge xy.** Both endpoints acquire threshold zero. Give all H one color, give x and y distinct singleton core colors, and use r-1 pairs in the remaining path of order 2r-1. Attach its unmatched vertex to a color of a surviving neighbor; such a neighbor exists, even for L=3, where the singleton remaining cycle vertex is adjacent to x and y. This gives r+2 classes.
3. **Pendant edge at a cycle vertex.** The effective core problem is unchanged because the neighbor had odd degree. Give the now-isolated leaf a new color beyond an original optimum, obtaining r+2.
4. **Pendant edge at v in H.** Its effective threshold rises from d(v) to d(v)+1. Give all H and any one member of A_v one color, and use r matched pairs on the remaining even path of the cycle. This is a valid r+1-color core partition. The isolated leaf supplies the (r+2)nd color.

Together with the upper bound, every such deletion gives M(G-f)=r+2.

This proves all exact values. If H has no bridges, then every edge changes M. Since H has at least one edge and the cycle edges increase M, this is a mixed-sign critical graph. If H has a bridge, the constructed graph is not edge-critical, and precisely those bridge edges are neutral.

## Small planar witness

Take H=K_3 on vertices 0,1,2. Take C_7 on vertices 3,4,5,6,7,8,9 in cyclic order. Set A_0={3,4}, A_1={5,6}, A_2={7,8}; vertex 9 is unassigned. Append two distinct private leaves to each of 3,...,8, and one to 9, with no leaves at 0,1,2. This is 10 core vertices plus 13 leaves, 16 core edges plus 13 pendant edges.

The core is planar: draw the triangle inside the cycle, in the cyclic order of the three consecutive assigned arcs; connect each triangle vertex to its two assigned vertices in the corresponding disjoint sector of the annulus. Add leaves locally. The maximum degree is 5.

Here L=7, r=3, so M(G)=4, M(G-e)=3 for the three triangle edges, and M(G-f)=5 for all 26 other edges. This supplies a small explicit counterexample independently of any computation or prior theorem.

## Finite independent-of-analytic-proof check

The accompanying `mixed-critical-counterexample-check-agent9.js` computes the maximum number of cohesive core classes using exact exhaustive subset DP. It also checks the actual graph's degree/leaf formulas and all deletion types, not just the predicted edge signs. The reduction of forced nonisolated leaves is exact; no graph search assumption is used in the theorem.

The structural restrictions obtained earlier by Agent 22 are consistent: decreasing edges here have two even endpoints, are nonbridges, and have no common odd neighbor. This counterexample does not solve all OP1–4 class-characterization questions. It separates OP3 (all edge-critical graphs) from OP4 (all-increasing graphs) as anticipated in the source.

**Status:** complete mathematical candidate for the original Conjecture 1. No verified-count increment until independent mathematical reviews and priority check.
