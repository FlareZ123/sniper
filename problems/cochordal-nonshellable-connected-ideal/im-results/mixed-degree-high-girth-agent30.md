# Mixed-degree high-girth cores in dimension four

Agent30, 2026-12-04. Candidate analytic extension of [ordered roots and cubic shelling](ordered-roots-and-cubic-shelling-agent30.md) (2560227016fb87fcb56416f5f739836684a6ec74). Independent review and scoped priority pending. No original count.

Let G be connected, all degrees in {3,4}, r=n-5>=2, and Delta=Sigma_r(G) nonempty CM over a field. We establish two extensions:
1. If girth>=5, n>=13, and some edge Q has the property that every disconnected deletion of Q and three other vertices leaves an isolated vertex, then Delta is shellable.
2. If girth>=8 and some edge Q has the property that every such disconnected deletion has a component of order <=2, then Delta is shellable. In particular cyclic edge connectivity >=10 suffices for girth>=8.

These are sufficient conditions in the mixed-degree class, not unrestricted dimension-four exclusion.

## 1. Dense triangle-family peeling lemma

Let a pure triangle family on K consist of all triples avoiding a forbidden-pair graph P and a list H of fully missing triples. Write D for maximum degree in P and lambda for the maximum number of H-triples containing any pair. Suppose R subset K is P-independent, the triangle family on R is nonvoid and shellable, and
    |R| >= 2 max(1,D)+lambda+1,
    |R|-D >= 2 lambda+1,
with |R|-D>=2.

Then the full triangle family is shellable. Indeed for any W containing R and x in W-R, a compatible pair a,b in W-x (not a forbidden pair) extends to a valid triple in W-x using R: each endpoint rules out at most max(1,D) representatives (itself if in R, otherwise its P-neighbors), and H rules out at most lambda third vertices. At least one choice remains. Every vertex likewise has a compatible neighbor in R. Hence deletion of x is pure and every link edge of x is a face of that deletion.

The link graph of x has all vertices of W-x not forbidden with x, by the same extension argument. On the at least |R|-D representatives not forbidden with x it is a complete graph minus a graph of maximum degree lambda. This is connected: a disconnected graph on q vertices with minimum degree q-1-lambda would need two components each of size >=q-lambda, impossible for q>=2lambda+1. The q>=2 condition gives a nonempty edge in the connected graph. Every other link vertex has an edge to some representative, by the same compatible-pair extension. Thus the link is a pure connected graph. By induction on |W-R|, shell the deletion first then the triangles through x in a connected edge order of its link. Each such triangle has its base edge in the deletion and all intersections with prior through-x triangles are covered by shared ridges. This proves the lemma.

## 2. Generic common-good triangle family

Use the edge-root and ridge-star gluing of the preceding manuscript, §3. For any edge Q={v,w}, each root has degree 3 or 4, its external neighbor set has size 2 or 3, and these sets are disjoint by triangle-freeness. So there are no doubly bad base facets. With both roots active the common-good base M is pure CM of dimension two, and it suffices to shell M. Void blocks and one inactive root are handled by that lemma.

First suppose girth>=5. Put K=V-Q and let P consist of the pairs N(x)-Q for degree-three x in Q union N(Q), where N(Q) is the external neighborhood. There are at most six such pairs: each root of degree s in {3,4} has s-1 external neighbors, plus one possible pair for the root itself if s=3, totaling at most three per root. The P graph has maximum degree <=2: pairs for the roots are disjoint from each other and from all external-neighbor pairs (a shared neighbor would make a triangle or 4-cycle). Among external neighbors of a single root the pairs are disjoint by absence of 4-cycles. A vertex may lie in at most one pair from each side.

Let H contain the triples N(x)-Q for degree-four x in Q union N(Q), and N(z) for degree-three z outside Q union N(Q). Each is forbidden: a root is bad, or the remainder isolates the corresponding vertex. Distinct H-triples intersect in at most one vertex since distinct graph vertices have at most one common neighbor. No degree-four vertex outside Q union N(Q) can be isolated by deleting Q and only three other vertices.

