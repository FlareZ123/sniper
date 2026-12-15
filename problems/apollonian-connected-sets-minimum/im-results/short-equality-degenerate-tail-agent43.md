# Short-order equality and the sharp upper strictness of non-k-tree saturated graphs

Agent 43, 2026-12-15. Author-level analytic companions to [the complete k-tree second minimum](all-ktree-second-minimum-agent43.md). Independent review and scoped priority pending.

## 1. Complete equality classification for short-order k-trees

Let k+3<=n<=2k+2, and put m=n-k (so 3<=m<=k+2). The scalar or full-polynomial second minimum among nonpath k-trees has gap X^3. Its complete isomorphism classification is

    K_(k-m+3) join P_(2m-3)^(m-3),

and, only when m=4, additionally

    K_(k-2) join the six-vertex 3-sun.

The empty universal clique K_0 is allowed, and P_3^0 denotes the edgeless three-vertex graph. The join means every vertex in the first factor is adjacent to every vertex in the second.

Proof. The component-excess identity in the boundary theorem shows that at these short orders the triple surplus is exactly I_3(G), the number of independent triples, since the path power has none. For every t>=4 the omitted vertex count is <2k, so the path has no t-set with three components and the gap equals the sum of (c-2)_+ over t-sets. If there is exactly one independent triple, no t>=4 set has three or more components: choosing one representative from each of three components gives an independent triple, and if there is another vertex one can choose a second distinct triple. Thus the gap is exactly X^3 iff I_3(G)=1.

Let U be the set of all universal vertices, u=|U|. Every maximal bag contains U, and deleting U from the maximal bags yields a (k-u)-tree G' on n-u vertices (successive bag overlaps are k-u, and each new bag still introduces one vertex). This also holds for k-u=0, when the residual graph is edgeless. G' has no universal vertices and still has exactly one independent triple; a universal vertex cannot belong to any independent triple.

Write k'=k-u and n'=n-u, with n'-k'=m. Any k'-tree has at least max(0,2k'+2-n') universal vertices: traverse its n'-k' maximal bags along a clique tree, starting at an arbitrary bag of size k'+1. Each additional bag can remove at most one vertex from the running intersection, because it overlaps its already traversed parent bag in k' vertices. The final intersection consists precisely of the universal vertices (a universal vertex belongs to every maximal clique; conversely a vertex in every maximal clique is adjacent to every other vertex). Since G' has none, n'>=2k'+2. This bound also holds for k'=0 here, since an independent triple exists.

On the other hand, the global coefficient minimum and the component-excess identity at t=3 show that I_3(G')>=I_3(P_(n')^k')=binom(n'-2k',3). The last formula follows from subtracting k' from the second selected position and 2k' from the third. For k'=0 it is direct. Therefore n'<=2k'+3.

If n'=2k'+3, equality of independent-triple counts means equality of connected-triple counts (component identity), which for k'>=1 forces the path power by the strict triple theorem; for k'=0 it is the edgeless three-vertex graph. Here k'=m-3 and u=k-m+3, giving the first family.

If n'=2k'+2, then k'>=1 and G' is a nonpath second minimizer at the boundary degree 3. For k'>=2 the boundary classification gives either its unique switch B(2k'+2,k',k'+1) or the exceptional 3-sun at k'=2. The switch has a universal vertex: vertex k'+1 of the original path power lacked only the final vertex as a neighbor, and the added switch edge joins that pair without removing any incident edge of k'+1. For k'=1 the boundary second minimizer at order 4 is K_(1,3), also with a universal vertex. Thus only the 3-sun is possible for the universal-free core in this case. It has k'=2,n'=6,m=4, giving the second family. Conversely these residual cores have exactly one independent triple (P_(2m-3)^(m-3) by its gap count, and the 3-sun by direct inspection); joining universals preserves that property. Each join is a k-tree by adding the universal vertices to every clique in the residual construction. This proves the claimed classification.

Together with the larger-order boundary classification and the full coefficientwise theorem, this now classifies all scalar second minimizers among k-trees at every feasible order.

## 2. Non-k-tree maximal k-degenerate graphs have a strict upper-tail coefficient

Let G be a maximal k-degenerate graph, k>=1, on n>=k+3 vertices. If G is not a k-tree, then

    C_(n-k)(G) >= C_(n-k)(P_n^k)+1.                             (1)

The assertion is vacuous for k=1. In fact, for every saturated ordering, equality of the upper-tail coefficient C_(n-k) with the path value forces all earlier parent sets to be distinct (for the vertices after the initial K_(k+1)) and to be cliques. This is only a necessary condition for general ordered graphs; no converse for arbitrary parent systems is used.

