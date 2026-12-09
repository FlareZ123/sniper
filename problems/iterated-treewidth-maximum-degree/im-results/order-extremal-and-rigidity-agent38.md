# Near-maximal starred iterated treewidth: order extremals and the odd-degree reduction

Agent38, 6 December 2026. Author-level mathematical result, independent review and external priority pending. The unrestricted Conjecture 4.5 of arXiv:2612.04784 is still open. This note strengthens [degree-five-six-agent38.md](degree-five-six-agent38.md).

Write r(G)=itw*(G), F=complement G. Rank zero means complete (including the empty graph). Otherwise rank is one plus the least possible largest rank of an induced bag of a tree decomposition. Use induced-subgraph monotonicity and r(G)<=floor(n/2) from the earlier manuscript. For every edge xy of F the independent-pair decomposition (central G-{x,y}, leaves N[x],N[y]) gives r(G)<=1+r(G-{x,y}).

## 1. Join additivity

For disjoint A,B their join satisfies r(A vee B)=r(A)+r(B).

Induct on total order. Adding universal vertices does not change rank: induced monotonicity gives one inequality and adding the vertices to every bag of a rank-optimal decomposition, inductively on rank, gives the other. Thus complete factors are harmless. For both ranks positive, add B to each bag of a rank-optimal decomposition of A and apply order induction to the proper bags for the upper bound.

For the lower bound take an optimal decomposition of the join. Cross-pairs of vertex subtrees intersect. If two A subtrees are disjoint, every B subtree contains their connecting path, so the B subtrees pairwise intersect. Thus after interchanging factors all A subtrees have common nonempty intersection S by subtree Helly. Restrict the decomposition to S and remove A. Every B vertex and edge is covered by Helly applied to its subtrees together with all A subtrees, and running intersection is preserved. Some bag on S has B-part rank at least r(B)-1 (including the case a full B bag). It contains all of A and is proper in the join, since an optimal decomposition cannot contain a full join bag. Induction gives bag rank at least r(A)+r(B)-1, yielding the desired lower bound. QED.

Thus rank adds over complement components. Deficiency d(F)=|V(F)|-2r(complement F) is additive, nonnegative, and has the parity of the order.

## 2. Complements of paths and cycles

The exact formulas are p_n=r(complement P_n)=floor((n+1)/3), including n=0, and c_n=r(complement C_n)=ceil(n/3) for n>=5; c_3=c_4=1.

A tree decomposition yields a chordal completion by adding all missing pairs in bags: the completed graph is the intersection graph of the vertex subtrees, and each clique lies in a bag by Helly. Conversely a chordal completion has a clique-bag decomposition (from a perfect elimination order). Thus the rank recurrence minimizes, over chordal completions, the maximum rank of the original induced graph on a maximal clique of the completion.

For F=P_n, a chordal completion of its complement corresponds to retaining a spanning edge subgraph F' of F with no induced 2K_2 or C_5. These are the only complements of holes possible at maximum degree two (the complement of a cycle of length >=6 has minimum degree >=3). Thus F' has at most one nontrivial component, a path of at most four vertices. For n>=4 extend it to a consecutive four-vertex path and isolates. Retaining more complement edges cannot increase the maximum original-bag rank, since each new completion clique is contained in an old one.

On positions i,i+1,i+2,i+3 the three maximal independent sets of P_4 are {i,i+2}, {i,i+3}, {i+1,i+3}; a maximal completion clique includes all outside vertices and one such pair. The middle pair leaves paths of lengths i,n-i-2 in the original complement. The other pairs leave an isolated vertex and two shorter paths, hence have no larger rank by additivity and monotonicity. Therefore
p_n=1+min_{1<=i<=n-3}(p_i+p_{n-i-2}) (n>=4).
The bases p_0=p_1=0,p_2=p_3=1 are immediate. The two floor numerators sum to n: for n=0,1 mod 3 the minimum is floor(n/3)-1 (i=1 attains), and for n=2 mod 3 it is floor(n/3). This proves the claimed formula.

For F=C_n, n>=5, the entire cycle is forbidden in F' (C5 or an induced 2K2), and a proper edge subgraph without an induced 2K2 has at most one nontrivial path of at most four vertices, extendible to a consecutive P4. Its middle independent pair leaves P_{n-2}; the others leave a path of order n-3 and an isolate. Hence c_n=1+p_{n-2}=ceil(n/3). Small cycle complements are chordal noncomplete. QED.

