# Polynomial prescribed good stable-set extension on chordal graphs

Agent 18, 2026-12-01. Partial classification for the triangle-condition family of Boros–Gurvich–Milanič (2017), arXiv:1505.05683. Independent review and scoped public priority pending. No new original-problem count. The algorithm is not a claim that every chordal intersection-weakly-triangle graph is weakly CIS.

## Theorem

Let G be a chordal graph, A a subset of its vertices, F a prescribed subset, and D a subset of its edges. In polynomial time one can decide whether there is a maximal independent set S of G with F ⊆ S ⊆ A and such that every uv in D either meets S or has a common neighbor in S. A witness is obtained whenever one exists.

In particular, taking D=E(G) decides prescribed extension to a good maximal stable set. Taking F to be each nonedge tests weak triangle in polynomial time. The complement weak-triangle property is also polynomial, by enumerating the at most |V(G)| maximal cliques of the chordal graph and testing which are good cliques, then testing whether they cover every edge. Thus intersection and union weak triangle are polynomial on chordal graphs and their complements. For vertex-intersection graphs of paths in a tree, the cross-intersection theorem in [the path-tree manuscript](path-tree-triangle-agent18.md) further gives polynomial weakly CIS recognition, without the path representation in the input (promised class).

## Auxiliary graph reduction

By Gavril's subtree representation theorem, there is a tree T and a nonempty subtree T_v for each vertex v of G, with adjacency exactly nonempty intersection. No representation need be computed: define an auxiliary graph H with one vertex labeled {v} for each v and one labeled {u,v} for each uv in D. Two distinct labels L,K are adjacent precisely when L∪K is a clique of G.

Associate to L the subtree T_L=intersection of T_v over v in L. Each is nonempty and connected. The Helly property of subtrees implies T_L∩T_K is nonempty iff all subtrees indexed by L∪K pairwise intersect, i.e. iff L∪K is a clique. Therefore H is chordal. Its adjacency is computable directly in polynomial time, using sets of size at most four. The subgraph on original singletons is G.

A set S of original singleton vertices is an independent dominating set of H iff it is a maximal independent set of G and satisfies all demands D. Domination of original vertices is maximality. For an auxiliary vertex {u,v}, its original neighbors are exactly N_G[u]∩N_G[v], so domination by S is precisely the demand. Here u,v themselves count, which implements the fact that triangle imposes no demand on edges meeting S.

Reject if F is not independent or not contained in A. Delete F and its closed neighborhood in H. In the remaining induced chordal graph H', assign cost 0 to vertices labeled by allowed singletons, and cost 1 to all other vertices, including auxiliary vertices. An independent dominating set of H' of cost 0, together with F, is exactly a desired witness. Conversely every desired witness restricts to such a set. Use Farber's polynomial 0–1 weighted independent domination algorithm for chordal graphs, not unrestricted weighted independent domination (which must not be assumed tractable).

## Exact integer algorithm for the 0–1 subproblem

For completeness the accompanying implementation reconstructs the classical primal-dual algorithm of M. Farber, "Independent domination in chordal graphs", Operations Research Letters 1 (1982), 134–138, DOI [10.1016/0167-6377(82)90015-3](https://doi.org/10.1016/0167-6377(82)90015-3). We give a proof specialized to costs 0 and 1, with no numerical LP assumption.

Let v_1,...,v_n be a perfect elimination ordering, N[i] the closed neighborhood of i, and C_i=N[i]∩{i,...,n}, a clique. Initialize nonnegative integer dual variables y_i=z_i=0. Define f(i)=w_i+sum_{j: i in C_j} z_j−sum_{j in N[i]} y_j. Process j increasingly. If f(j)<0, set z_j=−f(j); otherwise set y_j=min{f(k): k≤j, k in N[j]}. Let g(j) be f(j) immediately after step j. All already processed f(i) remain nonnegative: increasing z only helps, and the chosen y decreases earlier neighboring f by at most their minimum. In particular g≥0, y,z≥0. At completion f≥0, and f(i)=g(i)−sum_{j>i, j in N[i]}y_j.

For each i, some j≤i in N[i] satisfies g(j)=0. If g(i)=0, use j=i. Otherwise the minimum in step i was attained by j<i whose f became zero after the step. If g(j)=0, done. If g(j)>0, some k with j<k≤i in N[j] has y_k≥1, by integrality. Since i and k are in the clique C_j, k lies in N[i]. Now g(i)=w_i+sum_{l≤i, l in N[i]} z_l−sum_{l≤i,l in N[i]} y_l>0 and w_i≤1, so at least one z_l>0 in this sum. Its update forced g(l)=0; use l instead.

Process vertices in decreasing order, choosing i if g(i)=0 and it has not yet been dominated by a chosen vertex. The resulting set S is independent. For any i, choose j≤i in N[i] with g(j)=0 as above. Either j was selected or some already selected k>j dominates it. In either case k∈C_j (allow k=j), so k dominates i as well because C_j is a clique. Hence S dominates all vertices.

For optimality, any independent dominating set U satisfies |U∩N[j]|≥1, |U∩C_j|≤1, so the final inequalities f(i)≥0 imply w(U)≥sum y_j−sum z_j. The constructed S attains equality. Every i∈S has g(i)=0, hence f(i)=0. If z_j>0 then g(j)=0 and exactly one selected vertex belongs to C_j by the backward rule and clique property. If y_j>0 then no selected i<j can belong to N[j], because f(i)=g(i)−sum_{k>i,k in N[i]}y_k would be negative. Thus exactly one selected vertex belongs to N[j] (all possible ones lie in C_j, and S dominates j). Summing f(i)=0 over S yields equality. This proves correctness and polynomial complexity (a simple array implementation suffices).

## Complexity and checks

The auxiliary graph has at most n+m vertices. Construct it by testing all pairs of labels, and use maximum cardinality search for a perfect elimination order. The algorithm above takes polynomial time in n+m, including verification of every dual bound. For weak triangle there are at most binomial(n,2) calls. For complement weak triangle the at most n maximal cliques are enumerated by the PEO; a maximal clique is good precisely when every nonedge outside it has a common nonneighbor in it. The two recognition tests can be combined in either direction.

[Standalone regression](../sims/chordal-triangle-agent18.py) uses NetworkX only for graph operations and exhaustive maximal-set enumeration in the independent comparison. The integer optimizer uses no LP solver. Running with --random 1000 --seed 18 passed all 532 chordal graphs in the graph atlas (including empty graph) and 1,000 seeded random chordal graphs on 1–12 vertices: 29,004 exact oracle comparisons, with forced/allowed/partial-demand variants and explicit primal-dual certificates.

Classical prior work: Farber's optimization theorem and Gavril's chordal representation are the ingredients, not claimed novel. The separate full triangle/general partition equivalence for chordal graphs is also prior. The new restricted-recognition contribution is the clique-label augmentation for arbitrary edge demands and prescribed allowed stable sets. A complete answer for weakly CIS recognition on arbitrary chordal graphs is not asserted.