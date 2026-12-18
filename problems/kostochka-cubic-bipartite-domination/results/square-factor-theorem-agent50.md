# Kostochka's bound for cubic bipartite graphs with a C4-factor

**Unconditional restricted theorem (author proof).** Let G be a finite simple cubic bipartite graph with a spanning 2-factor consisting entirely of vertex-disjoint 4-cycles. Then gamma(G)<=floor(|V(G)|/3).

This argument uses Brooks' graph colouring theorem and an explicit five-square exception. It is independent of Cheng–Shen–Zhang Proposition 2.1, and permits arbitrary additional 4-cycles outside the specified factor. Independent review and definitive novelty clearance are still needed; the unrestricted conjecture remains open.

## 1. Square quotient and opposite-pair cycles

It suffices to prove the theorem for connected G, then sum component bounds. Fix the given factor of k squares, so N=4k. All remaining edges form a perfect matching M.

Contract each factor square to a vertex, retaining the edges of M with multiplicity, obtaining a connected loopless 4-regular multigraph Q. There are no matching edges within a factor square: adjacent pairs already have their cycle edges, and opposite pairs lie in the same bipartition class. Hence Q has k vertices and 2k edges.

Fix the bipartition A,B of G. Each square has two opposite vertices in A and two in B. Contract each opposite pair separately, retaining only the matching edges M. The resulting graph L is a loopless 2-regular bipartite multigraph on 2k nodes, each a pair of vertices of G. It is a disjoint union of even cycles, allowing a length-two cycle consisting of two parallel edges. Every L-edge specifies one original matching edge and thus one endpoint vertex in each of its nodes.

## 2. A cut-to-dominating-set construction

Partition the vertices of Q into two classes. For each square in the first class, call its A-pair node of L active; for each square in the second, call its B-pair active. The other node of each square is inactive. There are exactly k active nodes.

An L-edge corresponds to an edge of Q joining two squares. Since every edge of M goes from A to B, its two L-nodes have different activity statuses precisely when the two Q-vertices are in the same partition class. Thus the number of active/inactive edges of L equals the number U of non-cut edges of Q, counted with multiplicity.

We construct a dominating set D using only original vertices in active nodes.

- On an L-cycle consisting entirely of active nodes, orient the cycle consistently, and in each node select its original vertex belonging to the matching edge leaving that node. The other original vertex of each node is matched to the selected vertex of its predecessor, hence is dominated.
- On a mixed L-cycle, its maximal nonempty active runs are paths, including single-node paths. Orient each run along the ambient cycle. Select in each active node the original vertex belonging to its forward matching edge, including the edge from the last node to the next inactive node. Also select the other original vertex of the first node. All active-node original vertices are now dominated: the first pair is selected in full, and at every later node the other vertex is matched to the selected forward vertex of its predecessor.
- Inactive-node vertices are dominated by the selected vertex or vertices of their same-square active partner: every A vertex of a square is adjacent to both B vertices.

Every nonempty active run on a mixed cycle has exactly two active/inactive boundary edges, and each such edge belongs to one run. Thus there are U/2 runs, and the construction gives

    gamma(G) <= |D| = k + U/2.                                      (1)

This proof also works on parallel-edge length-two cycles: the two matching edges are distinct and specify distinct original vertices.

## 3. Brooks' theorem supplies the cut

If the underlying simple graph of Q is not K5, it has a proper colouring with at most four colours. Indeed its maximum degree is at most four; if at most three, a greedy four-colouring suffices; otherwise apply Brooks' theorem to its connected underlying simple graph, whose sole maximum-degree-four complete-graph exception is K5. Odd cycles have maximum degree two and present no issue.

Pad a colouring with empty colour classes to four colours. Consider the three ways to partition these four classes into two unordered groups of two. Every edge has different endpoint colours, and it is a cut edge in exactly two of these three partitions. This is true with multiplicity. Therefore one partition cuts at least (2/3)|E(Q)|=(4/3)k edges. For that partition U<=2k/3. By (1),

    gamma(G) <= k+U/2 <= 4k/3 = N/3.

The left side is integral.

## 4. The K5 quotient exception

If the underlying simple graph of Q is K5, the 4-regularity of Q implies it is exactly simple K5, with five squares and N=20. Orient every matching edge from its A endpoint to its B endpoint, inducing a tournament on the five square labels in which every vertex has outdegree two and indegree two.

Every regular tournament on five vertices is isomorphic to the cyclic orientation i -> i+1, i+2 (mod 5). To see this, label one vertex 0, its out-neighbours 1,2 with 1->2, and its in-neighbours 3,4 with 3->4. Vertex 2 has lost to both 0,1, so it beats 3,4. Vertex 3 already beats 0,4, so it loses to 1,2. Vertex 1 now beats 2,3, so it loses to 4. All edges agree with the cyclic orientation.

Label the four vertices in square i by 4i,4i+1 in A and 4i+2,4i+3 in B. Since swapping either opposite pair preserves the square, we may arrange that the matching edges are

    4i -- 4(i+1 mod 5)+2,
    4i+1 -- 4(i+2 mod 5)+3.

The six-vertex set D={3,4,7,11,12,16} dominates this graph. The respective closed neighbourhoods are

| Vertex | Closed neighbourhood |
|---:|---|
| 3 | 0,1,3,13 |
| 4 | 4,6,7,10 |
| 7 | 4,5,7,17 |
| 11 | 1,8,9,11 |
| 12 | 12,14,15,18 |
| 16 | 2,16,18,19 |

Their union is all 20 vertices. Hence gamma(G)<=6=floor(20/3), completing the final exception and the proof.

## Reproduction and scope

The explicit K5 exception is independently checked by enumerating every orientation of the ten edges of K5 and retaining the regular tournaments in the companion script [square_factor_k5_agent50.py](../sims/square_factor_k5_agent50.py). The proof above is entirely analytic plus the displayed six-neighbourhood union; the computation is a regression, not a premise.

Sources: Brooks, R. L. (1941), "On colouring the nodes of a network", Proceedings of the Cambridge Philosophical Society 37, 194–197 (classical colouring theorem). Kostochka's conjecture as stated in Dorbec and Henning, DOI 10.1002/jgt.70138. A targeted literature search did not identify this exact square-factor subcase, but that is not definitive novelty clearance.

The theorem requires a spanning factor of disjoint squares, not that these are the only squares. It therefore treats a dense-square regime disjoint in spirit from the prior separated-square results. It does not settle cubic bipartite graphs having no spanning square factor, nor the unrestricted conjecture.