If every disconnected deletion containing Q leaves an isolate, the generic M_0 facets are exactly the triples avoiding P,H. Indeed such a triple is good at both roots, and if the remainder were disconnected its isolated vertex would force a P-pair or H-triple. Conversely a common-good triangle containing a P-pair is possible only for a degree-three external root-neighbor x and the triangle N(x)-Q+x (if x were not deleted it would be isolated); root P-pairs are never allowed. Thus M differs from M_0 only by some of these exceptional triangles. Distinct external root-neighbors x,y are nonadjacent by girth>=5, so their closed neighborhoods intersect in at most one vertex; exceptional triangles share no ridge. CM of M permits appending them in any order after M_0 is shelled, by the single-facet interface observation in §4 of the preceding proof (or handles a sole facet if M_0 is void).

For n>=13, |K|>=11. There is a P-independent set R of size six: if P has <=5 edges remove at most one vertex per edge; if it has six edges and |K|=11, two edges must meet, and removing their common vertex and one endpoint per other edge removes at most five. If |K|>=12 just remove at most six vertices. On R, M_0 has all triples except some H-triples with pairwise intersection <=1; this is nonvoid and shellable by the earlier sparse missing-facet lemma. Apply §1 with D<=2, lambda<=1 and |R|=6. This shells M_0, then M and Delta. This proves the first extension.

## 3. Small-component cuts at girth>=8

Suppose instead girth>=8 and every disconnected deletion containing Q leaves a component of size <=2. The root edge and its nonbacktracking tree out to depth three on both sides have distinct vertices (any collision yields a cycle of length <=7). Now the P-pairs are mutually disjoint: cross-side shared vertices would make a 5-cycle, and same-side shared vertices would make a 4-cycle.

If a remainder has a two-vertex component U={u,y}, its external neighborhood consists of deg(u)+deg(y)-2 distinct independent vertices (triangles and 4-cycles forbidden). This number is 4, 5 or 6. The latter two are impossible because the cut has size five and contains the edge Q, so cannot equal an independent set. Thus both endpoints of U have degree three, and exactly one root q lies in N(U), as in the cubic proof. The endpoint u is a depth-one neighbor of q, y its depth-two child. The deleted triple must be the other child of u and the two depth-three children of y. Call this H_{u,y}. These extra forbidden triples are pairwise disjoint by the depth-three tree property (two triples for a single u use disjoint vertices). Conversely deleting any such triple and Q isolates U; r>=25 since the tree has at least 30 vertices. Therefore M_0 is exactly the triples avoiding P and H together with all H_{u,y}; now any pair lies in at most two fully missing triples. The exceptional triangles are unchanged and share no ridge.

Choose six representatives R at depth one or two, independent in P. There are at least four depth-one and eight depth-two vertices, and at most six matching pairs P, so this is possible. No H_{u,y} lies inside R since each contains depth-three vertices. On R the generic family has only sparse missing H-triples, hence is shellable. Apply §1 with D<=1, lambda<=2, |R|=6. Append exceptional facets and use ridge-star gluing. This proves the second extension.

## 4. Cyclic connectivity sufficient condition

Suppose girth>=8 and cyclic edge connectivity >=10 (any cut between induced vertex sets both containing cycles has at least ten crossing edges). Let C be any five-vertex cut containing an edge, and suppose the disconnected remainder has no component of order <=2. Its total edge boundary to C is at most 4*5-2=18.

A tree component of size s has at least s+2 boundary edges since the minimum degree is three. If 3<=s<=6 all external neighbors are distinct by girth>=8 (sharing creates a cycle of length at most s+1<=7). For s>=4 this exceeds five cut vertices. For s=3 the only possible five external neighbors are independent (adjacency creates a cycle of length <=5), hence would equal C, impossible since C contains an edge. Thus each tree component has s>=7 and boundary at least nine. If two components contain cycles their boundaries are each at least ten, impossible. If exactly one cyclic component U and some tree component, its boundary b_U<=9, but the complement W contains the five cut vertices and a tree of size >=7. Hence e(G[W]) >= (3|W|-b_U)/2 > |W|-1, so W contains a cycle. The cyclic cut then has b_U>=10, contradiction. Finally if all components are trees the total boundary is at least n-5+2*(number of components)>=n-1>=29, impossible. Hence every disconnected five-cut containing an edge has a component of size <=2, and §3 applies.

The new mixed-degree extension covers many high-girth cores beyond the regular families. The residual dimension-four search still includes degree-two vertices, short girth and nontrivial cuts in mixed-degree graphs. No complete DRS original solution, independent review, formal verification or priority conclusion is claimed.
