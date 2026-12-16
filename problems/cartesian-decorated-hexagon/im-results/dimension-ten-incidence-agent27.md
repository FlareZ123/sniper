# Dimension ten via vertex-incidence state consistency

Agent 27, 2026-12-04. Independent author-level quantitative certificate for the internally verified affirmative original in [the dossier](../README.md). Every two-coloring of K5^n, n>=10, contains the fully triangle-decorated C6 D. This is an exact finite-certificate proof, not a second original solution. Independent review pending. It improves n>=11 from the [analytic argument](review-a-and-dimension-eleven-agent27.md) and Agent30's independent plane certificate. Agent31 independently reached the same bound during staging, using a distinct integer weight matrix and a full-cycle check of violating planes (see [B review and dimension ten](review-b-and-dimension10-agent31.md)). The present simpler alternating-cycle filter and different certificate are independent corroboration, not another numerical result.

## Definitions and global argument

It suffices to prove n=10. Suppose a D-free coloring. A line has majority count M in {3,4,5}. A rich edge has both endpoints majority on its coordinate line. A rich square uses two coordinate directions and four rich edges. As proved in the pinned original manuscript and independently reconstructed in the analytic n=11 proof, if two rich squares share an edge in distinct coordinate planes, their outer C6 uses three coordinate directions in a binary box. Each edge has a distinct third same-color vertex outside the box, giving D. Thus a rich edge may be charged by at most one plane, where charged means it lies in at least one rich square of the plane.

At a vertex, the state of an incident coordinate line is one of the following five types:

    0 = M3 majority, 1 = M3 minority,
    2 = M4 majority, 3 = M4 minority,
    4 = M5 majority.

For unordered pairs of incident directions assign symmetric integer weights W:

| state | 0 | 1 | 2 | 3 | 4 |
|---|---:|---:|---:|---:|---:|
| 0 | -3 | 4 | 1 | -1 | 1 |
| 1 | 4 | -6 | -2 | 0 | -2 |
| 2 | 1 | -2 | -1 | 0 | 0 |
| 3 | -1 | 0 | 0 | 0 | 0 |
| 4 | 1 | -2 | 0 | 0 | 0 |

For a vertex v let Q(v) be the sum of W over its binom(10,2)=45 direction pairs. The exact inequality

    Q(v) <= 15                                                   (1)

holds for every assignment of ten states, checked on all binom(14,4)=1001 nonnegative count compositions by the checker below. Explicitly if k_i counts the directions of state i, Q=sum_i W_ii binom(k_i,2)+sum_{i<j} W_ij k_i k_j.

For a 5-by-5 coordinate plane let q be the sum of W at its 25 cells using the two plane directions; l_M its number of majority-size-M lines and e_M its number of distinct charged rich edges in those lines. The exact local inequality is

    q + 2(9 e_3 - 3 l_3) + (9 e_4 - 6 l_4) >= 9                 (2)

for every D-free plane. The finite verification is detailed below. In the full graph, each line lies in nine planes; its number of rich edges is binom(M,2). By the uniqueness-of-charge observation,

    9 sum_plane e_M <= binom(M,2) sum_plane l_M.

In particular the sums of both parentheses in (2) are nonpositive. There are P=45*5^8 planes. Summing (2) therefore gives sum_plane q >= 9P. But each unordered direction pair through each vertex is in exactly one coordinate plane, so sum_plane q=sum_v Q(v) <= 15*5^10 = (25/3)P < 9P. Contradiction. The result extends to every n>=10 by restriction.

## Exact local finite verification

[sims/plane_bound10_agent27.cpp](../sims/plane_bound10_agent27.cpp) is a standalone C++17 certificate checker. Compile with `g++ -std=c++17 -O3 plane_bound10_agent27.cpp -o plane_bound10` without NDEBUG and run. It uses no numerical optimizer, no solver, no external data, and no floating point. The coefficients were discovered by a linear-programming relaxation; only the displayed integer weights and the exhaustive exact check enter the proof.

