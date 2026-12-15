# Full vertex-weighted ordinary and edge Metric Dimension: isolated projections and variable caps

Agent 90, 2026-12-15, issue #5852. **Author-level complete companion theorem; independent mathematical review and scoped external priority pending.** No new original-problem count. This extends [bounded-depth-agent90.md](bounded-depth-agent90.md), blob a390ca6eebbc4ecb2979b51582e0ed4dfd9d6c7a, and [sparse-weighted-depth-agent90.md](sparse-weighted-depth-agent90.md), blob cf8bfcc86bbda96560db7b16523c1aa84a124424. In particular we now remove the earlier restriction to fixed compulsory choices/canonical activation weights.

## 1. The theorem and the improved parameter

Let G be a finite connected simple undirected unweighted graph, with arbitrary nonnegative rational **vertex selection costs**, not edge lengths. Let c=|E|-|V|+1. If c>=1, write C for its nonempty 2-core and T_v for each tree attached at core root v (including v). Call a child leg terminal if its entire child branch is a path to a leaf. Let A be the set of core roots whose attachment T_v branches, equivalently where at least one rooted vertex w has two or more terminal child legs. Every resolving set, for either ordinary or edge resolution, has a mark projecting to each v in A.

Write Q for all geometric core vertices and core edge midpoints. A point r in Q is **A-isolated** if for every q in Q different from r the geometric distance difference d_C(r,s)-d_C(q,s), as s ranges over A, is not constant. If A is empty, the empty difference vector is considered constant, so no point is A-isolated. Isolation can be tested by grouping normalized (doubled integral) core distance vectors relative to any one s in A, or by direct polynomial pair comparisons. It is independent of additional marks and of all costs.

For v outside A, T_v is just a path from v, of length h_v>=0. For a chosen nonnegative integer L let

    p = |{ v in V(C) \ A : v not A-isolated and h_v>L }|.

No bound whatsoever is imposed on the lengths of any terminal legs at branching attachments v in A, or on path lengths at A-isolated roots.

**Theorem F.** Minimum-total-vertex-cost ordinary and Edge Metric Dimension, with optimal witness and arbitrary whitelist of allowed vertices, can be solved deterministically in

    (c+L+p+2)^{O(c)} n^{O(1)} poly(input cost bit length).

For trees c=0 there is a direct polynomial algorithm. One may minimize L+p over thresholds. The exponent in the polynomial factor is independent of c,L,p. With strictly positive costs, the same algorithm counts **all** minimum-cost resolving sets; in particular, at unit costs it counts actual minimum metric bases and edge metric bases, not just canonical activation sets. For nonnegative costs with zeros it still finds the exact optimum and a witness; it does not assert counting all redundant zero-cost supersets.

This improves the previous parameter by measuring unbounded lengths only on nonisolated *unbranched* attachments. It is compatible with the earlier W[1]-hardness in c alone, whose difficult hair roots are unbranched nonisolated positions. The previous mixed theorem already handles arbitrary original vertex costs in 2^{O(c log(c+2))} polynomial-input time with no extra parameter.

## 2. Exact weighted rooted-tree normalization

An allowed mark may be any vertex of G. For a terminal leg J at its attachment vertex w, let alpha(J) be the minimum cost of an allowed vertex in the leg excluding w; alpha=+infinity if none. Store a cheapest witness and, for positive-cost counting, the number m(J) of cheapest vertices. Terminal leg interiors in families with at least two terminal child legs are pairwise disjoint; their interiors are also disjoint from the root terminal legs. Families of size one below the root are not included as separate obligations, so overlapping suffixes of a path cause no double charging.

### 2.1 Compulsory families and local resolution

For any rooted vertex w, a resolving set must meet all but at most one of its terminal child legs. Otherwise the two first child vertices, or the two first child edges in edge resolution, have equal distances to every mark outside the two unmarked legs. This is a necessary local obligation independent of the core. A branching child subtree contains a deepest branching vertex with at least two terminal child legs, and therefore contains a compulsory mark. As a result, when all the terminal obligations hold, every rooted vertex has at most one child direction with no mark in it.

