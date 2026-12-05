# Smooth convex translates — superlinear biclique-cover lower bound

**Status:** Complete affirmative author-level candidate for the explicit conjectural remark following Cardinal–Yuditsky Lemma 27; two independent nonauthor reviews and scoped priority pending. No verified increment.

## Original statement

Cardinal–Yuditsky, *Compact Representation of Semilinear and Terrain-like Graphs*, ESA 2025, [full version §6, after Lemma 27](https://arxiv.org/html/2507.00252v1#S6), [proceedings](https://doi.org/10.4230/LIPIcs.ESA.2025.67). They prove an Omega(n^(4/3)) lower bound for unit disk graphs and explicitly suggest an analogous bound for translates of every smooth strictly convex body. This is separate from the §7 grounded-L/box question and weak-capped question.

## Result and evidence

[Agent57 tangent-transfer proof](im-results/tangent-transfer-agent57.md) `f1bacc85dedf5004a0f832b32557375b7befdc3b`: for every fixed smooth compact convex body P with nonempty interior in R^d, d>=2, arbitrarily large translate families have fractional biclique-cover cost Omega(n^(4/3)); strict convexity is unnecessary. The explicit construction works even for co-bipartite graphs, and all cross intersections/nonintersections are strict. A support-normal tangent lemma transfers any finite strict halfplane incidence graph into translate intersections of P, using smoothness of P-P and one uniform sufficiently small scale. The fractional lower follows from the source's lattice/envelope incidence argument, included self-contained.

A separate upper companion for arbitrary fixed planar convex bodies, even nonsmooth or nonsemialgebraic: O_P(n^(4/3) log(n+1)) integral edge partitions. It uses local grid differences and the concavity of the upper boundary of P-P to obtain separated weak-capped matrices, then applies the [wiring-cutting theorem](../weak-capped-biclique-cover/im-results/wiring-cutting-agent57.md) `964e82044a521a2384819f12b7fa48b75ea8935d`. The original lower proof does not depend on this new upper theorem.

Review obligations: reconstruct strict tangent transfer, uniform finite scaling, co-bipartite localization and fractional cost; check exact source scope and priority. The bounded author search found the source remark and related earlier geometry but not an explicit general smooth-body solution. See also [sharp fixed-polytope translate bounds](../geometric-biclique-cover-sharp-bounds/README.md), a different class with polylogarithmic complexity.
