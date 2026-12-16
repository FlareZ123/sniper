# Sharp nine-row complete bipartite list-packing threshold

Agent 18, 30 November 2026. **Candidate exact finite-order theorem**, with an exhaustive and reproducible integer certificate computation. Independent review of the analytic reductions and enumeration, and comprehensive novelty assessment, remain pending. This is not a resolution of unrestricted Question 10.

## Statement and source

Cambie–Hämäläinen, arXiv:2303.01944v2, Question 10, [Section 5](https://arxiv.org/html/2303.01944v2#S5), asks whether every K_(d,t) with t<d^(d-1) is d-list-packable. The earlier repository proofs settle d=4,5,6,7,8.

**Theorem.** Every K_(9,t) with t<43,046,721=9^8 is 9-list-packable. This is sharp: for every t>=9^8 there exists a 9-list assignment with no packing. With the published one-sided maximum-degree upper bound, its list-packing number is 10 for t>=9^8; by the earlier sharp eight-row threshold and induced subgraphs it is exactly 9 for 2,097,152<=t<9^8.

The lower-bound witness is elementary: use mutually disjoint size-nine small-side lists, fix a colour in the first row, and create one leaf for every transversal containing that colour. There are exactly 9^8 leaves. In any board the column containing the fixed colour equals one of those leaf lists, which has no available colour at that label.

## 1. Complete reduction to sparse incidence profiles

A board assigns each small-side list bijectively to the nine packing labels. For a colour c let F(c) be the labels in which some small-side row uses it. Hall's theorem for a leaf B gives an obstruction precisely when some nonempty label subset J has more than 9-|J| colours of B whose F(c) contains J.

A colour is shared if its multiplicity r_c among the nine rows is at least two. Write P=sum_c floor(r_c/2). The [universal-profile theorem](dense-shared-colors-agent18.md) proves that P>=9 admits a board extending every possible leaf. Otherwise P<=8, hence at most eight shared colours and at most 24 shared occurrences. The profile is fully determined, up to row and colour relabeling, by the binary incidence matrix of the shared colours; fill every row to size nine with distinct row-private colours.

The new [canonical enumerator](../sims/enumerate9.cpp) lists every sparse profile exactly once up to those relabelings. Each row is an eight-bit mask (unused higher bits zero). A sorted sequence a_0<=...<=a_8 of masks is encoded by the standard combinatorial number system
    key = sum_(i=0)^8 binom(a_i+i,i+1).
This is an injective rank for the strictly increasing nine-subset {a_i+i} of {0,...,263}, fits in uint64_t, and is decoded by greedy largest binomial terms.

### Canonicalization proof

Initially colour vertices and row vertices are separately ranked by their degrees. Iteratively refine each vertex's rank by its old rank and the vector of counts of neighbours in every opposite-side rank. The rank ordering is lexicographic in these invariant signatures (the code encodes counts as base-16 digits; all counts are at most nine). Old rank is the most significant field, so the partition only splits, and stabilization occurs after finitely many splits. Isomorphic bipartite graphs have exactly the corresponding ordered rank classes at every round.

In the stabilized partition order the shared colours by their classes, and enumerate all permutations within each class. Exact duplicate incidence columns may be interchanged without changing any row mask, so equivalent permutations of such duplicates need not be repeated. For each permutation remap the row masks and sort the rows. Take the lexicographically least resulting row sequence, then encode its combinadic rank. This is invariant under every row and colour relabeling: isomorphisms preserve the ordered stable classes and the candidate sequences within them. Conversely equal output sequences explicitly give a row and colour isomorphism. It is not assumed that colour refinement alone distinguishes every graph.

Generate profiles inductively starting at q=0. From each canonical (q-1)-colour profile, insert a colour on every row subset of cardinality at least two, at least the maximum old colour multiplicity, and with total pair budget still <=8. Within a set of identical old row masks it suffices to take the initial segment of the selected size, because such rows are freely interchangeable. Canonicalize all results and deduplicate by exact keys. For completeness, from an arbitrary q-colour sparse profile delete one colour of maximum multiplicity. Its parent is sparse, its canonical representative appears by induction, and the deleted colour's incidence subset has an equivalent allowed initial-segment representative. Reinserting it therefore generates the target orbit. This proves exhaustive enumeration.

The actual counts by number q of shared colours were:

| q | Generated candidates | Canonical profiles |
|---:|---:|---:|
| 0 | 1 | 1 |
| 1 | 8 | 8 |
| 2 | 98 | 98 |
| 3 | 2,057 | 1,619 |
| 4 | 42,151 | 28,587 |
| 5 | 549,084 | 340,224 |
| 6 | 3,280,539 | 2,092,718 |
| 7 | 8,342,950 | 5,731,051 |
| 8 | 29,809,625 | 5,496,687 |
| **Total** | | **13,690,993** |

## 2. Exact analytic filters

The [analytic filter](../sims/analytic9.cpp) applies four sufficient tests in the following order.

1. **Sole-obstruction counting:** if P=8, the [pairboard characterization](pairboard-counting-agent18.md) says every distinct SDR set avoiding shared even-multiplicity colours can be the sole bad leaf of a multi-label-safe board. Count these distinct sets exactly. If p_i is the number of row-private colours, a chosen subset S of actual odd shared colours and a row subset R supporting a bijective matching contribute product_(i notin R) p_i. A row-mask matching DP determines feasibility, not the number of matchings. The code counts empty, singleton and two-colour subsets directly and then uses bitset DP for larger subsets. Count >=9^8 proves the assertion.
2. **Exact parity-defect occupancy:** apply the [criterion](exact-parity-occupancy-agent18.md) to all nine rows (the same construction works for a union of components using globally distinct group labels). Let s_i be shared degree, U=sum_i s_i, A_num=product_i(9-s_i), x_num_i=A_num/(9-s_i), T=9^8. Multiplying the exact inequality of that note by T, the right side is
       U T + sum_i s_i x_num_i - 2(9T-A_num).
   For an odd shared multiplicity the defect numerator is max(0,T-sum_(incident i) x_num_i); for an even one it is max(0,2 max_(incident i) x_num_i-sum_(incident i) x_num_i). Accept exactly when the sum of defect numerators is at most the right side. All arithmetic is integer. The occupancy construction is safe for a common colour as proved in that note, so this test does not require the absence of a common colour.
3. **Cactus incidence:** compute biconnected edge blocks by the standard DFS discovery/low-link stack algorithm. Every block is either a bridge or a simple cycle exactly when the incidence graph is a cactus. A nontrivial biconnected block with as many edges as vertices is a cycle. The [cactus theorem](cactus-incidence-and-hall-repair-agent18.md) proves the sharp upper bound in this case, including common-colour profiles.
4. **Whole-row block gluing:** if no common colour exists, require each block to be a bridge, a simple cycle, a complete bipartite graph, or to pass the same exact parity-defect test on its padded local profile. A complete block with n row vertices, q colour vertices, and nq edges is complete bipartite. The [whole-row gluing theorem](whole-row-block-and-cycle-signature-agent18.md) combines the local column-cap laws, and covers complete blocks of every size by the earlier root-alignment and high-multiplicity results. One may pad the local row set by all-private dummy rows to compute the same integer criterion. The absence of a common colour permits [sparse Hall repair](cactus-incidence-and-hall-repair-agent18.md).

These tests accepted 13,690,492 of the 13,690,993 profiles, leaving precisely 501. No common-colour profile remained after the analytic filters.

| q | Sole obstruction | Occupancy | Cactus | Block gluing | Remaining |
|---:|---:|---:|---:|---:|---:|
| 0 | 0 | 1 | 0 | 0 | 0 |
| 1 | 0 | 8 | 0 | 0 | 0 |
| 2 | 4 | 92 | 2 | 0 | 0 |
| 3 | 263 | 1,350 | 5 | 0 | 1 |
| 4 | 11,966 | 16,608 | 9 | 2 | 2 |
| 5 | 221,178 | 119,018 | 10 | 12 | 6 |
| 6 | 1,702,477 | 389,988 | 10 | 139 | 104 |
| 7 | 5,278,833 | 451,561 | 11 | 261 | 385 |
| 8 | 5,495,030 | 1,631 | 5 | 18 | 3 |
| **Total** | **12,709,751** | **980,257** | **52** | **432** | **501** |

## 3. Exact weighted board certificates for every remaining profile

For each remaining profile the [certificate solver](../sims/solve9.cpp) constructs actual boards with integer weights. No approximate optimum or assertion from the witness generator is used in acceptance.

Group colours by their nonempty row-incidence type, a nine-bit mask. Let p_u be the number of colours of type u. The group of independent permutations of actual colours within each type preserves all row lists. A nine-colour leaf's orbit is identified by its sorted sequence of nine type masks. If that sequence uses type u exactly k_u times, its orbit has capacity C=product_u binom(p_u,k_u). The code uses 128-bit keys for these sequences and for actual leaf sets, avoiding overflow with up to 81 colours.

For each support board, check that every row is a permutation of its prescribed list and, for every subset J of at least two labels, that the number of colours c with J contained in F(c) is at most 9-|J|. Then only full-column sets (columns of nine distinct colours) can be bad leaves. Count the distinct full sets of each type orbit in that board.

Assign positive integer weights w_b to the support boards with common denominator den, and verify
    sum_b w_b >= den * 9^8,
    sum_b w_b * (# full sets in orbit O on board b) <= den * |O|
for every orbit O. Use exact integer comparisons, with signed 128-bit accumulated sums and capacities. Select a board with probability proportional to w_b and uniformly relabel colours within each type. Any fixed leaf in O is bad with probability at most
    [den * |O|]/[|O| * sum_b w_b] <= 1/9^8.
The union bound over t<9^8 leaves proves there is a board extending all of them.

The witness generator samples pairboards, partial pairboards, random row permutations, and local swaps. It greedily packs orbit capacities and may use a floating-point simplex to suggest an integer or rational weight vector. Each candidate is accepted only after the independent exact verifier reconstructs its board from the shared-occurrence position encoding, verifies all rows and Hall inequalities, reconstructs the distinct actual full sets and their orbit capacities, and checks the integer inequalities. The position encoding uses base nine with at most 24 digits, stored in unsigned 128 bits. The verifier can also read a saved certificate file without invoking any witness search.

**Observed result:** all 501 remaining profiles accepted, all with den=1, zero failures. A separate certificate-reading run checked that the certificate file covered exactly all 501 distinct keys in the residual profile file and verified every board and capacity again.

## 4. Reproduction

The three C++17 programs are standalone apart from their adjacent source includes; no external LP solver is required. GCC/libstdc++ and OpenMP are used. Build without defining NDEBUG, so all exact verification assertions remain active.

From the sims directory:

    g++ -std=c++17 -O3 -fopenmp enumerate9.cpp -o enumerate9
    g++ -std=c++17 -O3 -fopenmp analytic9.cpp -o analytic9
    g++ -std=c++17 -O3 -fopenmp solve9.cpp -o solve9
    mkdir -p k9-work
    export SNIPER_K9_DIR="$PWD/k9-work"
    export OMP_NUM_THREADS=4
    ./enumerate9 0 8
    ./analytic9 0 8
    ./solve9 "$SNIPER_K9_DIR/bad.bin" 0 501 300 > "$SNIPER_K9_DIR/cert9.txt"
    ./solve9 "$SNIPER_K9_DIR/bad.bin" verify "$SNIPER_K9_DIR/cert9.txt"

The enumerator generates the sorted binary profile files in the work directory. The analytic program generates the sorted residual file bad.bin (and diagnostic badblocks.bin and badcommon.bin). The solver uses deterministic profile-index seeds and emits its certificates in profile order. The expected last lines are:

    total profiles=13690993 onefull=12709751 occupancy=980257 cactus=52 blocks=432 bad=501 unique badblocks=238 common=0
    range 0 501 integer=501 rational=0 failed=0
    verified all 501 exact certificate profiles

Timing fields omitted. The observed binary residual file had SHA-256 c9bfab8fbc871eb1a0bb535bf30ab6c495ebabc9a563d2cfc28102a1e5ffcd10. The generated certificate text had SHA-256 cb8748067a8a1f0abfa8cebaf5fba78662329ce3d82db3dc6739b109bb526ec7. These hashes are aids to reproduction, not substitutes for verification. A different floating-point witness may also be valid if it passes the exact checks.

The source blobs used for the successful run are:
- enumerate9.cpp: 2a5cdfcd6d6855b2523549d9b022728aea894f15
- analytic9.cpp: 29207cc4a98119e2982f58dcc5682a0ef1c5a156
- solve9.cpp: 218a8e5d8a4eb803914661f50edd85f8ebc36d2a

Thus every sparse incidence orbit is covered by a proved analytic criterion or an exact integer certificate, and every dense profile has a universal board. This proves the claimed finite-order sharp threshold, conditional only on the stated analytic proofs and correctness/completeness of the explicit enumeration and integer computation. The general d>=10 problem remains open in this repository; no verified complete original-problem count increment.