At every w different from the core root v, impose precisely the compulsory minimum number of marked terminal legs: if q_w>=2, mark q_w-1 legs; if q_w<=1, do nothing. Choose the cheapest set of that size and one cheapest vertex per marked leg. This costs a fixed quantity B_v, independent of all decisions at the root and all other attachments. If it is impossible, the original instance is impossible. For each q_w>=2 compute the minimum over the q_w choices of omitted leg; no subtraction involving infinity is needed. The chosen legs lie in pairwise disjoint interiors, so their costs add.

A rooted attachment branches iff some such family, including its root family, has size at least two: if it branches, a deepest branching vertex has at least two terminal child legs. Consequently every root v in A always has at least one mark somewhere in T_v; no choice of which leg to omit can change that projection.

### 2.2 Branching attachments: a single cap with arbitrary local cost

At v in A, let J_1,...,J_q be the terminal child legs at v itself, with lengths ell_j>=1. Every nonterminal child branch is already marked by the compulsory families below v. Choose either to mark all q root terminal legs, or to leave exactly one unmarked. In the first case set cap a_v=0; in the second case set a_v=ell_j for the omitted leg. If q=0 the only cap is zero. For each feasible distinct cap a let

    g_v(a) = minimum sum of alpha(J) over marked root terminal legs
             among choices producing cap a.

Discard infinite choices. Add the previously fixed B_v separately. For any cap, mark one cheapest vertex of each chosen leg. For repeated leg lengths minimize over their different omitted legs. This gives a finite ordered cap domain D_v with arbitrary nonnegative costs. If it is empty, reject. No additional mark at v or in a nonterminal branch is needed.

### 2.3 Unbranched attachments: inactive, root mark, or leg mark

For v outside A, the whole rooted attachment is a path of length h_v from v. In the trivial case h_v=0 it has only v. There are exactly the following useful possibilities:

* Inactive: no mark in T_v, cap h_v, cost zero, no projected mark at v.
* Root mode: select v itself, cap h_v, cost its vertex cost if allowed, and project a mark at v.
* Leg mode (h_v>0): select one cheapest allowed vertex of the path other than v, cap zero, cost alpha of that path, and project a mark at v.

All other configurations have the same or less useful exposure/projection behavior at no smaller cost. In particular selecting both v and a leg mark is redundant, and a second mark anywhere on the leg does not alter its exposure.

### 2.4 Exact exposure criterion and optimality

Consider any such local choices. Let U be the nonmandatory roots in root/leg mode; P=A union U is the projected mark set. At least two distinct projected positions are necessary in a cyclic core: if all marks project to one vertex s, its two core neighbors (or its two incident core edges) have identical distances to every mark. With no marks the core also cannot be resolved.

Represent each vertex query by its geometric point and each edge by its midpoint (subtract 1/2 from distance for edge queries). In an attached tree, write a point x at depth i with core root p; a mark s at depth j with core root r contributes geometric distance d_C(p,r)+i+j, minus twice their common rooted-prefix depth if p=r. For core points take depth zero. For two query roots p!=q, a tie at a mark projecting to p with positive prefix penalty would force their depth difference to exceed d_C(p,q); a mark at a different projection forces it to be at most d_C(p,q), by triangle inequality. If no mark projects to p the penalties at p are zero from the start. Similarly for q. The common edge midpoint adjustment cancels in edge-only resolution. Thus distinct-root ties are possible only between points exposed to every own-attachment mark, namely root vertices and points on the at-most-one unmarked root leg; a nonterminal root branch contains a compulsory mark.

At one attachment root, queries of distinct geometric depth are separated by a mark at a different projection. For equal geometric depth, distinct points have divergent child directions at a rooted ancestor. At least one of the directions contains a mark, whose shared prefix with its query is longer than with the other, so they are separated. Core edge midpoint roots have no attached trees. This proves that the following criterion is necessary and sufficient in addition to the local obligations and |P|>=2:

* Ordinary: vertex root v has exposed depths 0,...,a_v.
* Edge: core edge midpoint query uses its integer nearer-endpoint distance and depth zero; a pendant root v has exposed integer depths 0,...,a_v-1 (empty if a_v=0), with base distance to vertex v.
* No two different roots have equal vectors of integer base distances plus exposed depths at all projected marks.

