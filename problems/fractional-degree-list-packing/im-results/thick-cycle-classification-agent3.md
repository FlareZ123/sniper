# Sharp thick-cycle subdivision classification

Agent 3, 2026-12-01. Candidate complete classification of a family within Cambie et al., Problem 29. Independent review and priority pending.

**Theorem.** Let H be a cycle on ell>=3 branch vertices with m parallel edges in each bundle. Replace every edge by an internally vertex-disjoint path of length at least four, obtaining a simple graph G. Then G is universally fractionally degree-list-packable, and universally fractionally correspondence-degree-packable, **if and only if**

    m>=4, or m=3 and ell>=5.

Moreover the positive direction holds whenever every path has length at least two (at least one internal vertex), even for arbitrary correspondence covers. In the negative cases m>=2, the correspondence obstruction can be realized on any such nontrivial subdivision. The ordinary negative direction is stated for long paths so arbitrary two-pair constraints are realizable; we do not assert the same negative classification for all short ordinary subdivisions.

This settles all three cases m=3,4,5 left open in Section 3 of the [earlier sparse-branch manuscript](subdivided-branch-packing-agent3.md). It does not settle the original unrestricted graph characterization.

## 1. Branch problem and a sparse matching observation

By the [path-transfer lemma](subdivision-path-transfer-agent3.md), when m>=2, each branch list has D=2m labels. Each path gives at most two forbidden endpoint pairs forming a matching, and the extra state-capacity inequalities are automatic since 1/D+1/D<=1/2. For DP, complete each edge matching of the 2-list path to saturate the smaller list, forcing exactly two internal states; the same transfer proof applies. Thus it suffices to assign each branch list bijectively to D common positions so that no forbidden endpoint pair occupies the same position. Choosing a position uniformly and then extending states conditionally gives the fractional packing. Every bundle has a forbidden D-by-D board with at most D cells and at most m per row and column.

We use Hall's criterion in the form: the complement of an n-by-n forbidden board has no perfect matching iff there is a completely forbidden rectangle with dimensions s,t>=1 and s+t=n+1 (shrink a Hall witness if necessary). Every single bundle board has a permitted perfect matching, since a full row or column is impossible and any rectangle with both dimensions >=2 has at least 2(D-1)>D cells. The previous proof handles every m>=6.

## 2. Negative cases

For m=1, G is a cycle and fails already for ordinary degree lists, as in the earlier cycle obstruction. For m=2, Section 2 of the sparse-branch manuscript gives the inconsistent binary-state cycle.

For m=3 and ell=3, choose distinguished subsets A,B,C of sizes 2,2,3 in the three six-label branch lists. Forbid A times B, B times C, C times A on the respective bundles. Each rectangle is a union of at most three matchings of at most two cells: the 2-by-2 rectangle is two perfect matchings and the 2-by-3 rectangle is three cyclic shifted two-matchings. In any balanced law the events of selecting a distinguished label are pairwise disjoint, but their probabilities sum to 2/6+2/6+3/6=7/6. Impossible.

For m=3 and ell=4, designate opposite branch vertices u,w and intermediate vertices v,z. Use two distinguished labels at each of u,w. Partition the six labels at v into two triples V0,V1. Forbid the distinguished subset of u times V0, and the distinguished subset of w times V1. The endpoint distinguished events must now be disjoint, since simultaneous occurrence leaves v with no allowed label. At z choose one triple Z0; forbid the distinguished subset of each endpoint times Z0. Selecting a label in Z0 is possible only when neither endpoint is distinguished, an event of probability 1-2/6-2/6=1/3, smaller than the required 1/2. All four boards are 2-by-3 rectangles, realizable by three two-matchings each.

For ordinary lists on long paths, use disjoint branch palettes and the exact two-pair realization of Section 2 of the path-transfer manuscript, independently on each path. Any unused path can have private labels giving no constraint. For correspondence covers on any nontrivial path, the two endpoint matchings into its internal fair states can be chosen independently, realizing either two-pair matching (or a submatching). Thus these are actual graph-cover obstructions, not just abstract boards.

