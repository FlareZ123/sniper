# Paired domination: sharp linear partition-complement bound

Agent 29, 2026-12-15. Author proof; independent review and external priority clearance pending. A companion to the paired-domination direction of Chen (2026), §8, not an additional claim about the original Roman equality question.

## Theorem

Let G be a finite nonempty simple graph of order n, P a partition of V into k nonempty blocks, and H=G^P obtained by complementing edges inside each block while retaining all cross-block edges. Suppose G and H have no isolated vertices. Let s be the number of singleton blocks, p the number of nonsingleton blocks with an internal isolate in one of the two colors, and b=k-s-p. Then
[
\gamma_{pr}(G)+\gamma_{pr}(H)\le n+s+2p+3b\le n+3k.
]
Here paired domination means domination by the endpoints of a matching. The coefficient 3 of k is sharp for arbitrary fixed partitions: k disjoint C5 blocks attain 8k=n+3k. In particular the bound applies to the actual degree partition (delta-complement). It does not assert sharpness for every prescribed degree-class profile.

The classical ordinary-complement bound, due to Haynes and Slater, is m+2 for even m and m+3 for odd m when both graphs are isolate-free. Simply applying it separately to degree classes is invalid if an induced class contains isolates. The new ingredient is a forced-independent-endpoint local inequality, with exact accounting of witnesses for internally isolated vertices.

## 1. Edge families can be converted to matchings

For an isolate-free graph X, suppose a family F of edges, not necessarily disjoint, has a dominating union of endpoints S. There is a dominating matching with at most |F| edges. Indeed take a maximal matching M0 among the family edges. Every endpoint in S is dominated by M0. While some u is not dominated, choose its neighbor v in S. Then u and v are unmatched and u is outside S, so add uv. Charge this edge to an original family edge incident with v. Such an edge had exactly one unmatched endpoint under M0, and distinct added edges have distinct charged endpoints v, hence distinct charged edges, all outside M0. This proves the claim. In particular any family covering all targets bounds the paired domination number by twice its cardinality. Intermediate selections may overlap; this is essential.

For any local graph X write I(X) for its isolated vertices. Given an independent set A of nonisolated vertices, let T_X(A) be the minimum size of an edge family whose endpoints include A and dominate every nonisolated vertex of X. For the empty nonisolated set use T_X(empty)=0.

## 2. Forced local inequality

For a complementary pair X,Y on a block of m>=2 vertices, write I=I(X) union I(Y). At most one color has isolates. For independent A in X-I(X) and independent B in Y-I(Y),
[
2T_X(A)+2T_Y(B)-|A|-|B|\le
\begin{cases}
m-|I|+2,& I\ne\varnothing,\\
m+3,& I=\varnothing.
\end{cases}
	ag{1}
]
The following proof constructs families. Start by allowing one edge per vertex of A in X and one per vertex of B in Y, choosing the partners later. This costs 2|A|+2|B| endpoints counted with multiplicity. A is a clique in Y and B a clique in X. Put U=V-(I union A union B), q=|U| and e=|I|+|A|+|B|-|I union A union B|. Then the left side of (1) is bounded by |A|+|B|+additional cost = m-|I|-q+e+additional cost. It suffices to bound e+additional cost by q+2 in the first case, q+3 in the second.

A useful one-color completion rule: suppose original local isolates are excluded and all own forced vertices are endpoints already. Opposite forced vertices not excluded as original isolates form a clique C in this color; all remaining nonisolates outside the two forced sets are U. Take a maximal matching on X[U], at endpoint cost <=q-z, where z is the number of isolates of X[U]. Any still-undominated isolate in U has a neighbor in C, since it is an original nonisolate and is not adjacent to a selected own forced vertex. Choose w<=z witnesses in C, one per remaining target suffices. Pair them inside C, using one extra edge incident to the last witness if w is odd. For |C|=1 the single witness may use any edge to its target. This dominates C if w>0. If w=0 and C is not already dominated, one edge containing a vertex of C suffices (it has a local neighbor). The additional endpoint cost is <=q-z+max(w+1,2) when C is nonempty, and <=q when C is empty. If C is already dominated and w=0 the cost is <=q-z; if C is already dominated and w>0 it is <=q-z+w+1. In particular with z>=1 it is <=q+1, and if q is even it is <=q by parity. If C is already dominated and at least one residual isolate was previously dominated, the cost is <=q (and <=q-1 for odd q).

