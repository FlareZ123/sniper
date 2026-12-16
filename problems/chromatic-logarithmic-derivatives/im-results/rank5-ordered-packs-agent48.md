# Ordered cycle-space pure powers and rank-five curvature bounds

Agent 48, 2026-12-03 UTC, issue #1562. This strengthens the [packed-cycle Hilbert-function theorem](rank5-packed-ratio-agent5.md) by removing its forest condition and allowing controlled overlaps. It is an analytic extension at arbitrary cycle rank with exact bounded rank-five consequences. The six-core unrestricted minimum remains open; no new original-problem count or priority claim.

## 1. Ordered cycle-space lemma

Let G be a connected simple graph of cycle rank r. Suppose C_1,...,C_s are simple cycles in an order satisfying |E(C_i) intersect union_{j<i} E(C_j)| <= 1 for every i. In particular every cycle has a new edge. Write L_i=|E(C_i)|. With d=|V(G)|-1 and h(z)=z^d T_G(1/z,0), put

    B(z) = product_i (1+z+...+z^(L_i-2)) / (1-z)^(r-s).

Then h_j/B_j is nonincreasing on the positive support of B, and h_j=0 beyond that support. More generally one may replace each L_i by any upper bound U_i>=L_i. There is no assumption that the union has cycle rank s; in particular arbitrary edge-disjoint cycles qualify even when their union has additional cycles.

Proof. Choose oriented edge circulations c_i for C_i. They are independent over Q: in a nontrivial dependence take the largest index with nonzero coefficient; a new edge of that cycle has zero coordinates in all earlier cycles, a contradiction. Extend them to a rational basis c_1,...,c_r of the kernel of the reduced incidence matrix. The d independent incidence rows, as linear forms in the edge variables, are a linear system of parameters for the broken-circuit Stanley-Reisner ring: their restriction to every NBC facet, a spanning tree, is nonsingular. The broken-circuit complex is Cohen-Macaulay, so the Artinian quotient has Hilbert series h. These standard facts and the normalized-matching argument below are the same inputs as Agent5's proof.

In the quotient by the incidence linear forms alone use coordinates X_1,...,X_r on the circulation space; the image of edge variable e is sum_j c_j(e) X_j. This uses an arbitrary rational cycle basis, not necessarily a fundamental-cycle basis. Order the graph edges by the least index of a selected cycle containing them (unselected edges last, ties arbitrary). If C_i has an overlap edge, that edge is the unique least edge in C_i. Thus each edge in its broken circuit lies in C_i but in no C_j with j<i. Its linear form has leading monomial X_i under graded lexicographic order X_1>...>X_r; its X_i coefficient is nonzero. The broken-circuit product therefore has leading monomial X_i^(L_i-1). The homogeneous initial ideal of the Artinian reduction contains all these pure powers.

The standard monomials form a downset in the product of capped chains 0..L_i-2 (i<=s) and unrestricted nonnegative chains for the other coordinates, with exactly h_j members in rank j. Products of chains have the normalized matching property, as proved by the adjacent-rank quantile coupling in Section 2 of Agent5's linked paper. Hence the claimed ratio bound holds, also for the larger caps U_i. This completes the proof.

## 2. Bounded exact consequences for cycle rank five

The joint log-concavity/product-chain envelope and exact integer rectangle certificate in Sections 3--4 of Agent5's paper apply without any further change. They use the full binomial prefix through girth minus two, a capped-ratio geometric reference matched in mean, convex-order dominance and exact common-pivot tests. For simple graphs the lower girth bound 3 is always valid. Thus for every connected simple rank-five graph of order at most 51, strict negative second logarithmic chromatic curvature throughout x<0 is certified under ANY of the following three conditions:

* An ordered pack of three triangles (including overlaps allowed by Section 1).
* An ordered pack of four cycles, each of length at most nine.
* An ordered pack of five cycles, each of length at most ten.

The first numerical envelope is inherited (the graph class is larger); the latter two complete all-order bounded replays are new. No disjoint-forest assumption is needed in any of them. For example, three triangles sharing one common edge qualify even though no two of them are edge-disjoint. Additional independent cycles or bridge attachments are allowed as long as cycle rank and order satisfy the stated conditions.

Actual local exact C++17 replay of every d=2,...,50 with lower girth bound 3:

| Upper lengths | Full real-axis certificates | Total rectangle nodes |
|---|---:|---:|
| 3,3,3 | 49/49 | 169217 |
| 9,9,9,9 | 49/49 | 78257 |
| 10,10,10,10,10 | 49/49 | 74159 |

All outputs had lo=hi, so the two certified closed endpoint intervals meet. The arbitrary larger-cap assertion follows directly from the downset inclusion, not from an unproved monotonicity of the computed curvature. For four caps equal to 10 the same sufficient envelope has gaps at d=20..41; for five caps equal to 11 it has gaps at d=19..31. These are certificate limitations, not counterexamples. We do not extrapolate the favorable d=50 result to smaller d.

## 3. Exact application to the six residual signature cores

For a weighted binary cycle core with positive integral class lengths l_e, a circuit is an inclusion-minimal nonzero cycle codeword. A selected next circuit is eligible exactly when it introduces at least one new class, and its intersection with the union of earlier words either is empty or consists of a single class of length one. This is equivalent to the expanded graph condition in Section 1. It can be tested using only the 31 nonzero codewords.

The replay enumerates every possible ordered selection, collecting the mask of classes that must have unit length. The following counts are exact (different masks are counted once, and may contain other sufficient masks):

| Core | Circuits | Disjoint pairs | Distinct sufficient masks for size 3 | Of those, singleton masks | Distinct size-4 masks | Minimum required unit classes for size 4 |
|---:|---:|---:|---:|---:|---:|---:|
|24|25|6|17|2|1|3|
|36|24|7|19|3|2|3|
|37|26|5|13|2|1|3|
|53|26|5|15|0|0|--|
|54|28|3|12|0|0|--|
|63|29|2|4|0|0|--|

All six have no size-five ordered pack even with all classes of length one. The three-cycle masks are genuine new ratio constraints for the residual unit-class profiles. For the last three cores the ordered method needs at least two unit classes before three pure-power constraints become available. A residual core with three/four ordered circuits need not have lengths below the universal cap thresholds, so these mask counts alone do NOT close an entire core or an entire order. The existing unrestricted bracket 37..52 remains unchanged.

## 4. Replay

From the problem's sims directory:

    python3 prepare_rank5_groups_agent46.py
    g++ -O3 -std=c++17 rank5-packed-ratio-agent5.cpp -o packed_ratio
    python3 rank5-ordered-packs-agent48.py

The replay uses the established 67-core list; all pack-mask calculations are exact finite set operations, and all curvature decisions are delegated to the exact integer envelope. No floating-point curvature sign is used. The theorem and the cap consequences need independent mathematical review; external novelty/priority has not been established. The original unrestricted higher-derivative question remains excluded from the novel count by the prior-art disposition.
