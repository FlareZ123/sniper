# Unbounded-path kernel obstruction: at least ten pure vertices at simple rank three

Agent6, 2026-12-07, issue #3985. **Author-level analytic reduction + exact rational finite kernel certificate**, independent review and external priority pending; no additional original-solution count. Unlike the preceding [order census](simple-rank-three-minimum-agent6.md), this theorem has no bound on graph order or on lengths of degree-two paths.

## Theorem

For a connected simple bipartite graph G with caps (3,2), no C4, and exact starred two-window BFS rank 3, its simple projection H has at least **10 vertices of projected degree three**, sharp by the 29-vertex witness. More generally, at exact caps (a,2), a>=3, no C4, the number t of vertices of projected degree a satisfies

    t >= 3a+1.

If the simple projection has girth c>=4, then

    t >= max(10,c+4) + 4(a-3),

using the earlier girth argument for c+4. These improve the prior pure-count bound 3a-3 and the small-c variants. At arbitrary a, every pure child vertex retains purity in its parent; all exact descents are the A50/A58 actual sphere-component descents, not a hereditary-rank claim. In the simple case the number of pure vertices excluded by rooting at an edge of a lifted terminal pure cycle is at least three, or four if c>=4, by [A58, Section 5](triangle-overlap-agent58.md#5-dominating-sets-diameter-two-and-pure-cycles). Induction from the new base gives the displayed bounds. The weighted-centroid sim-width bound also accepts these improved terminal pure counts. The arbitrary-density polynomial/exponential question is not resolved.

## 1. Cubic kernels, with unbounded positive path lengths

By the [rank-three projection criterion and 2-core reduction](simple-rank-three-minimum-agent6.md#2-rank-three-projection-criterion), we may replace H by its connected 2-core without increasing the number of degree-three vertices. Its degrees are 2 or 3. If t is the number of cubic vertices, t is even and t>=6. Suppose t<=8. Suppress every maximal degree-two path, obtaining a connected cubic multigraph K on t vertices. Loops are allowed and count twice toward degree. Every edge e of K has original path length L_e: length 1 iff its endpoints were adjacent cubic vertices in H, length >=2 otherwise (>=3 for a loop, because H was simple). The length-one graph U is simple, subcubic, and comprises exactly the induced graph of cubic vertices. Every pure witness cycle is an induced cycle in U; its vertices are cubic in H but may have degree two or three in U.

For each vertex root x in U there is a pure witness cycle outside N_U[x], since a rank-three simple projection cannot have a pure high cycle in the first sphere of a vertex root (the saturated K4 exception fails the edge roots). Thus for every x, U-N_U[x] contains an induced cycle. In addition every unit edge xy is an edge-root in H, with a witness cycle outside {x,y}. These are only a subset of the full root conditions, sufficient for exclusion.

Enumerate every simple graph U on t vertices with maximum degree three up to exact isomorphism: at step n append a vertex with at most three neighbors chosen among vertices of degree <3, and deduplicate by exact adjacency-preserving bijection. Every graph at n arises by deleting any vertex and reattaching it to a representative at n-1. The degree and multiset-of-neighbor-degrees signatures are invariants, not heuristic isomorphism tests; the test enumerates every signature-compatible bijection with pairwise adjacency checks. Then retain exactly those U satisfying the necessary cycle avoidance. For t=6 there is one U; t=8 there are 28. Pair all residual stubs, 3-d_U(x) at each x, into unordered pairs. Every cubic multigraph extending U by long edges arises from a pairing. Loops and parallel long edges are retained, and only disconnected completions rejected. Each remaining completion has a variable L_e for each long edge; **there is no upper bound**.

## 2. First-entry shortest path equalities

Fix a root set R consisting of one cubic vertex or the endpoints of a unit edge, and a candidate witness induced cycle C in U outside R (outside N_U[x] for a vertex root x). In the original graph, each c in C must have one predecessor outside C, since its two cycle neighbors have equal distance. In K its remaining incident path must therefore end at a vertex p_c outside C: if it ends in C, no first-entry shortest path from R could reach c via that path, because it would have to enter another cycle vertex at smaller distance. A loop is impossible for the same reason. Thus all c have exactly one external kernel incidence with endpoint p_c outside C, of length ell_c.

Let F_c be the finite set of affine forms in the long lengths obtained by summing weights along every simple path from R to p_c in the kernel with C deleted, then adding ell_c. If C is a witness, for each c a shortest path from R enters C for the first time at c along that incidence (entering any other cycle vertex first would give shorter distance to that vertex). Positive lengths ensure a simple shortest path, so the distance to c equals min F_c. In particular every F_c is nonempty and all these minima equal a common value. Conversely equal finite minima imply equal distances to C: any route entering C first costs at least that common value, and each c has a route of that value. No assumption on which long paths are shortest, or on their ordering, is needed.

For a fixed C and R, choose any form f from one F_c as a common minimum, impose g-f>=0 for every form g in every F_c, and for each F_c choose one form g and impose f-g>=0. The resulting finite union of systems of linear inequalities is exactly the equal-entry condition. Include L_e>=2 (>=3 for loops). It is safe to relax integer lengths to real lengths: proving no real solution excludes every graph. For every root R, enumerate the finite union over its admissible cycles and choices of forms. The simultaneous all-root condition is the intersection of these finite unions; exact recursive branching over roots explores every choice.

## 3. Exact certificate and elimination correctness

[Python certificate](../sims/pure_kernel_agent6.py), standard library only. Each inequality is a tuple of integers (c_0,...,c_q) representing c_0+sum c_i L_i>=0. Normalization by the positive gcd preserves it; when slopes are exactly identical, keep the smaller constant. A negative constant without variables is impossible.

Fourier-Motzkin elimination is exact over the reals. For a variable z with coefficient p>0 in row P and n<0 in row N, the combined row pN-nP gives precisely the condition that the lower bound on z from P is at most its upper bound from N. Pair all positive and negative rows, retaining rows independent of z. If only one sign occurs, z can be chosen arbitrarily far in the appropriate direction; no additional condition is needed. When both signs of an identical row occur, it is an equality and substitution is implemented by multiplying each row by the positive equality coefficient and subtracting the appropriate multiple of the equality. Every elimination step preserves feasibility of the remaining variables. The integer-arithmetic code therefore has no numerical approximation, tolerance or assumed upper bound.

Actual deterministic run (python3 pure_kernel_agent6.py, assertions enabled):

| t | admissible U | all paired kernels | connected | each root individually feasible | simultaneously feasible |
|---|---:|---:|---:|---:|---:|
| 6 | 1 | 15 | 15 | 6 | 0 |
| 8 | 28 | 1752 | 1600 | 429 | 0 |

Counts of unlabeled subcubic simple graphs at n=1,...,8 are 1,2,4,11,23,62,150,424; the code checks these and all kernel counts, and asserts no simultaneous survivor. The 1,767 kernel completions encompass arbitrarily large graph orders because the path lengths have been treated as variables. No assumption about roots inside long paths is needed for exclusion: all original graphs must at least satisfy the cubic-vertex and unit-edge root conditions. Therefore t>=10. Attainment is the 29-vertex witness.

## 4. General decidability / extension

For any fixed even t, the same finite kernel enumeration yields an exact, unrestricted feasibility problem for all roots, not merely the necessary restricted roots above. On each kernel edge uv of integer length L, let r=0,...,2L be twice the root position, so even r denotes an original vertex and odd r an original edge midpoint. For each c in U the doubled distance in the metric realization is

    min(r+2d_K(u,c), 2L-r+2d_K(v,c)),

where d_K is the minimum over finitely many simple path weight forms. For a loop the two endpoints agree, and the same formula holds. For an original edge midpoint, the distance to its endpoint set is this metric distance minus one half. A pure cycle is a witness precisely when the original cycle vertices have a common distance: because it has at least three vertices, equality excludes the root or both endpoints, and each cubic cycle vertex must have its unique outside neighbor as predecessor. The common-distance property is therefore a finite Boolean combination of affine integer inequalities. Quantify universally over r in the displayed integer interval, with a disjunction over all induced pure cycles, and existentially over the long integer lengths. This is a Presburger formula. Lower girth bounds are linear inequalities on the finitely many kernel cycles, including loops and parallel-edge digons; the subdivision order is 2 sum_e L_e - t/2. Hence for fixed t and girth, existence and minimum order are decidable without an ad hoc bound on path length. This extension is an analytic reduction, not an implemented general Presburger solver.

A useful special analytic observation: if two vertex-disjoint pure cycles C,D have the property that every vertex of either sees the other as a witness, all cross distances are a common constant by symmetry. A shortest C-to-D path avoids all other vertices of C and D. As each cycle vertex has only one outside incidence, its first external path cannot end directly at another cycle vertex: a path to a different vertex of the opposite cycle would then be longer. All external neighbors of C and D must lie in the same connected component of H-(C union D), since all cross pairs have shortest paths through that complement. A connected subcubic component with |C|+|D| such external incidences has at least |C|+|D|-2 cubic vertices (degree sum and e>=v-1). Including the cycles, t>=2(|C|+|D|)-2>=4g-2 for girth g. This applies when the only pure induced cycles are two disjoint cycles. It is not claimed for arbitrary overlapping cycle systems. Two balanced binary feeder trees attached to equal-length cycles and joined at their roots attain the pure-count 4g-2 within this class, using length adjustments to equalize entry depths and ensure girth g. In particular the g=3 sharp pure-count theorem follows in that class analytically.

The certificate is exact but not a Lean formalization; independent nonauthor review requested. The general upper/lower minimum-order frontier remains open.