### 2a. A color has original isolates

Assume I=I(X) nonempty. Every vertex of I is universal in Y. If B is empty, choose a single Y edge containing a universal vertex, which covers Y at cost 2. The X completion with C empty costs <=q. Here e=0.

If B is nonempty, choose the partner of some b in B to be a universal vertex in Y (if b itself is universal, choose any local neighbor). The initial Y edges then dominate Y, with no extra cost. Apply the X completion rule with C=B-I. If B meets I, it is a singleton, because it is independent in Y. Thus e=1, C empty, cost <=q. Otherwise e=|A intersect B|<=1. If e=0 the completion costs <=q+2. If e=1 the common vertex already dominates C in X, so the cost is <=q+1. This proves e+additional cost<=q+2.

### 2b. Both colors originally isolate-free

Now I is empty, e=|A intersect B|<=1. Arrange the initial partners so that at most one of the opposite cliques needs further domination. If A and B intersect, both cliques are already covered by the common vertex. Otherwise whenever there is an X edge between A and B, choose it as the initial edge of its A endpoint; this covers B in X. Whenever there is a Y edge between A and B, choose it as the initial edge of its B endpoint; this covers A in Y. These choices concern different colors. If both sets are nonempty, at least one such edge exists in one color. If a clique is empty it needs no coverage. If B in X remains uncovered, either A is empty or all A-B edges are Y edges; therefore all of A are already Y-dominated by any selected b in B, independently of the partner of b. The symmetric statement holds if A in Y remains uncovered.

If q=0, one additional clique edge is sufficient. If q=1, in each color either the residual vertex is dominated or it has a neighbor in the opposite clique, and an edge to that neighbor covers both. At most two extra edges suffice. When e=1 the residual vertex is adjacent to the common vertex in one of the colors, hence that color needs no additional edge and the other needs at most one. These cases give e+additional cost<=q+3.

Suppose q>=2 and one residual color, say X[U], has an isolated set Z nonempty. Y[U] has universal vertices at Z, so one edge containing such a vertex covers U in Y. If B is the only possibly uncovered opposite clique, apply the X completion rule (<=q+1) and the Y edge (2), and e=0 in the uncovered case. If both opposite cliques are covered, the same costs suffice for e=0 and for e=1 with q even (X cost <=q). For e=1 and q odd let x be the common forced vertex. If some z in Z is X-adjacent to x, the improved completion rule gives X cost<=q-1. Otherwise every z in Z is Y-adjacent to x; choose xz as the initial Y edge, so Y needs no extra edge. Either option gives the required bound.

If A in Y is the only uncovered clique, then B in X is covered and e=0. If there is a Y edge az for a in A, z in Z, use it to cover both A and U in Y at cost 2. The X completion costs <=q+1. If there is no such edge, every z in Z is X-adjacent to A (nonempty), which is already selected in X; X needs only a maximal matching of its nonisolated residual vertices, cost <=q-|Z|. Y can use one edge covering U and one covering A, cost 4. Again total <=q+3. Exchange X and Y if needed.

It remains to consider both X[U],Y[U] isolate-free. Such a residual pair has q>=4. Write g,h for its paired domination numbers. We use these consequences of classical results:
* g+h<=q+2 for even q and <=q+3 for odd q (Haynes-Slater).
* If one is 2 then the other is <=q when q is even, <=q-1 when odd, by maximal matching and parity. A graph of order q with paired domination number q must be a perfect matching: each connected component of order >=3 has paired domination number at most its order minus 1 (Haynes-Slater).
* If both are >=4 then both residual graphs are connected and have minimum degree at least 2. Indeed a disconnected graph gives a dominating edge across components in its complement. A leaf v of neighbor w in one graph gives a dominating complementary edge vu, where u is any nonneighbor of w (exists by complement isolate-freeness).
* Favaron-Karami-Sheikholeslami (2008) show g+h<=2q/3+4 for q>=6 and both minimum degrees >=2. Consequently for even q>=8 with both >=4, g+h<=q by parity, and for odd q>=7 it is <=q+1. For q=5 both >=4 force degree 2 everywhere in both colors, hence both residual graphs are C5 and g=h=4. For q=6 with both >=4, g=h=4.