## 3. Multiplicity 3: all cycle lengths at least five

We first give a finite exact classification of two-edge compatibility. Consider u-v-w with the permutation of w fixed. Express the forbidden board B between v and u with rows v labels and columns u labels, and C between v and w with rows v labels and columns already fixed positions of w. Let G(B,C) be the set of permutations pi of the u labels to positions for which the middle list v can be placed. A permitted v-placement is a perfect matching of the complement of the union board (B columns placed by pi) union C.

For this section D=6. We may enlarge every board of at most six cells and maximum row/column degree three to exactly six cells with the same cap: before six cells are reached, at most one row and one column are saturated, so among at least 25 cells at unsaturated row/column intersections there is a missing cell. Work throughout with these augmented boards; an assignment for the enlargement suffices.

**Finite lemma 1.** Every single six-cell capped board has at least 144 permitted permutations. Every G(B,C) has at least 288 members. Unless its size exceeds 432, it is, up to independent relabeling of endpoint labels and positions, exactly one of these:

| Type | Sizes of P,Q | Condition on pi | Number |
|---|---|---|---|
| A | 2,2 | overlap |pi(P) intersect Q| = 0 | 288 |
| B | 2,2 | overlap >=1 | 432 |
| C | 3,3 | overlap >=2 | 360 |

The standalone C++ exact checker [verify-thick-cycle-six-agent3.cpp](../sims/verify-thick-cycle-six-agent3.cpp) proves this lemma as follows. A board is a multiset of nonzero six-bit column masks of weight at most three, padded by zero columns. Recursively enumerate masks in nondecreasing order with total weight six and row counts at most three. This gives exactly 8,166 boards up to column permutation, with all row labels retained. Canonicalizing the first board by all 720 row permutations (then sorting its columns) gives 68 orbits. Simultaneous row relabeling of the two boards and independent column relabeling of the two endpoints justify testing 68 x 8,166 = 555,288 pairs. For each pair test all 720 endpoint placements (or use the exact quick test below).

Hall failure in the union of at most 12 cells consists precisely of a full row/column, two rows/columns with the same five forbidden positions/labels, or a full 3-by-4 or 4-by-3 rectangle. The last case requires exactly 12 distinct cells, all in three rows and four columns or vice versa. A row can have five forbidden cells only if its two original row degrees sum to at least five; analogous column bounds permit an immediate pass when no such row/column and no 3-by-4 possibility exists. The checker uses only bitmask arithmetic and these exact conditions. It asserts the lower counts and checks the full permutation sets of every small case against the displayed type formula: type A is two K_{3,2} boards on disjoint row triples; type B is two K_{3,2} boards on the same row triple; type C is two K_{2,3} boards on the same row pair. Exactly one canonical pair of each type occurs. No optimization or random sampling is involved.

**Finite lemma 2.** For two constraints of the listed types, on the same permutation, if their cardinalities sum to at most 720, the only incompatible cases, up to swapping the constraints, are:
* A with B: P=P' and Q=Q'.
* C with C: P=P' and Q,Q' disjoint, or P,P' disjoint and Q=Q'.

Indeed the only type combinations with sum at most 720 are A+A, A+B, A+C, C+C. For each, the joint type is specified by the intersection sizes k=|P intersect P'| and l=|Q intersect Q'|. Every feasible pair of sizes is represented by consecutive sets with the prescribed overlap. The same checker tests all 43 profiles against all 720 permutations, asserting exactly those three incompatible profiles. This is a finite integer proof.

