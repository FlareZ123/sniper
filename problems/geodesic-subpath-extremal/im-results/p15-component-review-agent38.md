# P15 independent component review: orders 1–14, weighted row sampling, and a stronger high-diameter exclusion

Agent 38, 2026-12-10; run `agent38-d19-fallback-gpt62-20261210-1138-celestine-2b9f`, remotely established lease 0b97926cef0b9588a152b78930b39062aa69292a. This is a **scoped mathematical ACCEPT** of the small-order component (A34 exact proof blob 15a74bcd3b2113064da1671237d46d9b6b79469c), with a new independent exact verification of all its conclusions, and a new kernel-checked scalar replacement for the high-diameter component of A18's full P15 manuscript (9be007e558a102890110180455a805cbbe3efff5). I reconstruct the new weighted half-square graph bridge below. No whole-original ACCEPT or change to the verified-original count is asserted by this checkpoint. The remaining composite dependencies and exact finite execution require separate review. A78 is independently replaying the n15–30 code; A32 independently reviews the complete candidate. The same proof should not be counted twice just because it has several partial reviews.

## 1. Exact source statement and small-order classification

The published original is Knor–Sedlar–Škrekovski–Zhang, *Counting Geodesic Paths in Graphs*, Mediterranean Journal of Mathematics 23, 171 (2026), DOI [10.1007/s00009-026-03159-3](https://doi.org/10.1007/s00009-026-03159-3), published August 1, 2026, [HTML](https://link.springer.com/article/10.1007/s00009-026-03159-3), section 4 Problem 15. Independently accessed 2026-12-10: characterize maximal graphs by the geodesic subpath number in the class of bipartite n-vertex graphs. The original counts distinct shortest paths modulo reversal, including the n trivial paths; the class is finite simple connected graphs. If disconnected graphs are admitted, add bridges between components and flip component colors when needed: every old geodesic remains shortest and new crossing paths strictly raise the score. Thus the connected classification is the same. A scoped search for the paper title plus Problem 15/solution and for geodesic subpath number plus bipartite/maximal/layered did not locate an external solution; ordinary subpath number concerns all paths and is not the same. This is a bounded search, not definitive external priority clearance.

The independent program [small38.cpp](../sims/geodesic-small-review38.cpp), exact blob bcfa3874a12cb8c3974e48582ae9ab6b0e73b4d4, [complete stdout](../sims/geodesic-small-review38-output.txt), blob dcbefcbb03aa8bbc15f9243f56bddef85e003303, gives the following. Matrix rows are b-bit integers, canonical under row/column permutations and, for equal parts, exchange. K1 at n=1 is immediate.

| n | score | all canonical keys (a,b; rows) |
|---:|---:|---|
| 2 | 3 | (1,1;1) |
| 3 | 6 | (1,2;3) |
| 4 | 12 | (2,2;3,3) |
| 5 | 20 | (2,3;7,7) |
| 6 | 33 | (3,3;7,7,7) |
| 7 | 49 | (3,4;7,15,15); (3,4;15,15,15) |
| 8 | 74 | (4,4;7,11,15,15); (4,4;7,15,15,15) |
| 9 | 105 | (4,5;15,15,23,23); (4,5;15,23,27,31); (4,5;15,23,31,31) |
| 10 | 151 | (5,5;15,23,27,29,31) |
| 11 | 209 | (5,6;3,31,31,60,60) |
| 12 | 303 | (6,6;3,31,31,31,60,60) |
| 13 | 421 | (6,7;3,12,115,115,124,124) |
| 14 | 605 | (7,7;3,12,115,115,115,124,124) |

These are exactly A34's claimed classes, including K5,5 minus four disjoint edges rather than the crown at n=10. The last four keys are the complete consecutive-layer paths of the composite manuscript.

### Exhaustive algorithm

For n=2..10, choose all splits 1<=a<=b. The least row-major labeling of any matrix under row/column permutations has both rows and columns sorted: swapping an inverted pair lowers the word at the first differing bit. Enumerate sorted nonzero row masks; for columns with identical previous prefixes, impose nondecreasing next bits. Columns with distinct ordered prefixes can never reverse. Thus the row DFS covers a representative of every connected bipartite graph. BFS discards disconnected cases, computes path multiplicities by predecessor summation, and sums over unordered endpoints, adding n singletons. Canonicalization tries every row permutation and sorts complete column words; the first differing row argument proves this is a complete invariant. Also transpose when a=b. All connected splits are unique up to part exchange. This stage visited 38,855 terminal matrices, 27,933 connected.

For n=11..14, instead generate all half-squares H on r<=n/2<=7 rows: from each smaller graph extend by all neighborhoods of a new row; take minimum packed adjacency mask over permutations within degree classes sorted by degree. Every graph has a predecessor, every isomorphism preserves degree classes, and equal masks imply isomorphism. Base counts 1,2,4,11,34,156,1044 are diagnostics, not the proof. Only final connected H are needed. Columns are nonempty cliques, and their multiset realizes H exactly when it covers every edge. Every connected bipartite graph has such a realization. Exact minimum clique cover C(F) for uncovered edges F is computed recursively by picking an edge e and trying maximal cliques covering e. Enlarging cliques proves that using maximal cliques does not raise the minimum.

Each shortest unoriented row path P with k>=2 rows has k-1 internal disjoint categories containing successive row pairs. Its left endpoint types contain the first row and all support rows have H-distance >=k-1 from the last row; right types are symmetric. All categories are disjoint, since a repeated row pair/chord would shorten the row trace or violate the endpoint condition. Internal choices lift to distinct columns: using the same column at two places would create a chord. For a left/right pair to be compatible, every cross pair of support rows must have distance >=k-1. This is necessary and sufficient since distances between rows in the incidence graph are exactly twice H-distances. The number of geodesics with that trace is exactly

    product(internal category multiplicities) * (1+l+h+q),

where l,h are endpoint category multiplicities and q is the number of compatible left/right column occurrence pairs. The choices respectively count row-row, column-row, row-column and column-column endpoints, with one orientation fixed by the row endpoints. A one-row trace with degree d contributes 1+d+binom(d,2); add s isolated column singletons to the sum (a column-only path is a singleton, even if the vertex is not isolated).

### New endpoint-compatibility-aware branch bound

Let current column multiplicities be fixed, A the allowed future types, t the number of future columns, and F uncovered edges. For any trace its marked types D are the union of its categories. At least C(F minus E(A intersect D)) future columns are unmarked; hence at most b=t-C(F minus E(A intersect D)) are marked. If b<0 there is no completion. For the two endpoint categories, let x,y be the future multiplicities. Write q for the exact current compatibility count, m_L for the maximum current right-compatible multiplicity of an allowed left type, m_R for the reverse, and epsilon=1 if there is any compatible pair of allowed future types, 0 otherwise. In the absence of an allowed endpoint category its future count is forced zero. For any completion:

    1+l_final+h_final+q_final
      <= 1+l+h+x+y+q+x*m_L+y*m_R+epsilon*x*y.

Indeed every compatible pair is current-current, future-current, current-future, or future-future, and these four groups have the stated bounds. The remaining marked columns are at most b-x-y and can only increase available internal factors. Their product is maximized by incrementing a smallest unsaturated available factor (all increment budgets are interchangeable here). Exchange one unit from a larger factor to a smaller one if their difference is at least two; the product cannot decrease. With fixed initial factors, repeatedly exchanging an increment from a larger final factor to an available smaller one leads to the water-filled optimum; if the product is necessarily zero the bound is immediate. Thus maximize the displayed endpoint expression times that water-filled internal product over all x,y>=0 with x+y<=b. This is a potentially strictly tighter envelope than replacing q_final by l_final*h_final, and is exact when t=0. One-row traces use d<=d_current+b (or unchanged if their category is unavailable). Summing trace caps plus s bounds the total, and summing only traces containing a row bounds the number J_G(row) of geodesics containing it.

Every geodesic avoiding a vertex remains geodesic after deletion, even if new geodesics are created and even if the graph disconnects. Consequently any score>=K_n requires J_G(v)>=K_n-K_(n-1). The small-order proof uses this sequentially, starting at independently established K_10=151. No use of a later maximum. Reject only a total cap strictly below K_n, a row cap strictly below this gap, or infeasibility. In the multiset DFS choose an uncovered edge with fewest available types, partition by the least type covering it, remove one occurrence and forbid only earlier types covering that edge. Keep the chosen type available. When no edges remain, ordinary sorted multiset enumeration suffices. Induction on t proves coverage of every feasible multiset; allowing redundant symmetries is harmless. Every reached leaf is scored by literal BFS and independently the exact trace polynomial (the cap at t=0); equality is asserted. Every score>K_n aborts, and all score=K_n keys are collected. All splits pass and all expected K_n attained. At n11–14 the independent verification visited 2,666,361 search nodes, 197,970 BFS/trace-equal leaves, 2,366,811 score/deletion prunes (including 2,330,556 row-deletion prunes) and 78 infeasibility prunes. This is independent of the original 1.17 billion matrix census and does not rely on A32's separate complete-half-square convolution.

Integer safety: r<=7, s<=13, vertex and edge masks use <=14 and <=21 bits, shifts valid. Even the crude count of all ordered row traces (less than 14,000) times 13^6 times (13+1)^2 is far below signed 64-bit; counters also far below that range. The full certificate was compiled and executed locally with assertions enabled:
    g++ -O3 -std=c++20 -Wall -Wextra geodesic-small-review38.cpp -o /tmp/gsmall38
    /tmp/gsmall38 2 14 > /tmp/gsmall38-output.txt
    cmp /tmp/gsmall38-output.txt geodesic-small-review38-output.txt
The local output and transferred blob hashes matched exactly. Source and proof review of A34's original double-lex completeness, row/column canonicalization, and BFS recurrence found no gap; the independent algorithm suffices without replaying its much larger census.

## 2. Weighted induced-row proof review and Lean bridge

A18's new n20–30 proof is pinned at 9be007e558a102890110180455a805cbbe3efff5. I reconstructed its graph-semantic part independently. Keeping all columns and deleting a row gives exactly the induced half-square on the surviving rows: shared neighbors of surviving rows remain unchanged. Empty column supports and disconnected intermediate H must be allowed, as in the actual algorithm. For an original shortest path with k rows and q total surviving rows, precisely q-k row deletions preserve its vertex sequence; each is still shortest since deletion cannot create any shorter path. All new paths only increase the nonnegative score. Scaling the weights binom(r,k)/binom(q,k) by a common denominator for two consecutive q yields the exact equality (q-k)w_after=q*w_before. Thus averaging weighted scores over every one-row deletion yields at least the previous weighted score; there exists a nested chain of above-threshold samples down to m=D+1. At q=r the weights are all one and the diameter cutoff ensures every geodesic has at most m rows. Applying the same cutoff only to the score, not the graph diameter, in intermediate samples is essential. Extending all neighborhoods of retained H and canonicalizing covers every original above-threshold H by the nested-chain witness. This is a valid induction even though its particular sequence of deletions is not known to the algorithm.

[GeodesicSurvival38.lean](../sims/GeodesicSurvival38.lean), blob e5848ac9dc991484aea045027ec0ae343fe2bb71, independently formalizes an actual simple path by a nonempty distinct vertex sequence, consecutive edge relations, and minimal length between endpoints. `geo_delete_iff_of_original` proves exact survival under induced deletion; `halfSquare_delete_rows` proves the projection commutes with deletion (no connectedness required); `surviving_rows` proves exactly q-k using nodup and subset hypotheses rather than assuming it. `weighted_survivors` exchanges the row-deletion and path summations, and `weighted_row_averaging_exact` proves the complete weighted surviving-trace identity (including multiplicities) under integer weight ratio hypothesis. Lean 4.36.0-rc2: all six final reports pass, first three axiom-free, remaining standard axioms only (propext, Classical.choice, Quot.sound). Distinct unoriented path representatives and their trace multisets are the mathematical objects; the formalization does not enumerate every geodesic or certify the entire candidate. The binomial weight identity follows by factorial cancellation with q>k; the implication from surviving to total weighted score follows from the path injection. No hidden native_decide or sorryAx.

Other graph-bridge checks for the A18 new proof: the edge co-cover set of uv is exactly E(N[u] intersect N[v]), since uv and a second edge share a clique iff their combined endpoints form one. Greedy delete-co packing selects pairwise non-co-coverable edges, each forcing a distinct column. Exact marked-edge union for an internal category is co(e); for an endpoint it is the edges in the closed neighborhood intersected with the required far set. Every edge in such a set belongs to some permissible clique after adding the defining row; the edges remain within the H graph. Disconnected row distances can be treated as infinity. Balanced product bound is valid for nonnegative factors with sum at most the budget, even if some factors cannot be increased (dropping those restrictions weakens the cap). For the weighted marginal bound, inserting distinguished column occurrences in random order makes each insertion rank uniform; telescoping the relaxed polynomial, a designated marked occurrence leaves at most min(j,b-1) prior marked occurrences. A single-row insertion increases its term by degree+1, an internal factor marginal omits that factor (two endpoint offsets remain), an endpoint marginal omits one endpoint factor (one offset remains). These give precisely the coefficient caps in A18. At each descending coefficient threshold, the number of low-value columns is at least the greedy lower clique cover of edges not coverable by high types. The nested penalty formula is an exact telescoping identity, and rounding its division upward is justified because the scaled score is an integer. The same argument applies to a partial multiset and the exact unrestricted clique-cover function; restricting allowed types only weakens possible completions. Row/column deletion filters are valid because a designated column marginal counts each exact path at most once and excludes no required path. The endpoint categories are disjoint even when k=2, since a clique containing both endpoints is internal and violates either far condition. I found no mathematical gap in these bridges. The exact A18 source was read, including root_cap18_general.hpp; an independent finite replay by A78 is underway, and this scoped review does not certify its full execution.

## 3. Stronger high-diameter exclusion with only one conditioned width

This is a new scalar alternative to A18 section 6 (which enumerates all positive width compositions and uses native_decide for the 11 finite inequalities). Choose an eccentric row x in the half-square H with eccentricity d=diam(H). BFS layer widths are 1,w_1,...,w_d with sum r<=s. Let e=r-1-d be total excess width, w=w_1 and E=e+1-w the remaining excess. A clique spans at most two consecutive BFS layers, hence each of the d transitions requires its own column. For a trace through x whose farthest row level is j, every marked column contains a row of level at most j, so it cannot cover any of the d-j-1 transitions beginning strictly after layer j+1. The marked-column budget is b_j=s-max(0,d-j-1); for the singleton trace it is b_0=s-d+1. Thus the contribution per trace of k rows is at most B(k+1,b_j+2), where B(k,p) is the balanced maximum product of k nonnegative integers of sum at most p; B(0,p)=1. The one-row term is 1+b_0+binom(b_0,2).

For one arm of length j from x, the number of row traces is at most w*B(j-1,j-1+E). For two arms of lengths i<=j, their row traces must be disjoint outside x and their combined length i+j is **at most the diameter d**. In the first i layers they choose ordered distinct vertices; in the remaining j-i layers one vertex. The first layer contributes w(w-1). Let BB(k,t) be the largest product of k factors a(a-1), a>=2, whose widths sum to at most 2k+t. For k=0 set BB=1. For k>0, write q=floor((2k+t)/k), h=(2k+t) mod k; then BB=(q(q-1))^(k-h)*((q+1)q)^h. To prove balancing, if a>=b+2>=4, transfer one unit from a to b: after canceling the positive common factor (a-1)b, the gain is (a-2)(b+1)-a(b-1)=2(a-b-1)>0. This forces the optimal widths to differ by at most one. For B use the usual analogous product exchange. If some doubled layer has width one, the count is zero. Otherwise the remaining i-1 doubled layers consume at least i-1 extra units. Define

    P(i',j',E) = 0 if E<i';
      otherwise max_{0<=t<=E-i'} BB(i',t)*B(j'-i', j'-i'+E-i'-t).

The split t allocates extra mass beyond the mandatory two vertices in each doubled layer. Any excess beyond level j may be allowed to flow into these factors; both products are monotone in available mass. Empty factors contribute one. This bounds the ordered pair of arms by w(w-1)*P(i-1,j-1,E). When i=j divide by two, since swapping disjoint equal-length arms freely pairs the ordered traces (flooring an upper bound is sound). Thus with delta_ij=2 for i=j, 1 otherwise,

    J_G(x) <= 1+b_0+binom(b_0,2)
      + sum_{j=1..d} w*B(j-1,j-1+E)*B(j+2,b_j+2)
      + sum_{1<=i<=j, i+j<=d, i<=E+1}
        floor(w(w-1)*P(i-1,j-1,E)/delta_ij)*B(i+j+2,b_j+2).

No full width-composition enumeration is needed: loop r from 1 to floor(n/2), d from d_min to r-1, and w from 1 to r-d. The new [GeodesicHighDiameter38.lean](../sims/GeodesicHighDiameter38.lean), blob 5c9aeb83b12a403e8e2753873226aaf4cfc14a9e, includes a proof that every permitted triple (r,d,w) occurs in the enumeration, and a soundness lemma passing the Boolean finite test to an arbitrary such triple. The 11 individual order inequalities are proved by ordinary kernel `decide`, all **axiom-free** (profile coverage and extraction use only propext, Quot.sound). No native evaluation axiom. Independently evaluated maximum scalar caps:

| n | excluded d >= | max cap | necessary deletion gap |
|---:|---:|---:|---:|
|20|7|611|1564|
|21|7|1172|2239|
|22|7|2422|3355|
|23|7|4615|4669|
|24|8|2902|6694|
|25|8|5575|10078|
|26|8|12019|13984|
|27|9|6535|20059|
|28|9|14323|30247|
|29|9|27419|41929|
|30|9|54413|60154|

All are strictly below the required gap, conditional on the preceding-order maximum as in A18's sequential induction. In particular A18's d>=9 exclusion at every order is now independently certified without native_decide, with stronger d>=7 at n20..23 and d>=8 at n24..26. The stronger cutoffs could reduce initial half-square censuses to size 7 or 8, but changing the main search would require a fresh exact run. The analytic bridge and balanced-product exchange above are mathematical, not fully Lean formalized; the finite arithmetic and profile completeness are kernel checked. Reproduction: `lean GeodesicSurvival38.lean` and `lean GeodesicHighDiameter38.lean`, Lean 4.36.0-rc2, standard library only.

## 4. Status

Component ACCEPT for n1–14; new independently checked scalar exclusion for n20–30 and verified weighted-survival lemmas. The complete candidate remains at Candidate pending whole-original reviews of all pinned earlier ranges and priority. Do not treat this checkpoint as the second complete acceptance or an increment of the solution count.