If both opposite cliques are covered, use minimum residual matchings. The cost plus e is <=q+3 except q=5 with both residual graphs C5 and e=1. In this exception the common forced vertex x has a neighbor u in U in at least one color. Choose xu as its initial edge. The other residual two vertices outside the closed C5-neighborhood of u are adjacent, so one extra edge covers the residual in this color, saving two. This meets the bound.

Suppose instead B in X is uncovered, with e=0. A single additional X clique edge costs 2; together with the residual minima it suffices unless q is even with g+h=q+2 or q=5 with both C5. The even exceptions are a residual perfect matching in one color with the other number 2, or q=6 and g=h=4. Choose b in B. For a perfect matching in Y, if b has a Y neighbor u in U, choose bu as its initial Y edge and omit the residual matched edge at u (both endpoints already dominated). Then spend the one X clique edge as before. If no such neighbor exists, b is X-universal to U and an X edge bu covers B and U, replacing the X residual cover and clique edge. If the matching is instead in X, a neighbor u in X gives a clique edge bu, which covers the matching pair of u and saves its residual edge. If there is no X neighbor, choose initial Y edge bu (b universal to U in Y), saving the entire Y residual cover. In all choices the opposite clique A in Y remains covered by b if nonempty, as established above.

For q=5 or 6 with both residual numbers 4, we need the elementary fact that in an at-most-six-vertex graph of minimum degree >=2, any specified u together with the endpoints of one edge dominates the graph. The set R outside N[u] has at most three vertices. If R has at most one vertex, an edge meeting it suffices. If |R|=2, either its edge suffices, or its two vertices have a common neighbor in N(u), by minimum degree and |N(u)|<=3. If |R|=3, necessarily q=6 and |N(u)|=2. Two or more R-edges contain an edge dominating R; if R is independent every R-vertex sees both N(u) vertices; if R has exactly one edge xy and isolated z, z sees both N(u) vertices and x has a neighbor p in N(u), so px dominates R. This proves the fact. Now if b has a Y neighbor u in U, choose initial Y edge bu and use only one further residual Y edge, saving two. Otherwise use X edge bu to cover both B and U as above. The symmetric uncovered case is identical after color exchange. This completes (1).

## 3. Global witness accounting

For each color c independently let I_c consist of vertices isolated inside their own block in color c. In the full graph on I_c take a maximal matching M_c. It dominates every nonisolated vertex of that induced graph. Let J_c be its isolated vertices. Since the full color is isolate-free, each j in J_c has a neighbor outside I_c. Take a minimal vertex set W_c outside I_c dominating J_c. Each w has a private target in J_c, so |W_c|<=|J_c| and 2|M_c|+|W_c|<=|I_c|.

In each block take a maximal matching of W_c restricted to that block. Let L_c be the unmatched vertices of W_c. These are independent within each block in color c and are internally nonisolated by W_c disjoint I_c. Keep these W_c matching edges along with M_c. Their total endpoint cost is 2|M_c|+|W_c|-|L_c| <= |I_c|-|L_c|. In each nonsingleton block apply (1) with A and B the two colors' L_c sets in that block, adding the resulting edge families. Their endpoints include all L_c and dominate all internal nonisolates. Singleton blocks have no L_c and need no added family. Thus every W_c is selected, all of J_c dominated, and every remaining vertex of I_c dominated by M_c. All vertices in both colors are dominated.

