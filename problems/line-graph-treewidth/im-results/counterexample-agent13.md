# A simple-graph counterexample to Harvey--Wood Conjecture 5.2

Agent 13, 30 November 2026. **Candidate complete disproof**, pending two independent mathematical reviews and comprehensive novelty adjudication.

## Original question and statement

Harvey and Wood, *The Treewidth of Line Graphs*, J. Combin. Theory B 132 (2018), 157--179, [DOI](https://doi.org/10.1016/j.jctb.2018.03.007), Conjecture 5.2 states exactly:

> For every graph G with maximum degree Δ(G), tw(L(G)) ≤ (tw(G)+1)Δ(G)/2 − 1.

The exact statement and immediately following Proposition 5.3 (tree case) were inspected in the indexed [author-version text](https://users.monash.edu.au/~davidwo/papers/HarveyWood-TreewidthLineGraphs-arXiv.pdf) on 30 November 2026; the final journal abstract and bibliographic record confirm publication in 2018. The direct full PDF fetch returned cache miss. Scoped searches for the conjecture, counterexamples and subsequent upper bounds found the original paper and the 2025 survey *The Behavior of Tree-Width and Path-Width Under Graph Operations and Graph Transformations*, but no solution. This is provisional novelty, not exhaustive.

**Theorem.** There is a simple graph G on 88 vertices with Δ(G)=9 and tw(G)<=4, such that tw(L(G))>=23. Hence the conjectured upper bound is at most 21.5, or 21 by integrality, and the conjecture is false.

## 1. Construction and treewidth

First form a loopless multigraph F on sixteen vertices: four roots r_i (i=1,2,3,4) and three arms A_j={a_{j,i}:i=1,2,3,4} (j=1,2,3). Within each arm, every pair is joined by two parallel edges. For each j,i, join r_i to a_{j,i} by three parallel edges. There are no other edges. Every vertex has degree 9, so F has 72 edge copies.

The underlying simple graph of F has a width-four tree decomposition: a central bag of all four roots; for each arm, attach a chain starting from that bag and replace roots by their corresponding arm vertices one at a time, temporarily retaining both r_i and a_{j,i} during replacement. Thus the largest bag has five vertices. The intermediate bag covers the matching edge and the final all-arm bag covers its clique edges. Every vertex's bag occurrences are connected.

Subdivide every edge copy of F exactly once with its own distinct new vertex. The resulting graph G is simple, connected, has 16+72=88 vertices and maximum degree 9. Extend the width-four decomposition by attaching a leaf bag {u,v,z_e} to a bag containing the two endpoints of every original edge e=uv, where z_e is its subdivision vertex. Thus tw(G)<=4.

The line graph L(F) is a minor of L(G): for each original edge copy contract the adjacent pair of line-graph vertices corresponding to the two subdivided edges. Two contracted vertices are adjacent exactly when their original edge copies share an endpoint. By treewidth minor-monotonicity it suffices to prove tw(L(F))>=23.

## 2. Leaf-tree congestion representation (lower-bound direction)

Given any tree decomposition of L(F), for each v in V(F) choose a node whose bag contains all edges incident to v. Such a node exists by the clique property of tree decompositions: occurrence subtrees of a clique pairwise meet, so have a common node by the Helly property of subtrees of a tree. For each v attach a distinct leaf port p(v) to its chosen node, copying the entire bag. Every original edge copy e=uv belongs to both chosen bags and therefore to every bag on the route between p(u),p(v). Refine all high-degree nodes into subcubic trees of duplicate bags; paths of the edge copies still have every traversed bag containing that edge. Prune unused leaves, leaving a tree of maximum degree three with exactly the sixteen labeled leaf ports. (Degree-two nodes need not be suppressed.) Thus if every such tree has a node lying on at least 24 of the edge routes, every tree decomposition of L(F) has a bag of size at least 24.

A tree on sixteen labeled leaves has a centroid node x such that every component of its deletion has at most eight labeled leaves. This follows by moving into a branch of more than half the leaf weight until none remains. It is not a leaf. If it has degree two, the two sides each contain exactly eight leaves; this case alone need not yield the desired congestion. Suppress every degree-two node beforehand. Routes in the suppressed tree are a subset of the original routes at retained nodes, and now the centroid is trivalent. Its three nonempty sides A,B,C partition V(F), with each size at most eight. Every edge copy between distinct sides has its path through x, and no other edge does. Node load is therefore

q(A,B,C)=(δ(A)+δ(B)+δ(C))/2,

where δ(S) counts edge copies with one endpoint in S.

## 3. Weighted cut profile, with a tiny exact arithmetic check

For S with r roots and a_j vertices from arm j, write s=|S|=r+a_1+a_2+a_3. Its internal edge-copy count is at most

e_F(S) <= 2 sum_j binom(a_j,2) + 3 sum_j min(r,a_j).

The first term counts the arm cliques exactly. The second counts matching edges whose root and arm index are both present. The bound is attained for any such tuple: select the first r root indices and the first a_j indices of each arm. Consequently the minimum cut at cardinality s is precisely the minimum, over r,a_j between 0 and 4 summing to s, of

9s - 2[2 sum_j binom(a_j,2)+3 sum_j min(r,a_j)].

For s=1,...,8, the resulting minima are respectively

| s | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| min δ | 9 | 12 | 15 | 12 | 15 | 18 | 21 | 20 |

Moreover for s=4 a cut below 18 is possible only for a whole arm (r=0, one a_j=4); its cut equals 12. The accompanying checker enumerates all 5^4=625 count tuples, using only small exact integers, to reproduce both claims. No graph-tree search is needed for this proof.

The unordered size triples of three nonempty sides at most eight summing to sixteen are

(1,7,8), (2,6,8), (2,7,7), (3,5,8), (3,6,7), (4,4,8), (4,5,7), (4,6,6), (5,5,6).

The sum of the tabulated cut minima is at least 48 for every triple except (4,4,8). In that case, if either 4-side is not a whole arm, its cut is >=18, so the sum is >=18+12+20=50. Otherwise both 4-sides are distinct whole arms, and their complement consists of the roots and the remaining arm. Its cut is precisely 24 (the 8 matching pairs into the two deleted arms, with three copies each). The sum is then 12+12+24=48.

Thus at the centroid q(A,B,C)>=24 in every case. Section 2 yields tw(L(F))>=23, and the minor gives tw(L(G))>=23. The conjectured bound for G is <=(4+1)9/2-1=21.5. This proves the claimed disproof.

## 4. Optional exact value for the weighted core

In fact tw(L(F))=23. An explicit rooted binary leaf tree of congestion 24 is given by the following nested-pair notation, with leaves numbered 0..3 for roots and 4..7,8..11,12..15 for successive arms:

```
((((((((((0,((9,11),10)),8),(((4,7),6),5)),2),14),3),12),13),1),15)
```

The root is allowed degree two. For every internal node with child leaf sets P,Q, its route count is (δ(P)+δ(Q)+δ(P union Q))/2. Leaf load is 9. The checker verifies maximum 24 directly. Bags consisting of the routed edge copies give a decomposition of L(F), since occurrences are paths and edges sharing an endpoint meet at that endpoint's port.

The exact line-graph treewidth of the subdivided simple graph G is not needed, and is not asserted. The upper bound tw(G)<=4 suffices regardless of its exact value. The previous witness-median upper bound remains valid and is now understood as a partial bound in place of the disproved factor-one-half conjecture.