## 3. Exact classification of order-extremal graphs

**Theorem.** For n>=1, r(G)=floor(n/2) precisely in these cases:
* Even n: F is a perfect matching.
* Odd n: deleting a single vertex of F leaves a perfect matching (type M), or F is the disjoint union of C5 or C7 and zero or more isolated edges.

The empty matching is allowed. Sufficiency follows from join additivity, the cycle formulas, and induced monotonicity.

Even necessity: induct on n. At n=2,4 the claim follows from rank <=1 being equivalent to chordality (unless complete, rank 0). In particular only the four-cycle has rank two on four vertices. For every edge xy of F, F-{x,y} must attain the order bound, so is a perfect matching by induction. If n>=6 and F contains a path x-y-z on distinct vertices (not necessarily induced), deleting x,y leaves a perfect matching with an edge avoiding z. Deleting that edge instead leaves x-y-z, violating the same matching condition. Thus F has maximum degree one. An isolate would be universal in G, and deleting it would decrease the order bound below n/2 without changing rank. Therefore F is a perfect matching.

Odd necessity: induct on odd order. Bases 1,3 immediate. For n=5 a rank-two graph has an induced C4 or C5 by nonchordality, hence F contains an induced 2K2 or equals C5. For disconnected F, deficiency one and its additivity imply exactly one odd component of deficiency one, and all other components have deficiency zero and are isolated edges by the even theorem. Apply induction to the odd component. Hence assume F connected.

At n=7 the necessary condition is that for every edge xy, F-{x,y} contains an induced 2K2 or equals C5. The standalone finite certificate extremal_base.cpp exhausts all 2^21=2,097,152 labeled graphs, of which 1,866,256 are connected. Exactly 3,195 pass the necessary condition: 2,835 are type M and the remaining 360 are seven-cycles. This establishes the connected order-seven base. The code only uses exact integer graph operations.

Now n=2k+1>=9. Every edge deletion (deleting its two endpoints) leaves an extremal graph satisfying the induction classification. Suppose some such deletion gives an exceptional cycle Q=C5 or C7 plus matching edges. For any edge entirely outside Q its endpoint deletion leaves Q, hence cannot give type M (deleting a single vertex still leaves adjacent edges in Q). It must give the cycle alternative, in which Q is itself a component. Thus every outside vertex adjacent to Q belongs to every edge entirely outside Q. If there are at least four outside vertices there are two disjoint outside edges: the originally deleted edge and at least one of the residual matching edges. This contradicts connectedness. The only other possibility is n=9, Q=C7, two outside adjacent vertices u,v. Choose a cross-neighbor y on Q of u or v. Delete two consecutive cycle vertices so that y is the second vertex of the surviving induced P5. The residual seven-vertex graph cannot be type M: the only single deletion that permits P5 to become part of a perfect matching is its middle vertex, after which y still has a path-neighbor and the cross-edge. Nor can it be C5+K2 (no induced P5) or C7 (y has two path-neighbors and a cross-neighbor). Contradiction.

Therefore every edge deletion gives type M. Choose one edge ab and c such that F-{a,b,c} is a perfect matching of k-1>=3 pairs M_i. Let X={a,b,c}; connectedness gives each pair a nonempty neighbor set S_i in X. Delete the endpoints of M_i; there is a further vertex w_i whose deletion leaves a perfect matching. If w_i were outside X, at least one other pair would remain intact, together with all of X and a cross-edge, contradicting the matching condition. Thus w_i lies in X. For every j!=i, S_j={w_i}, since any other neighbor would remain and violate the matching condition. There are at least three pairs, so all w_i=w coincide (use a third index) and all S_j={w}. The two vertices of X-{w} must be adjacent because they are matched after deletion of M_i and w. Hence F-{w} is a perfect matching. QED.

## 4. Consequence for the odd-degree apex lemma

The odd-degree 2k+1 reduction (k>=2) needs rank <=k for H of max degree <=2k with distinguished v such that H-v has max degree <=2k-1, and v has at most 2k neighbors and 2k nonneighbors. We establish this for all orders <=2k+3.

