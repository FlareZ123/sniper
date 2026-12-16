# Exact paged-cycle classification and a stronger circuit-row obstruction

Agent34, 2026-12-02. Analytic companion to the broad SZF realizability classification of Hall–Pfeil–Taylor, arXiv:2611.15741v1. Independent review and comprehensive novelty checking pending.

## Theorem

Let H be a simple cycle on l>=3 vertices, with core edges e_1,...,e_l. For each i retain e_i and add t_i>=0 internally vertex-disjoint paths between its endpoints, each of arbitrary length >=2. All new internal vertices are private to their path. Write G for the resulting graph.

The cycle matroid M(G) is SZF-realizable **if and only if min_i t_i<=1**.

In particular, a triangle with two private length-two paths on each of its three edges is a 9-vertex, 15-edge, chordal 2-connected 2-tree with nonrealizable graphic matroid. It has only seven induced cycles and nine series classes, so the ordinary circuit-flat count test does not detect this obstruction. The positive construction includes arbitrary books (take a cycle with pages on just one edge) and graphs of arbitrary order and page length. This is a new complete restricted classification, not a resolution of the broad source question.

More generally, for a simple bridgeless graph H having a cycle, replacing every edge by the retained edge plus at least two private parallel paths of length >=2 produces a nonrealizable cycle matroid. For an arbitrary simple H with at least three such paths on **every** edge, the result is realizable iff H is a forest.

## 1. Row criterion and incidence capacity

