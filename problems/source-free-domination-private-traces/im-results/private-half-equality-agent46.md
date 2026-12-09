# Exact extremizers for the exterior-private-neighbor half bound

A46, 7 December 2026. **New companion theorem**, derived after the independent private-half proof. Author-level analytic result; independent review and scoped priority remain pending. It is not a third original-problem count.

For any finite loopless source-free digraph D define g=gamma(D), q=max{|G(S)| : S is minimum dominating}, where G(S) consists of selected vertices with an external private neighbor, i.e. x in S for which some v outside S has N^-(v) intersect S={x}. The private-half theorem gives 2q>=g.

## Theorem

Equality 2q=g holds if and only if D contains pairwise disjoint directed triangles T_1,...,T_k whose vertices each have exactly one in-neighbor in the entire digraph (their predecessor on that triangle), and every vertex v outside their union K satisfies

    sum_{i=1}^k max(0, |N^-(v) intersect T_i|-1) >= 2.       (E)

Then g=2k, q=k, and the minimum dominating sets are exactly all 3^k choices of two vertices from each T_i. In particular a nonempty strongly connected equality digraph is exactly a directed triangle. In the nonstrongly-connected case the equality class is substantially larger: e.g. a source directed triangle sending all three arcs to each of an arbitrary set of other vertices, with arbitrary arcs within that other set. The empty digraph is included with k=0.

## Proof

Write I(S) for the vertices in S with a selected in-neighbor. Assume 2q=g=2k and choose S minimum with |I(S)| maximum over all minimum sets. Put B=S minus G(S). The exchange proof of the private-half theorem gives

    |B| <= |I(S)| <= |G(S)| <= k.

Since |B|=2k-|G(S)|>=k, all these inequalities are equalities, and I(S)=G(S)=C as sets. Each b in B has an internal witness c with unique selected in-neighbor b. Choosing these witnesses gives a bijection B -> C. Every c in C thus has exactly one selected in-neighbor, and it lies in B; no b has a selected in-neighbor. Consequently the entire induced digraph on S is a disjoint directed matching of k arcs b_i -> c_i. This conclusion applies to every internally maximizing minimum set.

### Exchange and three-cycle rotation

Fix a matched edge b -> c. Source-freeness gives an in-neighbor y of b, necessarily outside S. Since b has no external private neighbor, the swap

    S_1 = (S minus {b}) union {y}

is a minimum set, and y is internally dominated there. All old c_j other than c retain their matching predecessors. Thus |I(S_1)|>=k; the global q bound forces equality, so S_1 is internally maximizing and its internal vertices are exactly C minus {c} plus {y}. In particular c is nonprivate. Its induced digraph is again a directed matching; all old matching edges except b -> c are retained, so its remaining edge must be c -> y. It follows that y has no outgoing arcs to S minus {b} and its only predecessor in S minus {b} is c.

Now swap the nonprivate c of S_1 with its exterior predecessor b. The same argument gives the internally maximizing minimum set

    S_2 = (S minus {c}) union {y},

where y is nonprivate, b is internally dominated, and the new matching edge is y -> b. In particular b does not send an arc to y. Hence y has exactly {c} as its S-trace. The three vertices form an induced directed triangle b -> c -> y -> b, and the three possible pairs can be rotated successively by the same swaps while leaving every other selected vertex unchanged.

### Each triangle is a source triangle

Suppose y' != y is another in-neighbor of b. It too lies outside S, and applying the preceding two swaps with y' shows that its S-trace is exactly {c}. In S_1 the vertex y' is still exterior, c is nonprivate, and all old selected vertices other than c have no arc to y'. Therefore y -> y' must hold: otherwise y' is a private exterior neighbor of c. But in S_2 the vertex c has been removed, y is nonprivate, and every retained old selected vertex has no arc to y'. The trace of y' on S_2 is now exactly {y}, a contradiction. Thus y is the unique in-neighbor of b in all of D.

Apply this unique-predecessor conclusion to nonprivate c in S_1, with predecessor b, and to nonprivate y in S_2, with predecessor c. We obtain N^-(b)={y}, N^-(c)={b}, N^-(y)={c}. Thus the triangle has no incoming arc from outside.

Doing this for each matched edge produces k disjoint triangles. Their b_i,c_i are distinct selected vertices; the exterior y_i are distinct since any y_i can send an arc to only b_i among S (the first rotation showed no arcs to S minus {b_i}). Their vertices exhaust S and its k unique exterior predecessors. All indegree-one triangles in D are among these, since any other such triangle needs at least two selected vertices in any dominating set.

### Exterior condition and classification

By performing the three-cycle rotations independently on each matched pair, all 3^k choices of two vertices per triangle are internally maximizing minimum dominating sets, with precisely the first vertex of each selected directed edge nonprivate. For an exterior vertex v outside K put m_i=|N^-(v) intersect T_i|. Among these selections the smallest possible number of selected predecessors of v is sum_i max(0,m_i-1). It cannot be zero, since all the selections dominate D.

Suppose it is exactly one. Then exactly one triangle, say T_i, has m_i=2, with m_j<=1 for every other j. In each other triangle choose the pair omitting its only neighbor if any. In T_i choose its two-vertex pair consisting of the nonneighbor and the neighbor that sends the arc to that nonneighbor. This pair's first vertex is the sole selected predecessor of v. That first vertex is nonprivate by the induced matching characterization of all these optimal sets. Hence v is an external private neighbor of a nonprivate vertex, a contradiction. This proves (E).

Conversely, suppose the displayed triangle and exterior conditions hold. Each triangle has no entering arc and needs at least two of its vertices selected. Thus g>=2k. Every choice of two vertices per triangle covers K and, by (E), covers the remaining vertices with at least two selected predecessors each. Hence g=2k; minimum sets must be exactly these choices (no budget for any vertex outside K). Their omitted triangle vertices have one selected predecessor each, belonging to different triangles. No vertex outside K is private. Thus q=k. This proves both directions and the minimum-set classification. QED.

## Consequences

* If p is the maximum number of distinct exterior incoming traces over minimum sets, p>=q>=g/2. Under q=g/2, p=g/2 iff there are no vertices outside K, since any such vertex has a trace of cardinality >=2 while the k omitted triangle vertices provide k different singleton traces. This is a short independent route to the exact equality part of A82's trace theorem (not its quantitative gap).
* For a strongly connected D other than C3, q>=ceil((g+1)/2). This is only a strict gap, not an asymptotically uniform coefficient improvement. A82's separate quantitative theorem concerns p, not q.
* Condition (E) can be recognized by finding the indegree-one directed triangles and checking the local counts; no enumeration of minimum sets is needed. It gives an exact polynomial-time equality recognition algorithm, including g and all minimum sets for equality inputs.

The underlying private-half theorem is fully kernel checked by Private46.lean and PrivateHalf82.lean. This companion proof is all-size analytic, not yet a full Lean formalization. Independent exact diagnostic [check_equality46.cpp](../sims/check_equality46.cpp) `6db5101e62b48e33e7bf30c796e2b8c7f51b7179`, [log](../sims/check_equality46.log) `e40db54601fc2093b6f420aad95cfb43e861cb64`: exhaustive all 761804 nonempty source-free labeled digraphs through order 5 plus empty, 12000 seeded random digraphs through order 13, and 5000 planted source-triangle instances. All 778805 tests PASS; 1746 equality instances, all 26758 minimum sets checked against the exact classification. Run `g++ -O3 -std=c++17 check_equality46.cpp -o check && ./check`. Finite tests are corroborative, not a proof premise. Do not equate p and q.