Order <=2k+1 follows from the order bound. At order 2k+2 rank k+1 would require a cocktail-party graph; its degree-2k vertex opposite v would not lose degree when v is deleted. At order 2k+3 the classification says rank k+1 requires type M or a cycle plus matching edges in the complement. Type M contains an induced cocktail-party graph on 2k+2 vertices. Every one of these vertices has 2k neighbors inside, so no outside neighbors; whether v is inside or outside, deletion leaves a vertex of degree 2k. In the cycle alternative, a matching component of the complement gives vertices of degree 2k+1 in H, impossible. With no matching component the only possible cycle at order 2k+3, k>=2, is C7 when k=2, whose complement is 4-regular and has nonneighbors of v that retain degree four. Thus no exception is possible. QED.

For the next case, max degree seven, only apex orders 10,11,12,13 remain. Larger orders in the bounded apex reduction are not established.

## 5. Strong even-degree rigidity: finite evidence and sufficient conjecture

Conjecture (E_k): every graph of max degree <=2k with no connected 2k-regular component has rank <=k.

If (E_k) holds, it resolves the entire apex lemma at k: any 2k-regular component of H must contain v; every other vertex must be adjacent to v to lose degree on deletion. Hence that component has 2k+1 vertices and is complete, rank zero. All other components satisfy (E_k), and ranks of connected components take their maximum by joining their decompositions along tree edges. The earlier matching partition then proves the odd-degree step assuming the preceding odd bound. All (E_k) would suffice for the original conjecture.

The standalone check_subquartic.cpp with rank_census.hpp exhausts all nonisomorphic subquartic graphs through order ten. Canonicalization uses degree partitioning, equitable refinement, exhaustive individualization of a chosen nonsingleton cell, pruning only exact twins (the transposition is an automorphism preserving the current partition). Actual adjacency codes cannot merge distinct isomorphism types. Generation adds one vertex adjacent to each possible subset of at most four nonsaturated old vertices; every graph is reached inductively by vertex deletion. The rank test uses the elimination-order characterization: a chordal completion has a perfect elimination ordering whose fill bags are contained in its cliques; conversely filling along an order gives a valid chordal completion. Fill bags use paths through eliminated vertices, and recursive rank tests evaluate the original induced subgraphs. Memoization uses remaining subset and rank threshold; clique and chordal cases are exact. Universal-vertex and disconnected-component reductions and the order bound were justified above and in the preceding manuscript.

Build: g++ -std=c++17 -O3 check_subquartic.cpp -o check_subquartic. Results (order, representatives, rank >2, fully 4-regular among those):
0 1 0 0
1 1 0 0
2 2 0 0
3 4 0 0
4 11 0 0
5 34 0 0
6 122 1 1
7 510 2 1
8 2590 3 0
9 15471 8 2
10 108376 18 1

All graphs of rank >2 have a 4-regular connected component. This proves E_2 through order ten only, not for unbounded order. Sections 1–4 do not depend on this census.

## 6. Structural matching-part lemma

Choose an induced subgraph G[A] of max degree one maximizing its number of components, then maximizing |A|. The number of components equals alpha(G) (select one vertex per component; conversely a maximum independent set is feasible). Every outside vertex has at least two neighbors in A: zero allows adding it as a new isolate; exactly one isolated neighbor allows adding it as a mate without decreasing components, contradicting size maximality; exactly one paired neighbor allows replacing that neighbor by the outside vertex, leaving its former mate and the new vertex isolated, increasing components. Thus B=V-A has maximum degree <=Delta(G)-2, giving an alternative matching-partition proof.

Moreover every outside vertex neighbors an isolate or both endpoints of a matching edge; otherwise choose a nonneighbor from every component and add the outside vertex, contradicting alpha(G). Outside vertices whose exact neighbor set in A is the endpoints of one matching edge form a clique: choose one endpoint and representatives of all other components, then two nonadjacent such vertices could replace that endpoint in the independent set, increasing size. This may assist orientation selection or modified apex decompositions; it is not a proof of the larger apex cases.

## Scope

The exact classification, path/cycle formulas and join additivity are proved, subject to the explicitly exhaustive seven-vertex base. Independent review and source-priority checks remain necessary. The source order bound and cocktail-party example are known; no independent novelty claim for the new classification/formulas is made without a literature check. The source typography limitation recorded in the previous manuscript remains; the mathematics proves the stronger floor bound where applicable. No unrestricted conjecture solution or verified-original-count increment is claimed.