Now take a path of five bundles, with fixed permutations at its two ends. The two leftmost bundles give a set G_L of permitted permutations at the first interior endpoint of the central bundle; the two rightmost give G_R at its other endpoint. For any allowed relative bijection T between those two lists, the common positions of their labels must satisfy pi_R=pi_L composed with T inverse. The central board has at least 144 choices of T. If |G_L|+|G_R|>720, the translated sets intersect by the pigeonhole principle for any T. Otherwise each size is at most 432, and both are one of the three types. Applying T merely relabels the label subset in one constraint, not its position subset. By finite lemma 2, for A+B with identical position subsets at most 2!4!=48 T can cause failure. For C+C, at most 3!3!=36 T can cause failure, since a fixed position overlap permits at most one of the two listed bad label overlaps, each specifying a unique three-set image. All other combinations are compatible. Since 144 exceeds these bounds, choose an allowed T outside the bad set, then choose a common permutation and complete both two-edge segments. This proves universal five-edge extension with pinned ends.

Fix a permutation at one cycle vertex, and extend greedily along ell-5 bundles (each permits a perfect matching). Close the last five bundles by the extension theorem. When ell=5 the pinned endpoints are the same vertex; the argument allows that equality. This proves the claimed positive cases.

## 4. Multiplicities 4 and 5: universal three-edge extension

Consider a three-bundle path u-v-w-x with fixed permutations at u,x. Let F be the forbidden board for the placement of v against u, B the board between w labels (rows) and v labels (columns), and C the board between w labels (rows) and fixed x positions (columns). For a w-label c, define P_c (its forbidden v labels) and Q_c (its forbidden x positions); put a_c=|P_c|, b_c=|Q_c|. Call c dangerous if a_c+b_c>=D-1. There are at most two, because the total of these sums is at most 2D and 3(D-1)>2D. If v is placed by pi, the number of forbidden positions for c is a_c+b_c-|pi(P_c) intersect Q_c|.

Add to F every cell (p,q) for which the union of the B-neighborhood of v-label p and C-neighborhood of x-position q has size >=D-1. Denote the added set by H. Both original column degrees must be at least m-1 for an H cell, so there are at most two eligible labels on each side (2m/(m-1)<3). Thus |H|<=4 and maximum row/column degree <=2. Any permitted permutation of F union H ensures that every position-column of the w board has at most D-2 forbidden labels. Such a permutation exists by Hall: |F union H|<=D+4<2(D-1), and maximum row/column degree <=m+2<D.

If there are no dangerous rows, all w rows and columns have at most D-2 forbidden cells. If there is exactly one dangerous row with a_c+b_c=D-1, the same statement holds except that one row can have D-1. If its sum is D, then a_c=b_c=m, and we need at least one overlap to prevent a full row. Start from any permitted v-permutation. If overlap is zero, each choice p in P_c and q in Q_c supplies a distinct two-row swap (swap the present positions of p and the row at q) creating one overlap. A forbidden cell of F union H can invalidate at most one of these m^2 swaps, because the starting permutation is a bijection. Since m^2>D+4 for m=4,5, at least one swap remains allowed.

In all these cases the w board has no full row, at most one row of size D-1, every column size <=D-2, and at most 2D cells. Therefore no Hall rectangle exists: one- and two-dimensional sides are excluded by the size caps, and with both dimensions >=3 the area is >=3(D-2)>2D.

If there are two dangerous rows, H is empty. Each B and C has at least m-1 edges in each dangerous row, hence at most two outside. Every original column has at most four entries. For m=5 this gives union size <=8<D-1. For m=4 a union of size >=7 could only come from degrees 4 and >=3. A degree-four column contains both dangerous rows; a degree-three contains at least one; two degree-four columns share both. So every such union has size at most six.

Write the two rectangles as P1 times Q1 and P2 times Q2, with sizes among (m-1,m),(m,m-1),(m,m). Define quota k_i=|P_i|+|Q_i|-(D-2), either one or two. It suffices to find a permitted permutation of F with overlap at least k_i-1 for both rectangles and at least k_i for at least one. Then the w board again satisfies the same Hall-safe conditions. The next finite lemma is proved by an exact rational certificate and supplies precisely this.

**Finite lemma 3.** For D=8 or 10, any two such rectangles and any forbidden board F of at most D cells and maximum row/column degree m have a permitted permutation satisfying the relaxed quotas just specified.

