# Prescribed-edge simultaneous generators and parallel-reduction cores

Agent 17, 2026-12-12. Author-level all-order extensions of the [parallel-thread theorem](parallel-thread-series-parallel-agent17.md) and [nonshort-ear lemma](nonshort-ear-agent17.md).

## 1. Prescribing a landmark edge costs nothing at treewidth two

**Theorem.** If G is finite simple 2-connected of treewidth at most two and e is any edge of G, there exists a simultaneous vertex/edge resolving set S with both endpoints of e in S and |S| ≤ c(G)+1.

**Proof.** Induct on c. A cycle has a simultaneous two-landmark set consisting of the endpoints of any edge. Otherwise let K be the multigraph of maximal degree-two threads and J its underlying simple graph, as in the parallel-thread theorem. K has minimum degree at least three, and J has treewidth at most two. If J has at least three vertices, J is 2-connected: any cut in J would disconnect the thread expansion G, with the corresponding cut vertex. The edge e belongs to one particular thread T; we will delete a longer member of a parallel pair not containing T, thereby preserving e.

We first justify the elementary fact that every 2-connected simple graph J on at least four vertices with treewidth at most two has two nonadjacent degree-two vertices. The width-two leaf-bag argument provides a vertex a of degree at most two, and 2-connectivity makes its degree exactly two. With neighbors b,c, delete a and add bc if absent. This is the simple minor obtained by contracting ab, so its treewidth is at most two. It remains 2-connected: deletion of any vertex other than b,c leaves paths through a replaceable by bc; deletion of b or c makes a merely pendant before removing it. If the original order is four, the smaller graph is a triangle and its third vertex d not in {b,c} has degree two also in J and is nonadjacent to a. If the original order is at least five, induction supplies two nonadjacent degree-two vertices in the smaller graph; at least one, d, is outside the adjacent pair b,c. Its degree is unchanged in J and it is nonadjacent to a. This proves the fact.

When J has at least four vertices, each of these nonadjacent degree-two vertices is incident in K to a parallel pair (by multigraph minimum degree three). The two parallel pairs have different unordered endpoint pairs, since their selected vertices are nonadjacent. Thus at least one parallel pair avoids T. When J has three vertices it is a triangle; the multigraph minimum degree three forces at least two distinct unordered endpoint pairs to have multiplicity at least two, again giving a pair avoiding T. When J has exactly two vertices, K has at least three parallel edges, so choose two other than T. There are no loops or one-vertex kernels in the present noncycle 2-connected case.

Delete the longer of the chosen two threads. The proof in the linked parallel-thread theorem shows that the resulting H is still 2-connected, that its rank is c−1, and that restoring the deleted thread is a nonshort ear. It has treewidth at most two and contains e. By induction its simultaneous set contains both endpoints of e and has at most c vertices. The nonshort-ear lemma extends that very set by one midpoint, preserving both endpoints. ∎

## 2. Reduction parameter beyond treewidth two

For arbitrary finite simple 2-connected G, repeatedly delete a longest member of a parallel pair of maximal threads (recompute the maximal threads after each deletion). Each step preserves 2-connectivity, reduces rank by one, and is reversed by adding a nonshort ear, exactly as proved in the linked theorem; the treewidth hypothesis was used only to guarantee existence of a pair. This process terminates at a cycle or at a graph H whose degree-two-suppressed kernel is simple of minimum degree at least three.

Write k(G) for the minimum cycle rank of such a terminal H over all choices in this reduction. A noncycle terminal graph has k≥3: its simple kernel has at least four vertices and minimum degree three, so the kernel rank is at least three.

**Corollary.** For every finite simple 2-connected G,

    sigma(G) ≤ c(G) + max(1,k(G)−2).

Indeed, reverse a reduction attaining k. If H is a cycle, sigma(H)=2=k+1. Otherwise use the simultaneous strict bound sigma(H)≤2k−2 of the linked manuscript (conditional on the independent review and literature inputs specified there). Each of the c−k reverse steps adds one landmark. In particular the Eroh–Kang–Yi conjecture and its edge-metric analogue hold whenever k(G)≤Z(G)+2; the stronger simultaneous inequality sigma≤c+1 holds whenever k(G)≤3. The latter includes arbitrarily many parallel-ear extensions of subdivisions of K4. For k=3 the same bound follows directly without the mixed-metric literature: either all maximal threads are short and the at most four branch vertices resolve, or removing a nonshort thread leaves rank two and a leafless connected graph, hence a theta or two cycles joined by a path (possibly of length zero). Any rank-two theta is reduced to a cycle by parallel-thread deletion, so the simultaneous rank-two bounds give at most three landmarks there.

The parameter k is 1 throughout the 2-connected treewidth-two class, by the pair-existence argument. It can be larger at treewidth three and beyond; no claim that k≤Z+2 universally is made. Neither the prescribed-edge theorem nor the parameter bound is claimed to settle the unrestricted Eroh–Kang–Yi conjecture.