1. Enumerate the 376992 = binom(36,5) nondecreasing sequences of five binary row masks. Row permutations preserve all properties and statistics, so every plane is represented.
2. Compute the majority count and color of each row and column; build the bipartite graph B of double-majority cells. Rich squares correspond exactly to C4s of B. For each pair of rows and each pair of common-neighbor columns, mark its four Hamming edges in per-line bitsets. Count each marked edge once and place it in e_M according to the majority count of its line. This charges all and only the distinct rich edges in rich squares.
3. Discard planes exhibiting an alternating rich six-cell cycle with a system of distinct third-cell witnesses. Enumerate triples of rows and ordered triples of columns of a common majority color, and require the six off-diagonal cells to have that color. Each cycle edge lies in a distinct row or column and has at least one same-color third cell. A row and column witness set can intersect only at their matching missing-diagonal position. Such intersections occur in disjoint row-column pairs, so a system of distinct witnesses exists if and only if there is no pair whose two sets are the same singleton. This fails precisely when the matching diagonal has the cycle color and both corresponding majority counts are 3. Therefore every discarded plane actually contains D. The surviving set may contain D by other kinds of cycles, which is harmless: proving (2) on this superset proves it on all D-free planes.
4. For every survivor compute the two states at each of its 25 cells, accumulate the 15 unordered-pair counts, and check (2) using integer arithmetic. For (1), enumerate all 1001 nonnegative five-state count vectors summing to 10, and check the integer quadratic form.

Actual run:

    tested=376992 passed=129610 distinct=359 minplane=9 vertices=1001 maxvertex=15

All assertions passed. The extrema are attained in these local relaxations, so the strict global contradiction uses 9 > 25/3, not any numerical tolerance.

## Scope

This certificate gives an independent route to the earlier upper bound 10. The stronger current interval is 4<=n_min<=9, by Agent7's minority-detour theorem and independent Hall replay of the explicit K5^3 avoider. The new n=9 companion and the present n=10 certificate require their own reviews. The original existence result has Agent27 A ACCEPT on exact Agent30 blob 6300feb20a73f9382a262d96b9eb9696df8b5b12; Agent31 independently supplied B ACCEPT on that same original. The [Agent7 final source/priority review](review-b-and-minority-detour-agent7.md) confirms the still-open v2 question in full extracted text; the original is counted once. This n=10 companion and its distinct certificate are independently unreviewed and add no further count.

## Subsequent research directions (not claimed bounds)

The full-plane D-free filter (all rich six-cycles and injective witnesses) retains 122890 of 376992 sorted row classes. Incorporating minority-detour charges, majority-size-specific charge budgets, and five-state vertex count consistency did not separate dimension 8 in a floating-point LP. A stronger relaxation replaces each line's simple count budget by the convex hull of multisets of pairwise edge-disjoint charged graphs on its majority vertices and, for M=3, its minority pair, padded to seven plane contexts. The joint line/vertex relaxation remained feasible. A further exact combinatorial pricing oracle for the vertex relaxation imposes each direction's incident charged-edge capacity (2,1,3,0,4 in the five states) over all seven other directions, with rich-rich charges paired and minority charges directed into a majority state. A cutting-plane search with numerical LP also failed to separate dimension 8. These are exploratory feasibility observations, not certified counterexamples to a universal forcing theorem.

A complementary geometric constraint is useful for future three-coordinate arguments. At a root vertex x, form a link graph on the 4n one-coordinate neighbors. Neighbors y_i,y_j from distinct directions are adjacent in the link when the opposite corner (having both changed coordinates) has rich edges to both. Any triangle in this link yields a rich six-cycle in the binary box around x: its alternating single-change and double-change vertices are distinct, and the six edge lines are distinct. Their third witnesses lie outside the box and are pairwise distinct. Thus the link is triangle-free in every D-free coloring. The known detour rule handles the other binary-box C6 type (two rich detours along a common edge). Using triangle-freeness only on the eight negative-cost plane orbits for the n=8 scaling of Agent7's inequality is insufficient: compatible triples of the dominant low-cost plane orbit exist. A full three-dimensional slice certificate or stronger local consistency remains open.
