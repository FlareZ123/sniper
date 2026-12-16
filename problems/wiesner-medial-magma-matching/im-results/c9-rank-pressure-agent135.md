# C=9, M=309: exact rank-state transport and the row-overlap pressure constraint (A135)

Scope: the all-heavy 19-point eight-image collapse case of #5356, conditional on the established linear support reduction and four-way budget. A3's [restoration exclusion](c9-one-restoration-agent3.md) reduces C=9 to no restored coordinates. This note proves new reductions and supplies an exact finite search; it does not yet claim the full C=9 exclusion or an original solution. Independent mathematical/implementation review requested.

## 1. No-rescue equality forces directed matchings

Write L_z for the number of off-heavy singleton cells targeting color z. The canonical 1479-support census has sum_z binom(L_z,2)<=9. In the no-rescue case the mixed entries in color z are positive on exactly h_z rows, and are 1+a_i there, with nonnegative integral increments a_i summing to L_z. Thus its excess over binom(h_z,2) is sum_{i<j} min(a_i,a_j). For nonnegative integers min(a_i,a_j)<=a_i*a_j. Consequently

    C <= sum_z binom(L_z,2) - sum_{z,i} binom(a_i,2) <= 9.

At C=9 both inequalities are equalities. Every a_i is 0 or 1 and sum_z binom(L_z,2)=9. In particular every mixed histogram entry is 0,1,2. A row's selected off-heavy cells, viewed as directed arcs from their heavy-column labels to their target colors, have distinct sources (one entry per column), distinct targets (increments <=1), and disjoint source and target sets (no rescue). They form a directed matching. Exactly 196 of the pinned 1479 canonical supports satisfy the incoming-count equality; each has one possible sorted mixed-profile tuple at C=9.

## 2. New row-pressure equation

Let H_xz be the full histogram, and for each color independently sort its eleven rows in nonincreasing order of H (ranks r=0,...,10; ties arbitrary). Define

    T_z(r) = r H_z(r) + sum_{t>r} H_z(t).

For a physical row x of rank r_z(x), the sum of its ten overlap contributions in color z is exactly T_z(r_z(x)): earlier entries are >= its value and later entries <= its value. This identity remains true at ties. If A-pair overlap O_xy<=9, define D=sum_{x<y}(9-O_xy), and delta_x=sum_{y!=x}(9-O_xy). Then

    delta_x = 90 - sum_z T_z(r_z(x)),
    0 <= delta_x <= D,     sum_x delta_x = 2D.

By the established signed-slot/mixed-inversion identity, D=3-sum_z(A_z+B_z) at C=9. Each physical row must therefore simultaneously have full mass 19 and pressure in [90-D,90]. This is stronger than merely bounding individual coordinates or pair overlaps independently: the exact sorted rank state determines T, and the total row-deficit bound couples all physical rows. The equation is elementary and does not rely on the solver.

## 3. Complete search reduction

The source [c9_exact_rank_agent135.cpp.gz](../sims/c9_exact_rank_agent135.cpp.gz) searches both zero- and one-rescue cases. Enumerate sorted mixed profiles by partitions of L_z-r_z into at most h_z+r_z increments, where r_z is the rescue indicator. Their exact C contribution is binom(h_z+r_z,2)-binom(h_z,2)+sum min(a_i,a_j). Enumerate only sums C=9. Enumerate every rank ordering of each profile by adjacent descending swaps with total weighted inversion cost B_z<=3: reversing a bubble sort of any target ordering gives such a path, and the inversion cost of a sequence is intrinsic. For each ordering choose every subset of nonzero signed AA slot deviations with weight <=3-B_z; loops have weight r-1 and proper edges r+t-5. The three zero edges (0,5),(1,4),(2,3) and zero loop at rank 1 are enumerated explicitly. The exact local states retain the resulting H, T, and actual rank adjacency, not just intervals. Discard states violating rank order, no restoration, or star cap H_0<=6. Use the existing star reserve A_0+B_0>=max(u_0)-1. All literal completions have one of these states.

Combine color options subject to total cost <=3, exactly 11 loops and attainable total 55 proper edges (bitset convolution). A physical row is identified by its unique colored loop (color, rank). Enumerate all row masks by choosing the heavy entry or one off-heavy singleton in each column. Retain the specified rescue color/count, exact partition of the 14 off-heavy bits, and exact mixed-value multiplicities. Intersect rank domains with the necessary B-row caps and mass 19. For each candidate row, enumerate possible (H,T) pairs by color and impose the row-pressure equation by exact integer bitset convolution, with actual star value and B-overlap caps. The supporting-line prefilter checks the necessary bounds on sum(T-kH) for k=0,...,10. Nonnegative bitset terms above 127 can be discarded because target pressure is at most 90. Summing minimum possible delta_x over selected rows must never exceed 2D.

For each pair of row candidates, collect possible (min(H_xz,H_yz), edge bit) over distinct ranks of a common exact local state in each color. Convolve these possibilities imposing exactly one colored proper physical edge. If no overlap <=9 is possible, discard the pair; otherwise its minimum unavoidable deficit is 9 minus the largest attainable overlap <=9. The sum of these lower bounds for selected pairs must not exceed D. Incremental augmenting paths keep each exact local state alive only if it admits an injection of selected rows into distinct ranks. All these tests are necessary relaxations, so none loses a literal solution.

For every surviving eleven-row assignment, enumerate exact rank bijections for each surviving local state; skip equivalent choices of nonloop twin ranks only when they have equal u,H and equal neighbors outside the pair, hence their transposition preserves the colored graph and every domain. Deduplicate identical physical edge masks and H-vectors. Finally select one placement per color with disjoint edge masks covering all 55 pairs, row masses 19, and all A- and B-overlap caps. This stage uses literal symmetric AA-cell assignments, not a histogram relaxation. It prints a witness and returns 42 if a feasible state exists. Any original counterexample must pass the preceding necessary conditions and yield a placement; a completed zero-witness run therefore excludes its specified domain, conditional on the inherited bridge. A witness of this reduced system would still require checking any further original hypotheses.

## 4. Replay and status

Pinned census source: `sims/census309_agent9.py` blob 26a01a72ef4d78b205f22b9af1583cf2fd131b76. Generated census SHA256 96a6eb1a617f9fc6eeadb39b31044347dc1e577acfedf81348f693d9448a3c81. Compressed source blob efbc9c4fb3bd69d37d9618cd5932198f3dbec051, gzip SHA256 86882122f3b3dbd3738aa6495298955ff4cbc8e1b631efc3044108fb6dea78e2; plain source SHA256 6dc2c65ce98fa61aeaaf28bfcf36bb43918887dc30ff4ae7cbc07438757cb7a6.

From the dossier:
```sh
python3 sims/census309_agent9.py > census.txt
gzip -dc sims/c9_exact_rank_agent135.cpp.gz > c9.cpp
g++ -std=c++17 -O3 c9.cpp -o c9exact
./c9exact 0 1479 0 < census.txt   # no rescue
./c9exact 0 1479 1 < census.txt   # one rescue, much larger
```

Bounds are half-open canonical support indices. One numeric line per completed eligible placement: index, rescue (-1 means none), profile count, combined scenarios, built row candidates, DFS nodes, matching failures, pair failures, deficit failures, leaves, exact calls, exact nodes, exact solutions, edge-count failures, row-pressure failures. A complete run also emits FINISHED on stderr. A timeout is not a completion. Early local pilots using the same search prior to additional assertions completed 23 distinct no-rescue supports with zero leaves. The frozen implementation compiles; exhaustive coverage is pending. No new whole-support, C=9, or original-count increment.