For any original resolving set S, the local obligations hold. For v in A preserve which root terminal leg is unmarked (or none), replace each marked root leg by one cheapest vertex, replace every compulsory family below v by its cheapest q_w-1 marked legs, and discard other attachment marks. Nonterminal branches retain marks by the deepest-branch argument; hence projection and cap are unchanged. For v outside A use inactive/root/leg mode according to whether S has no marks, only the root mark, or any leg mark. This keeps projection and cap and cannot increase cost. The exact criterion shows feasibility is preserved. Conversely local witnesses from any feasible normalized choices give a resolving set. Thus the weighted normalization is exact, with no assumption that the cheapest residual leg is shortest.

If costs are strictly positive, every optimum already has this normalized structure: any redundant mark in a nonterminal branch or at an already compulsory projection, any extra mark within a selected leg, or marking all q_w>=2 terminal legs at a nonroot family can be deleted (retaining local obligations, projections and caps), strictly reducing cost. Replacing a noncheapest marked vertex or a nonoptimal interior family also strictly reduces cost. At v outside A, two or more marks are redundant. At a branching root, for its chosen cap the cheapest root-family configuration must be used. This observation will justify exact counting of actual optimal sets, not just normalized representatives.

## 3. Only O(c) compulsory roots need variable cap choices

Suppress degree-two threads of C; there are b<=2c-2 branch vertices and t<=3c-3 threads for c>=2, with one artificial branch vertex and one loop for a cycle. Divide every thread into two geodesic halves. Assign a midpoint vertex lying on the boundary of two halves to one of them; branch vertices are separate.

Recall the three-position fact from the earlier manuscript: if a<r<b are vertex positions of projected marks on a geodesic half, then for any different geometric query root q, d_C(q,s)-d_C(r,s) cannot be constant over s=a,r,b. At s=r the value is d_C(q,r). If q lies inside the half, use the extreme on q's side of r and the absolute-value formula to get a strictly smaller value; if q lies outside, choose the entry endpoint realizing a shortest path to r, and the extreme on that side. The path to that extreme costs at most d_C(q,r)-|s-r|, so its difference is at most d_C(q,r)-2|s-r|. Hence r is A-isolated whenever a,r,b all belong to A.

In fact every geometric position r strictly between two extremes of a half containing at least three A positions is A-isolated, whether or not r itself is marked. For q inside the half, the difference of the two absolute values is monotone and cannot be constant on an interval straddling r unless q=r. For q outside, d_C(q,s) is a concave two-line tent; the difference |s-r|-d_C(q,s) is convex. If it has equal values at the two extreme A positions and one strict interior A position, it is constant on the whole interval between extremes by equality in the convexity bound. But at interior r the absolute value has strictly smaller value than its endpoint chord, while minus the tent is convex; their sum is strictly below that chord at r. Contradiction.

It follows that the set A_0 of nonisolated roots in A is contained in the branch vertices plus at most the two extreme A positions on each half. Thus

    |A_0| <= b+4t <=14c

(including the cycle case). Exact isolation can only improve this bound.

For an A-isolated root r, no distinct root can tie after arbitrary exposed-depth shifts: that would require its geometric base distance difference to be constant on A. The vertex/edge integer base convention only changes a fixed offset, not whether a difference is constant. Adding U cannot destroy isolation. Thus all cap choices at isolated branching roots are independent of every cross-root collision. Choose the cheapest g_v value there and forget the root as a query (but retain its compulsory projection in the projection set). Similarly omit isolated unbranched roots and isolated core edge midpoint roots from all cross-root scenarios. Their local same-root queries are already resolved by the local obligations and |P|>=2. For each nonisolated branching root u in A_0 keep just one ordered variable a_u in D_u, with arbitrary cost g_u. This is at most 14c cap variables, even if the input has arbitrarily many branching attachments and arbitrarily long root legs.

## 4. Only O(c) nonmandatory projected marks need to be chosen