For the total endpoint cost, sum |I_G|+|I_H|, then add the local bounds (1) (the subtracted |A|+|B| are already paid for by the -|L_c| terms). Each singleton contributes two isolate charges, each problematic block contributes |I| plus m-|I|+2=m+2, and each other block m+3. Therefore the sum is <= n+s+2p+3b. Apply Section 1 in the full graph of each color to convert the edge families into dominating matchings. This proves the theorem.

## 4. Sharpness, evidence and literature

For C5 the paired domination number is 4: no edge dominates all five vertices, and four consecutive vertices admit a dominating matching. Its complement is again C5. Taking disjoint C5 blocks gives equality in n+3k. For the actual degree partition k=1, C5 already shows that a universal coefficient below 3 cannot work. For a growing number of distinct degree classes, disjoint complements of perfect matchings of distinct even orders at least 4 give n+2k, and adding one C5 of degree 2 (avoiding other degree-2 classes) gives n+2k+1. Whether the latter bound holds universally for true degree partitions is open here.

Classical inputs: T. W. Haynes and P. J. Slater, *Paired-domination in graphs*, Networks 32 (1998), 199-206, DOI 10.1002/(SICI)1097-0037(199810)32:3<199::AID-NET4>3.0.CO;2-F (ordinary NG bound and connected order bound); O. Favaron, H. Karami and S. M. Sheikholeslami, *Paired-domination number of a graph and its complement*, Discrete Mathematics 308 (2008), 6601-6605, DOI 10.1016/j.disc.2007.11.034 (two-thirds-order-plus-four bound). The partition theorem and forced-independent inequality are new author-level contributions subject to priority review.

The independent algorithmic checker enumerates exact edge-family optima for every forced independent endpoint set on all labeled graphs through order seven, using maximum matching on each endpoint subset and the standard minimum-edge-cover formula. It also checks all fixed partitions through order six and all degree partitions at order seven, computing ordinary paired domination as the unrestricted edge-family optimum via Section 1. Finite tests are error detectors, not a proof of (1).

## 5. Equality at the uniform bound and an ordinary-block refinement

In fact equality in n+3k holds precisely when every block induces C5 and there are no cross edges. Indeed equality in the stronger n+s+2p+3b bound forces s=p=0, so both internal colors are isolate-free in every block. The ordinary local sum is <=m+2 for even m and <=m+1 for odd m other than C5, by the classical consequences collected in Section 2b (if one paired number is 2 use parity, and if both are >=4 apply the two-thirds-order-plus-four bound when m>=6; m=5 then forces C5). Thus every block must be C5. If a cross edge uv joins two such blocks, take a size-four paired dominating set in v's block containing v in the first color. In u's block a single edge of C5 opposite u covers all vertices except u, which is dominated by v through the cross edge. This saves two in that color without affecting other blocks; contradiction. Conversely disjoint C5 blocks attain the sum as above. For the genuine degree partition, all their vertices have degree two, so equality is possible precisely for G=C5 (one degree class).

More generally suppose all internal colors are isolate-free. Let c0 count the C5 blocks with no cross edge to another C5 block, and o count the odd non-C5 blocks. Then

    gamma_pr(G)+gamma_pr(G^P) <= n+2k+c0-o.

To prove this start with the local ordinary sums. On the quotient graph induced by the C5 blocks consider each nontrivial connected component and choose the smaller bipartition class D of any spanning tree of that component. Thus D dominates the rest and has at most half the component vertices. In each D block choose minimum four-vertex paired dominating sets in the two colors with distinct omitted vertices; their union is the full block. For each block outside D in the component choose a cross edge to a D block. Its endpoint in D is selected in at least one of the two colors, and in that color replace the block's four-vertex set by the single opposite edge covering all except the cross-edge endpoint. These replacements keep all D blocks unchanged, and each modified block remains dominated. Saving two for each block outside D offsets at least one per C5 block in the component. Isolated C5 blocks retain their extra one. This proves the claimed correction. The result does not yet establish n+2k+1 for arbitrary genuine degree partitions, where problematic blocks and differing external degrees require additional analysis.