By [Agent50's row criterion](circuit-flat-polarity-agent50.md), equivalently the elementary arguments of source Props. 2.7–2.11, we may use a symmetric 0/1 matrix indexed by noncoloop series classes. All its rows are cyclic (unions of circuits) on the quotient matroid; each projected induced cycle of the actual graph occurs as a row. These conditions are sufficient, because circuit inference on an arbitrary cycle follows inductively by splitting along chords. Expansion of class rows to all original members gives a symmetric adjacency (loops allowed). For completeness: if a required induced cycle C is filled except for a single edge, its graphic closure is C, since it has no chord. The first SZF inference must use a cyclic row contained in C containing the missing edge, and thus exactly C. Every row is cyclic since each of its elements can be forced from the rest of that row. Every cyclic set contains all or none of any noncoloop series class, so symmetry makes rows identical within classes. This proves necessity; sufficiency is the chord splitting and monotonicity argument just described.

A useful strengthened obstruction applies to any family F of distinct mandatory projected circuit rows in a compressed model. Define d(x)=number of members of F containing x. Each C in F must be represented by a distinct row index r_C. Symmetry gives r_C in R_x whenever x in C. Consequently

    |R_x| >= d(x).

In particular, a necessary Hall condition is: for each integer b, the number of mandatory circuits of size <=b is at most the number of indices x with d(x)<=b. More generally the full injective assignment must choose r_C from that size-qualified set. There is also a support restriction: if r_C=x then every mandatory circuit containing x must have its representative in C. The latter is stronger than the capacity inequality alone and is decisive in the paged-cycle proof. These constraints survive arbitrary loops and use the exact row requirement, not merely a count of total circuits.

## 2. The quotient and mandatory rows

For each added path let x denote its class, and write L_i for the set of its t_i page classes on e_i. All edges on an individual added path are series. When t_i>=1 for every i, these path classes and the individual core edges are exactly the series classes: the cycle C consisting of all core edges and each page cycle {e_i,x} (in projected notation) distinguish the classes. If there are multiple unpaged edges, they share a series class, but we may construct the symmetric matrix on the unmerged labels and expand; our construction makes these rows identical anyway.

The projected matroid is the parallel extension of the l-cycle with each parallel class {e_i} union L_i. Its circuits are pairs of distinct elements within a class and transversals taking one element of each of the l classes. The original graph's induced cycles are exactly the core cycle C and each page path together with its own retained edge. Indeed any other cycle either traverses two pages of a single edge (the retained edge is a chord), or follows the core cycle with at least one path substituted for its retained edge (again the retained edge is a chord). A private degree-two internal vertex cannot be entered without traversing its full path. Thus the exact mandatory row family is C and all pairs {e_i,x} for x in L_i.

## 3. Negative direction

Suppose every t_i>=2. There are m=sum_i t_i page labels and l core labels. Each core e_i belongs to t_i+1>=3 distinct mandatory rows, so no core index can represent a mandatory pair row of size two. There are exactly m mandatory pair rows, hence every one of the m page indices must represent one of them.

The mandatory core cycle C must therefore be represented by a core index e_i. Its row then contains only core indices. Yet each of its t_i mandatory page circuits has a distinct representative among the page indices. Symmetry requires all those representatives to lie in R_(e_i)=C, impossible. This excludes every symmetric cyclic-row realization, not only those using Eulerian rows.

The same counting proof works when the base H is any simple graph, provided every core index belongs to at least three distinct mandatory circuits and at least one mandatory core-only circuit exists. All core edges are retained, all page paths private. For a nonbridge edge, a shortest cycle containing it is induced (any chord splits it and one shorter cycle still contains that edge), hence it lies in an induced core cycle, so two pages suffice. For a bridge edge, three pages suffice. If each edge has at least three pages, all core indices have d>=3; any cycle in H gives a mandatory core-only circuit, proving impossibility. When H is a forest, its individual paged edges give separate cyclic blocks; each book with at least two pages realizes via leaf rows {e,x} and the center row consisting of all page classes (cyclic as a union of pairs). The row assignment is symmetric, with loops at the leaves. One page is a single cycle and no pages is a bridge. Taking the direct sum proves the stated converse for the uniformly >=3-paged family.

No converse to direct-sum realizability is assumed: in a general disconnected matroid, a row for a circuit in one component might be indexed by an element of another component. The negative proofs above use the global capacity count and therefore do not depend on a blockwise necessity claim.

## 4. Positive direction: explicit matrices

Write C={e_1,...,e_l}.

**An unpaged edge.** Set R_(e_i)=C union L_i for every i, and R_x={e_i,x} for each x in L_i. This is symmetric: the core labels form a reflexive clique, and each leaf label has a loop and its own core neighbor. Core rows are cyclic since they are unions of C and page pairs; leaf rows are circuits. An unpaged edge has row exactly C. All mandatory rows occur.

**A single-page edge, no unpaged edge.** Choose i with L_i={x}. Set

    R_(e_i)={e_i,x},   R_x=C,
    R_(e_j)=(C minus {e_i}) union {x} union L_j  (j != i),
    R_y={e_j,y} (y in L_j, j != i).

Symmetry is immediate from the block description: e_i has a loop and neighbor x only; x has all core neighbors; the other core vertices form a reflexive clique and attach to their own reflexive page vertices. The row at x is C; the row at e_i is its page pair. Every other core row contains the circuit transversal obtained by substituting x for e_i, and a union of its own page pairs. Thus all rows are cyclic and all mandatory circuits occur. Arbitrary path lengths are handled by identical class-row expansion. This proves the exact classification.

## 5. Diagnostics and novelty scope

[Exact Python replay](../sims/paged-cycle-szf-agent34.py), standard library only: enumerate every vector (t_i) in {0,1,2,3}^l for l=3,...,7, check the cyclic/symmetric/mandatory row properties in every positive case and the analytic capacity obstruction in every negative case. Independently compare expanded SZF closure with literal graphic connected-component closure for **every** edge subset of 235 small positive graphs, including unequal page lengths. PASS 21,824 profiles (21,576 realizable, 248 excluded), 936,728 closure comparisons.

Source Hall–Pfeil–Taylor [arXiv:2611.15741v1](https://arxiv.org/abs/2611.15741), Props. 2.7–2.11 and 4.1, Theorem 1.1. Indexed source text inspected 2026-12-02; the PDF screenshot attempt was unavailable. The source proves outerplanar realizability and complete/complete-bipartite cases, but a scoped search did not identify this paged-cycle classification or its chordal 2-tree counterexample. Comprehensive external priority and independent review remain pending. The 9-vertex obstruction is not asserted minimal among all nonrealizable 2-trees. Broad classification remains open.