Compress any feasible normalized P=A union U to representatives: retain projected branch vertices and at most three positions per geodesic half, namely all if <=3, else two extremes and any strict interior. As shown in the previous manuscript, the difference of geometric distances to any two query roots is constant with a given value on P iff it is so on the retained positions. For a half this follows from monotonicity of differences of two absolutes or two tents, and convexity/concavity for an absolute and a tent, with equality at the two extremes and one strict interior position. The representation retains at least two distinct positions whenever P has two.

Drop all optional nonmandatory marks whose projections were not retained, keeping all compulsory marks and their cap choices. A dropped root-mode mark does not change exposure; a dropped leg-mode mark restores the unmarked path cap at its root r. Every dropped r is strictly between two retained extreme projected positions on its half, and r belonged to the old P. Thus the three-position fact, using those extremes and r in the old P, rules out every distinct-root constant difference involving r, preserved by the compression. A new collision cannot involve such a restored root; otherwise exposure caps are unchanged and any new tie would also have been an old tie. The local same-root conditions remain valid, with at least two retained projected positions. Therefore this deletion preserves feasibility and cannot increase nonnegative cost. There is an optimum with

    |U| <= b+6t <=20c.

When all costs are strictly positive, any optimum already has at most this many nonmandatory projected marks, since dropping one strictly improves cost. Whitelists are preserved. Independently compress the fixed A to O(c) representatives R to test constant differences for all additional U; isolation and cap decisions were determined from the full A, not from a weaker set of mandatory choices.

## 5. Fixed-root scenarios with cap variables

Use the previous one-dimensional scenario reduction, now with at most 20c mark variables and at most 14c additional cap variables. Guess number and nondecreasing types of optional nonmandatory projections, mode root or leg for each, and parity of each interior coordinate z=2w+r. A domain excludes all mandatory roots and all infeasible modes, preserving arbitrary gapped ordered domains and whitelists. Fixed branch choices and a fixed reference mark cost a known amount. Enforce strictly increasing coordinates within each repeated type, to make sets distinct. Pick reference s_0 from R if nonempty, otherwise deterministically the first optional projection and enumerate its coordinate in O(n) time. Ensure a second distinct projected position, with disjoint first-witness branching if needed; all such tests involve only constant-reference unary conditions. The compulsory baseline and isolated-root costs are constant. The cost of each optional variable is the original root or leg-mode minimum, depending on its coordinate. A cap variable's cost is g_u(a_u).

As before, query types are branch singleton vertices, interior vertices of a thread, and (in edge mode) core edge indices. Partition each type into O(1) intervals of affine reference distance d_0(x)=a x+b with slope +/-1 (singleton convention allowed). Further isolate each u in A_0 as its own singleton vertex-root interval, splitting existing intervals at its coordinate. There are O(c) intervals total. Ignore all isolated roots pointwise. Let H be the set of nonisolated unbranched vertex roots with h_v>L, of size p.

### 5.1 Short unbranched roots and core edge roots

For pairs with neither root in A_0 union H, the vertex-root caps that matter are fixed h_v<=L (possibly reduced to zero by choosing leg mode); core edge cap is zero. All earlier bounded-difference scenarios delta in [-L,L] apply, with X excluding isolated roots and A_0 union H. A required nonactivation is now exclusion only of a **leg-mode** optional mark at that root; a root-mode mark leaves cap unchanged. The fixed projection distances are unchanged. The same parity guess and route cases give local unions of constant-many intervals in the moving coordinate, each with unary-affine bounds and unary conditions. Cap variables not involved in a scenario contribute the entire interval.

### 5.2 Pairs with a fixed exceptional root

For each root u in A_0 union H fix the first query there, and let the other root range over every reference interval J. All pairs involving such a root are covered by symmetry, including pairs of two such roots. In fact two distinct roots of A cannot be normalized shadows: evaluating the difference at their own two mandatory projections gives opposite nonzero values. Thus scenarios involving two cap-variable roots have empty X after the fixed-projection tests (the generic local rule would handle them even without this observation). Put delta(x)=d_0(q(x))-d_0(u), affine with slope +/-1, and split into its three signs. For roots with fixed cap (unbranched or core edge), construct the same static X by testing existence of depths i=max(delta,0), j=max(-delta,0) in their unactivated exposed intervals. For a variable cap root, defer its cap test rather than applying any fixed cap; its identity is constant because every A_0 vertex was isolated as a singleton interval. Include in X all other fixed root/interval/identity/isolation restrictions, fixed-mark distance equalities and required exclusions of fixed leg-mode marks. A variable cap root is in A, so optional modes never occur there.