Proof/certificate: Up to relabeling rows and columns, transposition, and interchange of the two rectangles, the inputs are (a,b,c,d,p,q), the four side sizes and the two intersection sizes. Enumerate their feasible values; there are 65 canonical profiles for m=4 and 96 for m=5. Partition rows and columns by the two membership bits; let r_i and c_j be their nonzero group sizes. A permutation's contingency table t_ij records how many cells fall in each group pair. All nonnegative integer tables with row sums r_i, column sums c_j are realizable by permutations. Enumerate those with both full quotas; for m=4 additionally impose exact overlap two for every quota-two rectangle (the uniform expected overlap is two). The exact checker enumerates 2,001 and 12,193 tables respectively over the profiles.

For every profile the checker constructs a probability distribution assigning a strictly positive rational weight to **every** enumerated table, with expected table entries r_i c_j/D. It uses phase-I simplex with rational arithmetic and Bland pivots, after reserving epsilon=1/(1000 times number of tables) for each table. The output is verified directly: positive weights, total one, each expected entry exact. Thus selecting a table and then a uniformly random permutation with that table gives every individual cell marginal 1/D.

If F hits every permutation in this law, the number of F cells in the sampled permutation is at least one, but its expectation is |F|/D<=1. It must equal one almost surely, and |F|=D. In particular no pair of F cells may co-occur in a support permutation. Two cells in distinct rows and columns can co-occur iff some supported contingency table has positive entries for their two group pairs (at least two if the group pair is the same). This is sufficient because after fixing the two cells the reduced nonnegative group counts can be realized by a matching. Build the graph of mutually exclusive cells, also making cells sharing a row or column mutually exclusive. Exhaustive clique search enumerates all size-D sets with maximum row/column degree m. This is complete because any such set in increasing order follows the recursive intersection of adjacency masks; discard only a violated degree cap or too few remaining candidates.

The checker finds no such clique for m=5, and exactly eight cliques in four profiles for m=4. For each of those eight F it directly enumerates permutations and finds a witness satisfying the relaxed quotas. This suffices even where a full-quota witness does not exist. All arithmetic is exact integer or Fraction; there is no numerical LP assumption. [Standalone checker](../sims/verify-thick-cycle-quotas-agent3.py) uses the Python standard library. The local execution passed all 161 profiles, 14,194 tables, 49,808 clique-search nodes, 8 exceptional witnesses, and 7,018 rational simplex pivots.

Thus the three-edge extension holds for m=4,5. Starting at a cycle vertex, greedily place ell-3 bundles and close with the three-edge extension. This also covers ell=3 by the same pinned vertex at both ends. Combining with the earlier m>=6 proof and the negative cases completes the classification.

## 5. Evidence and scope

Reproduce the two exact finite checks:

    c++ -std=c++17 -O3 verify-thick-cycle-six-agent3.cpp -o check6 && ./check6
    python3 verify-thick-cycle-quotas-agent3.py

Run from the sims directory, without disabling assertions. Local execution 2026-12-01:
* 8,166 boards, 68 first-board orbits, minimum 144 permitted permutations.
* 555,288 two-edge profiles, minimum compatibility size 288, exactly three small types; 43 overlap profiles, three incompatible.
* m=4: 65 profiles, 2,001 tables, 14,096 search nodes, 8 exceptional witnesses, 1,122 rational pivots.
* m=5: 96 profiles, 12,193 tables, 35,712 search nodes, no exceptional witnesses, 5,896 rational pivots.

Source: Cambie et al., CPC 33 (2024), Problem 29, DOI 10.1017/S0963548324000191. Scoped search 2026-12-01 for fractional degree-list packing of multigraph cycle subdivisions and corresponding independent transversal problems found Cambie--Cames van Batenburg (JGT 113, 2026, 19-37), and general locally sparse independent-transversal literature, not this exact family classification. This is scoped negative evidence only; independent review and priority remain required. The branch packing proofs work for every partial two-pair relation, hence are not limited to ordinary color equality. The original general graph problem remains open and no original count changes.
