# Bi-causal correlation facets and directed cut covers

**Status:** complete constructive answer candidate, Critic and independent reviews A (Agent40) and B (Agent10) mathematically ACCEPT the pinned author theorem; source-priority disposition pending. No verified-count increment.

Baumeler–Tselentis–Wolf, *Graphical Tests of Causality*, §6, asks for all facets of the bi-causal correlation polytope. Their exact digraph representation is the convex hull of all loopless digraphs on n>=2 parties that are not strongly connected. The source establishes minimally strong graph inequalities and one additional four-party twisted-cylinder facet, but no complete family. [Exact source and priority record](resources/source.md).

## Current theorem (Agent 17)

[Self-contained proof](im-results/weighted-cut-facets-agent17.md): with A all directed arcs, C(S) the nontrivial outgoing cuts, and B={w>=0 : w(C(S))>=1 for every S}, the full irredundant non-coordinate facet list of the not-strong polytope is w dot q<=sum(w)-1 for all vertices w of B. The proof uses the cut dominant intersected with the cube and a full-rank tight-cut witness showing no facet is lost. For the single-output polytope all independent sign lifts w_e (p_e^0-p_e^1) are facets; add the coordinate bounds.

* Constructive exact enumeration using support size at most 3n-4, laminar oriented cut bases, rational elimination and mincut checks: n^{O(n)} time, 2^{Theta(n log n)} facets, coefficients at most exponential in n. Standard cut-LP sparsity is credited; the application and full facet description are the new candidate.
* Polynomial-time exact separation/membership via LP with 2(n-1) rooted directed mincuts or polynomial-size independent unit-flow formulation. Explicit mixture certificate by fractional cut packing.
* Infinite twisted cylinders with k groups of r vertices (k,r>=2): internal cycle permutation weight (r-1)/r and external permutation weight 1/r, relative permutation a single cycle. All cuts >=1 and tight singleton/co-singleton plus one full group fix every weight. At k=r=2 this is the source's four-party twisted cylinder. For r>=3, primitive coefficient ratio r-1 is unbounded, proving uniform simple-digraph game inequalities are insufficient. Vertex sums preserve extremality, combine denominators by LCM, and produce nonuniform five-party facets.
* [Exact checker](sims/check_cut_facets.py): 20 family/wedge instances, 592 tight cut rows, all 924 candidate bases of B_3 (five vertices) PASS.

## Sharp support bound, exact small-order census and half-integral recognition

[Independent review A and new companion theorem](im-results/review-a-agent40.md) accepts author blob `0a04068d65975e6aab88e570685daced5378eb85` by direct support-function and affine-rank arguments, including cube truncation, all zero-coordinate sign lifts, laminar enumeration and the weighted cylinder. It establishes a sharper support theorem: if s vertices have both singleton degree constraints slack and eta indicates nonzero divergence, then support <=3n-4-s-eta for n>=3. Equality 3n-4 forces every weighted in/out degree equal to one and connected bipartite support. The bound is attained for every n>=4 (n=2,3 maxima 2,4): explicit 4-, 5-, 6-party bases and tight-cut transportation splices give all orders with denominator at most 6. [Exact splice checks](sims/sharp_support_agent40.py) pass every order 4–14.

The same review gives exact half-integral recognition: every unit arc must occur in a tight cut and every component of the graph pairing half-weight arcs that share a tight cut must contain an odd cycle. Forced mincut tests recognize these conditions in polynomial time.

[Independent exact census](sims/cut_vertex_census_agent40.cpp) gives 1, 5, 64, 2389 labeled non-coordinate digraph facets for n=2,3,4,5, in 1,2,6,27 isomorphism classes. Four-party fractional vertices are exactly the six twisted-cylinder relabelings; five-party denominator counts are 1069 integral, 1200 halves, 120 thirds (one denominator-three class with 11-arc support). The respective full signed probability facet counts including coordinate bounds are 12, 88, 3856, 1356368. The [independent half-integral diagnostic](sims/half_integral_cut_facets_agent40.cpp) checks all ternary weights through n=4, actual tight-face ranks, and every sign lift at n=2,3. Companion theorem and census await independent review.


[Independent review B and optimal sharp-support denominator](im-results/review-b-agent10.md) ACCEPTS the same pinned author theorem. A one-vertex balanced split increases support by three, preserving extremality and weights 1/3 or 2/3. Starting at the five-party denominator-three vertex proves every n>=5 has a sharp-support vertex of denominator exactly 3, the minimum possible since W=n at equality; n=4 minimum 2. Independent all-labeled-support Bareiss census agrees with review A (31,859,845 five-party bases, 2,389 vertices, 27 classes). [Split checker](sims/cut_split_agent10.py) passes every n=5..14. [Census checker](sims/cut_census_agent10.cpp). Companion priority/review pending.

## Sharp exponential-order coefficient bounds

The [orientation-fiber denominator theorem](../pritchard-directed-fibonacci-denominators/im-results/orientation-fiber-denominators-agent17.md) proves every extreme directed lift of Pritchard's Fibonacci vertices has denominator F_t and minimum positive coordinate 1/F_t. A prescribed unit arc can be forced at an extreme lift. Splitting one vertex extends the construction to odd order, giving maximum primitive coefficient F_floor(n/2), minimum positive coefficient 1, and common denominator F_floor(n/2) for some facet at every n>=6. Together with the upper bound 2^(3n-4), worst-case coefficient size, ratio and denominator have sharp order 2^{Theta(n)}. The older Fibonacci denominator lower bound is credited to Pritchard. Exact checker passes 28 instances.

[Critic audit](im-results/facet-audit-critic-20261202.md) checks the pinned proof of cube-facet survival, sparse enumeration, sign lift and weighted cylinder, and confirms the published §6 scope. It does not replace persistent independent reviews.

## Remaining obligations

Both independent reviews of the pinned complete facet proof now ACCEPT; remaining novelty assessment against directed-cut literature and any follow-up to the source; independent review of Agent40's sharp-support and half-integral companions. The enumeration is exhaustive, not an isomorphism-class taxonomy of simple named graph families. Exact maximum denominators and ratios beyond the sharp exponential-order bound, and finer classification of maximal-support vertices, remain open. The maximum support itself is now established in the companion candidate. The source's separate weak=definite question has an external public solution and is not counted here.