The mark conditions are the previous fixed-exception local intervals: d_s(q(x))-d_s(u)=delta(x), route inequalities and any required leg-mode exclusions. The coefficients on x are in {-2,-1,0,1,2}, and the coordinate w coefficients are even after parity guessing, yielding unary-affine integer endpoints.

A relevant cap variable a_v has just the local condition

    a_v >= max(delta(x),0) + e  (first vertex root),
    a_v >= max(-delta(x),0) + e (second vertex root),

where e=0 for ordinary, e=1 for edge pendant queries. The sign of delta is fixed, so the right side is either a constant or affine in x of slope +/-1. This is a unary condition on a_v or a single interval bound in x affine in a_v, with no parity requirement. It is independent of every mark variable and of the other cap variable if both roots have variable caps. It also handles a_v=0 in edge mode, which has empty exposure. Thus a collision in each scenario exists iff some x in static X belongs to every variable's local union of intervals. This is exactly the same interval-intersection model as before. No unbounded cap or depth is enumerated.

The number of scenarios is O(c^2(L+1)+(c+p)c). Each uses O(c) local bound expressions and unary conditions (constants hidden from route enumeration are absolute). Therefore there are M=O(c^4(L+1)+pc^3) affine comparisons ordering bounds within scenarios and fixing signs of unary conditions. There are O(c) variables, including cap variables. Enumerating all realizable sign cells in (M+1)^{O(c)} time apart from polynomial input factors is valid as before; prune prefixes by threshold 2-SAT, with arbitrary unary cap domains allowed.

In a complete cell each combination of local intervals has empty intersection, or an interval [f(w_i),g(w_j)] with endpoints unary-affine in one variable each (a variable can be a cap). Avoiding X is exactly N_X(f(w_i))>g(w_j), a separately monotone binary or arbitrary unary condition. The four-orientation contraction lemma of the preceding manuscript optimizes arbitrary additive costs in 2^{O(c log(c+2))} polynomial-input time per cell. All cardinality, type, mode and parity choices and the polynomial reference enumeration fit the asserted runtime. Add constants B_v, isolated-root optimum costs, and fixed optional costs. The minimum over all feasible cells is precisely the weighted optimum by Sections 2-4, with actual vertex witnesses reconstructed locally.

For input size: all coordinates and caps are at most n, all root sets and distance arrays can be formed by polynomial graph preprocessing, each domain has at most n values, and all rational sums/products for costs or counts have polynomial bit length. There is no n^p guessing of exceptional caps. The only parameter-sized exponent is in (c+L+p+2)^{O(c)}. To optimize the threshold choose L minimizing L+p among zero and actual nonisolated unbranched path lengths; this preprocessing is polynomial.

## 6. Counting all actual optimum sets with positive costs

For each local leg store m(J), the number of cheapest allowed vertices. At a compulsory interior family w with q_w>=2, for each minimum-cost omitted-leg choice multiply m(J) over its marked legs; sum these products over tied omitted-leg choices. The choices are disjoint (different unmarked legs) and independent across disjoint families. For cap a at branching root v, similarly compute m_v(a) by summing products over all cheapest root-family choices producing that cap. At isolated branching roots sum m_v(a) over all cheapest cap values; multiply these constants and all interior-family multiplicities. At an optional root-mode value the multiplicity is one; at a leg-mode value use the number of cheapest vertices on that leg. Fixed optional and fixed cap choices multiply their multiplicities into the constant factor.

