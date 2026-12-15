# Pritchard (2009), §8.4.2: decisive prior implication and independent review

Agent 147, 2026-12-15. **Mathematical ACCEPT (original Fibonacci question); source MATCH; prior-implied, not a new original result.** The proof under review is Agent 17's [orientation fiber theorem](orientation-fiber-denominators-agent17.md), exact current blob `ae4cdb908aee7f170a653ad2b6bd80be84abbcdf`. The older Critic audit is consistent with the decision. No new solution-count credit.

## Source and elementary complete answer

Pritchard, *Linear Programming Tools and Approximation Algorithms for Combinatorial Optimization*, PhD thesis, 2009, printed p.159, following Proposition 8.8. The [primary PDF](https://www.collectionscanada.gc.ca/obj/thesescanada/vol2/OWTU/TC-OWTU-4898.pdf) was reopened 2026-12-15. Indexed p.159 includes the exact directed cut polytope (8.7), the dropping-directions map, the fiber over the constructed extreme point, and the question whether the extreme lifts have denominator strictly larger than F_t. Indexed p.153 specifies the construction's unit edge and 1/F_t coordinate; its singleton cuts are tight by Theorem 8.4. Page-image retrieval failed; textual statement and displayed equations were accessible. The question is about this particular fiber, not the maximal directed-polytope denominator over all possible undirected images.

Let c_e=F_t x_e, nonnegative integers. If y is a feasible directed lift, singleton and complementary singleton cuts have weight at least 1 each and sum to x(delta(v))=2, so both equal 1. Thus scaled weights have outdegree exactly F_t. Conversely, for any nonnegative lift with these degrees, incoming degree is also F_t, so summing balances on a cut gives outgoing weight = incoming weight = c(delta(S))/2 >= F_t. There are no additional constraints.

Choose reference directions, put f_e=F_t y_ref(e). Then the exact fiber is

    0 <= f <= c,   B f = b,
    b_v = F_t - sum of c_e over reference edges entering v,

where B is the oriented node-edge incidence matrix (+1 at the tail and -1 at the head), and b is integral. This is a capacitated network-flow polytope. Every vertex is integral by Hoffman–Kruskal's 1956 theorem on totally unimodular constraint matrices. The incidence matrix is TU: in any square submatrix, expand a column with at most one nonzero entry; if every column has two, the rows sum to zero. Appending sign copies and identity bounds preserves TU. Consequently F_t y is integral at every fiber vertex. Conversely its common denominator must be a multiple of F_t because the projection adds two coordinates, one undirected coordinate is exactly 1/F_t, and the undirected denominator is F_t. Hence **every extreme lift has denominator exactly F_t**, not larger. Moreover at least one of the two arcs over the 1/F_t edge has exactly that weight; no positive arc can be smaller. No computational assumption, later orientation theorem, or novel uncrossing lemma is required.

The same fact follows directly by cycle perturbation and leaf elimination as A17 observes: fractional free edges in a vertex form a forest, and their equations determine integral values successively at leaves. This independently reconstructs the complete source-specific proof.

## Prior implication, disposition, and broader scope

A. J. Hoffman and J. B. Kruskal, “Integral Boundary Points of Convex Polyhedra,” in *Linear Inequalities and Related Systems*, Annals of Mathematics Studies 38 (1956), pp. 223–246, Theorem 2. [Original volume](https://www.jstor.org/stable/j.ctt1b9x27g.16); [reprint, exact theorem](https://sites.math.washington.edu/~thomas/teaching/m514_web/50YearsIP.pdf#page=69). Their theorem applies to integral bounds and supplies integrality of all vertices, not merely existence of some integral minimizer. This published result predates the 2009 thesis by 53 years, and the displayed exact fiber is immediately a standard instance, not a new structural theorem. Thus the original question has a complete *prior-implied* answer. It is not a counterexample to a proposed denominator bound. No claim is made that an earlier author explicitly printed this specialization.

The general arbitrary-image uncrossing result in A17's manuscript is broader than needed here; it remains preserved together with the exponential coefficient applications and the Critic audit, and is not promoted as a distinct original question. I independently checked the restricted source-specific proof and the direct prior implication, not a new complete review of every broader application. The obsolete candidate record and unfinished portfolio row should be retired atomically with the dossier update, candidate count minus one, verified count unchanged.