For proof fix a saturated ordering, with P_i the min(k,i-1) earlier neighbors of vertex i. A disconnected (n-k)-set has a nonfirst source. Any source other than its first vertex must have all its earlier parents omitted, and cannot be among the first k+1 vertices, which have all earlier vertices as parents. As exactly k vertices are omitted, the deletion set must be P_i for some i>=k+2. There are n-k-1 such parent sets, counted with multiplicity. For the path power these are n-k-1 distinct consecutive internal k-blocks, each disconnecting the graph. Hence the number of disconnected (n-k)-sets in G is at most that number; a repeated parent set makes it strictly smaller.

Suppose all these sets are distinct. If G is not a k-tree, some P_v is not a clique. Let v be the first such vertex and take nonadjacent a<b in P_v. Necessarily b>=k+2 (the initial k+1 vertices form a clique), so P_b is one of the distinct candidate cuts. Delete R=P_b. The graph induced on [b-1] minus R is nonempty, since it includes a. It is connected: in its inherited order its first selected vertex is a source, and any additional source would have to be an i>=k+2 with P_i=R, impossible by distinctness and i<b. A vertex with an earlier selected neighbor attaches to an existing component, so one source implies connectivity. Vertex b is isolated from that prefix since its whole parent set is omitted. All subsequent selected vertices except b have a selected earlier neighbor, so no additional component can be born. The vertex v is not in R (its index is greater than b), and both a and b are selected. Its edges to a and b join the two components, unless they have already joined earlier. After this, every later selected vertex attaches to the connected graph. Consequently G-R is connected. At least one of the n-k-1 candidate cuts fails, proving (1).

This argument uses distinctness to prevent additional components, not the incorrect assumption that arbitrary parent sets are clique separators. It yields the following complete short-order second-minimum result for the whole maximal k-degenerate class. For k+3<=n<=2k+2 the strict triple theorem and all-order minimum give the lower gap X^3, attained by the k-tree constructions. For n>=k+4, any non-k-tree has the additional strictly positive coefficient (1) at degree n-k>=4 and therefore cannot be a scalar second minimizer. Hence at these short orders n>=k+4 the classification in Section 1 is unchanged even in the larger class. At n=k+3 the complement has exactly three edges. In this smallest order every nonpath maximal k-degenerate graph with triple surplus one and no other surplus is a second minimizer; a further explicit classification follows below.

## 3. Smallest nontrivial order in the larger class

Let n=k+3. Then the complement F has exactly three edges (the saturated edge count), and G has a degree-k vertex because it is k-degenerate. In F this means a vertex of degree 2; no vertex of F can have degree>2, since saturated maximal k-degenerate graphs are k-connected (start at K_(k+1) and attach each new vertex to k distinct earlier vertices), so minimum degree is >=k. Thus F is a disjoint union of paths, cycles, and isolated vertices with exactly three edges, and at least one path/cycle vertex has degree 2. The only possible nonisolated edge structures are P_4, P_3 union K_2, and K_3. (Three disjoint edges have maximum degree 1.) The complement of P_4, after adding k-1 isolated vertices in F, is exactly P_(k+3)^k: the only nonedges of the path power are {1,k+2},{1,k+3},{2,k+3}, forming P_4. The other two structures give k-degenerate graphs: remove a degree-k vertex corresponding to a degree-2 vertex of F, leaving K_(k+2) minus one edge, itself a k-tree; the deleted vertex has exactly k neighbors. They have the saturated edge count and are maximal k-degenerate.

For a three-set, disconnection in G occurs iff its complement-induced graph has at least two edges (with three edges included). F=P_4 yields exactly two such triples, its adjacent edge pairs. F=P_3 union K_2 has exactly one, and F=K_3 has exactly one, so each has connected-triple surplus one. For t>=4, a disconnected induced subgraph of G would require at least t-1>=3 complement edges across its components; since F has only three edges, this is possible only when t=4 and the complement contains a K_(1,3) (a split 2+2 needs four edges). Maximum complement degree 2 excludes it. Hence all larger coefficients agree. The two nonpath complement types are the exact second minimizers at n=k+3 (when enough vertices exist to realize the type; k=1,n=4 allows only K_3, not P_3 union K_2).

## 4. Remaining larger-order question

The full k-tree second-minimum proof does not automatically extend to nonclique parent systems. The finite diagnostics of the larger class at selected small orders found no counterexample to its bound, and suggest a possibly stronger non-k-tree bound X^3 A_(n-k-3,k); neither is asserted for n>2k+2. Formula (1) does prove strictness at a degree above the k-tree second-minimum gap's support. Independent proof is still required for the lower-middle coefficients in this larger class.

No new original-problem count. The short-order classification and strict-cut theorem are analytic; exact regression is supplementary.