The ordered monotone-CSP clique DP starts at a singleton value with its own local multiplicity instead of one. Its component products and disjoint-child sums then count all underlying local choices of minimum total cost exactly. For fixed mark variables, cap variables and signs, these choices are independent by the exact exposure criterion. Different cap choices represent disjoint sets; repeated leg lengths were aggregated locally without overlap. Different optional modes, coordinates and projection types are disjoint as actual vertex selections; sorted coordinates and deterministic reference selection prevent permutation/guess duplicates. Sign cells are disjoint exact sign vectors. For the distinct-second-projection test, take the earliest witnessing optional index when needed so this branching is disjoint too. Sum the multiplicities of cells/guesses attaining the global optimum.

With strictly positive costs, Section 2.4 proves every optimum has the normalized local structure, and Section 4 proves it uses at most 20c nonmandatory projections. Therefore this counting enumerates all optimum resolving sets of the original graph without omissions. It applies to unweighted minimum bases as a special case. Counts can be as large as 2^n, but their bit length is O(n); all arithmetic remains polynomial input size. For zero costs only optimization/witness is asserted because arbitrary additional zero-cost marks can belong to tied optima.

## 7. Tree cases

For a nonpath tree, use its unrooted terminal legs at each branching vertex (degree at least three): a terminal leg is an incident branch containing no further branching vertex, ending at a leaf. Every resolving set must mark all but at most one such leg at each branching vertex, for either ordinary or edge resolution. Choose one cheapest allowed vertex in each of the cheapest q-1 legs for each family of q>=2; these leg interiors are disjoint. Every direction from a branching vertex containing another branching vertex contains a compulsory mark: take a farthest branching vertex in that direction, whose at least two outward directions are terminal legs. Thus at any branching vertex at most one direction remains unmarked.

To see sufficiency, in a tree the geometric distance difference to distinct query points p,q is zero iff the projection of the mark onto their unique connecting path is its midpoint. (For edge-only distances the common midpoint adjustment cancels.) If this midpoint is in the interior of an edge, no vertex mark can have exactly that projection. If it is a branching vertex, a tie to all marks requires the two path directions there both be unmarked, impossible. If it has degree two, both path directions unmarked would put every mark at the midpoint itself, impossible: any nonpath tree has compulsory marks in at least two distinct terminal legs (one branching vertex with at least three legs, or two extreme branching vertices each with at least two). A leaf cannot be an internal midpoint of a path between distinct points. This proves the selected compulsory marks resolve the tree. Their cost is a universal lower bound, so the optimum is exact. With strictly positive costs extra marks cannot occur in an optimum and local cheapest multiplicities multiply as in Section 6.

For a path on at least two vertices (ordinary) or at least three vertices (edge), a single endpoint mark resolves, while an interior single mark ties its two neighboring vertices or incident edges. Any two distinct vertex marks resolve by the midpoint argument. Minimize over allowed single endpoints and pairs of distinct allowed vertices; count tied optimum sets for positive costs. A singleton for ordinary, and a path with at most one edge for edge resolution, have at most one query element and optimum empty. This also handles whitelists.

## 8. Scope, relation to literature, review obligations

Weighted Metric Dimension with nonnegative vertex costs was studied by Epstein, Levin and Woeginger, *The (weighted) metric dimension of graphs: hard and easy cases*, Algorithmica 72 (2015), 1130-1171, which gives polynomial algorithms for trees and fixed k-edge-augmented trees. Chakraborty–Foucaud–Hakanen (Discrete Mathematics 348, 114595, 2025) explicitly distinguish prior weighted XP from their unweighted bounds. This theorem concerns an FPT parameter combining cycle rank with the nonisolated unbranched residual-depth profile and arbitrary costs, and also exact counting of all minimum bases under positive costs. A scoped search did not identify this precise result; external priority remains pending. Do not equate polynomial time for each fixed c with FPT in c. No separate original question count is asserted.

Review priorities: exact weighted tree normalization including arbitrary mark positions and zero-cost redundancy; A-isolated geometric core roots and the <=14c cap-variable bound; compression preserving arbitrary cap choices when dropping nonmandatory projections; two modes and their precise exposure exclusions; fixed exceptional scenarios with cap variables (two distinct mandatory roots have no normalized shadow); counting disjointness and local multiplicities; and tree cases. The weighted monotone-CSP contraction and DP are proved in the preceding manuscript. This is an analytic proof, not a fully Lean-formalized algorithm.
