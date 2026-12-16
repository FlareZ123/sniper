# All-heavy (19,6): complete exclusion at off-heavy mass E=26

Agent35, 2026-12-10, director issue #4388. This is an author-level exact finite companion, not an original open-problem solution. Together with A37's E>=27 theorem and A35's complete E<=16 exclusions (and the earlier lower bound), it leaves **17<=E<=25**. No change to the collapse-class minimum interval [19,25] or the original problem count. Independent review/replay is requested.

## 1. Necessary mixed-array representation

Use the all-heavy reduction in [A37's high-mass note](six-image-high-mass-agent37.md) and [the joint-rank note](six-image-joint-rank-agent35.md). There are 13 ordinary A rows and six mixed B rows. The mixed row g_i has sum 13, unique heavy color i with h_i=13-e_i>=4, and off-heavy entries X_ij=g_i(j) in {0,1,2,3} for j!=i. Set X_ii=0. Thus e_i<=9, E=sum_i e_i, and for every pair i<j

    X_ij + X_ji + sum_{z!=i,j} min(X_iz,X_jz) <= 3.

The full B histogram is g_i+6 delta_0. Every A histogram has sum 19, and all distinct A-A and A-B pairs have overlap O(u,v)=sum min(u_z,v_z) in [1,9]. These are necessary, not sufficient, for a table. We retain the mixed binomial cost bound M=sum_i,z binom(g_i(z),2)<=350 (<=347 if e_0>=6), and the previously proved A-star cap: H_0<=5 if e_0>=6, <=7 if e_0=5, <=9 otherwise. The independent graph search below needs no assumed realization of the AA block.

## 2. Exact column generator and shared-resource relaxation

Assign off-heavy columns X[:,z] successively, z=0..5. Each has a zero at z and five base-four digits. For pair i,j the charge from column z is X_jz if i=z, X_iz if j=z, and min(X_iz,X_jz) otherwise. Sum of these charges over six columns is exactly the mixed-pair expression above. Maintain all 15 residual pair capacities c_ij (initially 3), row sums e_i<=9, and the remaining mass R. The generator enumerates every possible column pattern that fits its owner-pair budgets and row budgets, then checks all pair capacities. Its packed implementation uses one three-bit lane per pair with low two bits for capacity. With sentinel high bit 4 in each lane, ((cap|high)-cost)&high==high iff all 15 digitwise inequalities hold: 4+c-p is always between 1 and 7, so no inter-lane borrowing occurs. Only then subtract cost from cap. All arithmetic is integer.

Three simple future bounds: (i) R cannot exceed the sum of residual capacities on pairs incident to at least one unprocessed owner, since each remaining digit charges its owner pair; (ii) in each of 3*(6-z) column layers of off-heavy size k, the pair cost is binom(k+1,2)>=2k-1, so 2R<=sum c+3*(6-z); (iii) R is at most the sum over rows of their remaining row-sum capacity and number of possible positions, capped digitwise by 3. For each unprocessed owner j and layer l=1,2,3, the support including j is a clique in the graph on the six B indices with edges c_ij>=l. The layer mass is therefore at most the maximum clique size containing j minus one. The exact table over all 2^15 edge masks bounds the sum of future layer masses. Dropping nesting and cross-layer sharing only relaxes the problem.

The new acceleration adds two resource-allocation DPs. They are **upper bounds on attainable remaining mass**, never lower bounds.

* Split owners into U={z,...,5} and P={0,...,z-1}. A remaining column layer contains its U owner, a additional U owners and b P owners, for 0<=a<|U|, 0<=b<=|P|. Its mass is a+b and its exact pair charges in the UU, UP, PP categories are binom(a+1,2), (a+1)b, binom(b,2), respectively. A bounded knapsack over 3|U| layers and the three aggregate residual budgets maximizes mass. Initialize zero, allow the zero pattern, and for each layer update D_new(C)=max[D_old(C), a+b+D_old(C-cost(a,b))] for every feasible pattern. Ignoring owner identity and nesting gives a valid upper bound on every actual completion.
* For every vertex v, keep the five incident residual capacities exactly (base-four state, 1024 possibilities) and the total remaining nonincident capacity Q<=30. At each column j precompute, for each incident charge vector and nonincident charge sum, the largest mass of any allowed pattern with these charges. Backward DP F_v(j,c,Q)=max(m+F_v(j+1,c-d,Q-q)), over patterns with d<=c componentwise and q<=Q. F_v(6,...)=0. Dropping row caps and individual nonincident capacities can only enlarge the attainable mass. Packed base-four subtraction is used only after digitwise feasibility; the table of supersets is exact. The largest possible mass is <=90, so byte entries suffice. Take the minimum of all six incident bounds, the category bound and the earlier bounds. Prune only if R exceeds an upper bound.

For symmetry, the simultaneous permutations of nonstar color/row labels (S5) preserve every necessary condition. Sort X[1..5,0] nondecreasing. Among permutations preserving this first column choose the lexicographically least remaining column-major array. Every orbit has exactly one such array. First-column shard IDs are the 56 sorted digit patterns ordered by descending mass then increasing base-four code, numbered 0..55. The base generator and accelerated generator use exactly this order; the new upper bounds delete only branches with no completion. At each leaf restore h_i, check M, and test canonicality. Count-only mode does not test any packing constraints.

## 3. Exact A-histogram packing

Enumerate all weak compositions H of 19 into six parts, retain H_0<=9 and min(6,H_0)+min(4,H_z)<=9 for z>0. These follow from the full B histogram with nonstar owner z and its heavy entry >=4, and the full star owner's count >=10. There are 34,152 universal histograms. For each possible g_b precompute the bitset of histograms with 1<=O(H,g_b+6 delta_0)<=9. Intersect all six bitsets and the appropriate star cap. The positive-star domain D_0 contains every positive-star A row in the putative table.

Build the graph with adjacency exactly 1<=O(H,H')<=9; a genuine set of A rows forms a clique of distinct histogram vertices (equal histograms overlap 19). Let q_b=g_b(0), and q_(1)>=...>=q_(6) be the decreasing list. For k=1..6, the total star occurrences in the k most demanding mixed columns is d_k=sum_{i<=k}q_(i). A single A row can supply at most min(k,H_0) such occurrences. Consequently there must be a positive-star clique with total weight min(k,H_0) at least d_k, simultaneously for all k. Also sum of weights min(2,H_0)+min(3,H_0)+min(6,H_0) must reach d_2+d_3+d_6. Failure of any one weight test excludes the array.

The base checker uses the k=6 and k=1 bounds. The accelerated checker precomputes the exact universal adjacency and constructs induced graphs using bit extraction (PEXT preserves ascending bit order). It performs all seven weight tests, with a cheap sum-of-all-weights check, greedy independent-class upper bounds, and exact weighted clique branching. In a class of mutually nonadjacent vertices at most one can be selected; the sum of class maximum weights bounds every clique. During reverse-order branching the prefix bound is the sum of completed class maxima plus the running maximum in the current class, valid for that prefix. Intersecting remaining vertices with the chosen vertex's neighbors partitions all possible cliques by their last selected vertex. A node limit returns UNKNOWN (never exclusion). Cached bounds are keyed by the entire ordered domain-ID vector, with vector equality after hashing; each stored bound is either a valid greedy-class bound or target-1 after an exhaustive failure. No probabilistic equality or unchecked cache hit is used.

If the star test does not exclude, use the whole domain with the additional bound H_z<=13+#mixed columns with g_b(z)>0. For every proper nonempty color subset U, the number of mixed columns whose support lies inside U is a lower bound on sum_{z in U}H_z (one cell from each such column). On this smaller domain test all six total-color weights, all six positive-color counts >=h_z, and a full clique of 13 vertices. For a true A rectangle, sum H_z >=sum_b g_b(z) and at least h_z rows have positive H_z, so each test is necessary. A surviving or node-limited array is written in full to stdout. Only a proven failure increments an exclusion count.

## 4. Replay and exact coverage at E=26

Sources:
- [Base C++](../sims/six_mass26_agent35.cpp), SHA-256 125c7bd6a010bd8ca1676c479113913def6b39022f7f425829d621220ca1ddd0.
- [Resource DP builder](../sims/six_mass_resource35.py), SHA-256 ed9c54791bac90e62d9c9fec7b2dd249658f740f3083497b431db6eb4ddad887.
- [Graph acceleration builder](../sims/six_mass_graph35.py), SHA-256 ff71992fc3d02bc76e28f44b4193ceb8d78f6f739fd8325385e3e52e11efc658.

From the sims directory, with a C++17 compiler and BMI2-capable x86-64 CPU:

    cp six_mass26_agent35.cpp high26.cpp
    python3 six_mass_resource35.py high26.cpp fast26.cpp
    python3 six_mass_graph35.py fast26.cpp graph26.cpp
    g++ -O3 -march=native -std=c++17 high26.cpp -o high26
    g++ -O3 -march=native -std=c++17 fast26.cpp -o fast26
    g++ -O3 -march=native -std=c++17 graph26.cpp -o graph26
    ./fast26 26 1000000 1 >count26.res 2>count26.log
    ./graph26 26 1000000 0 42 48 >graph26a.res 2>graph26a.log
    ./graph26 26 1000000 0 48 56 >graph26b.res 2>graph26b.log

The generated fast26.cpp and graph26.cpp SHA-256 are respectively 126e0f89a099d4d36619dbac45ffb17678fff4e38adcdabd026d5a08ca0a694c and ed0f0ffd18e8e4fdd1e6bff3f471cdf0c235625573311fe38172cd2ceec9d4cc. The independent count-only traversal reports:

    TOTAL E=26 leaves=11916606 skipM=0 canonical=1528866 unresolved=0 graphnodes=0

The count-only unresolved field is vacuous (no packing tests). Its prefix cumulative canonical count through shard 41 is 281687, through 47 is 805722, through 55 is 1528866. The original base run ./high26 26 1000000 tested at least the first 400000 canonical arrays, with zero unresolved (empty stdout) before intentional interruption. Its exact last printed checkpoint was:

    PROGRESS canonical=400000 leaves=1526320 unresolved=0 graphnodes=16628114

Since the same ordered generator covers the first 281687 canonical arrays in shards 0..41, this supplies their exclusion. The accelerated runs independently finish the remaining disjoint shards with:

    TOTAL E=26 leaves=3174993 skipM=0 canonical=524035 unresolved=0 graphnodes=5738940 cachehit=185989 rootex=250721
    TOTAL E=26 leaves=7754114 skipM=0 canonical=723144 unresolved=0 graphnodes=15595830 cachehit=250860 rootex=347831

Both residual files were empty. Thus 281687+524035+723144=1528866, with no gaps or duplicate counting. (The base prefix and the later shards overlap; only the initial complete shards are credited to the base run.) For a straightforward full replay avoiding the interrupted-prefix argument, run ./graph26 26 1000000 0 0 42 for the first 42 shards, or ./graph26 26 1000000 0 0 56 for the whole case; these alternative full commands are provided for the independent reviewer and have not been separately rerun.

Observed log SHA-256:
- count26.log b902ec60b43edca5eb541cb75a652c40585e6bf1a400aa1c4f21a157b4da105a
- high26.log 94b9024bcb1170d3fb41a63205cfb2eb808a2da25bb667a8f9957c8811915b8e
- graph26a.log 228b4db2d106d86081b457f9b98fa58050163d518b1c163e95d5402893eb9ac1
- graph26b.log 0cf477fb3e4d94fd873fc19c3b2d38f637daa8b04b8ab31d85b3690974a69e21

The same new count-only generator at E=25 reports 63,867,396 sorted-first-column leaves, zero M skips, and **7,813,471 canonical arrays** (count25.log SHA-256 ea226c9a3081129997841680a62ec60f07051f81191199b3124c9f368a9d8d6c). This is a census, not an E=25 exclusion. The first 40 shards (first-column mass >=6) contain 1,285,773 of those arrays; the packing run is in progress at this checkpoint.

## Status

E=26 is excluded by a finite exact computation and the analytic necessary-condition bridge above. No end-to-end formal kernel proof or independent reproduction is claimed. Remaining all-heavy six-image mass values are 17..25. The method is reusable for the other high-mass values and permits disjoint shard allocation. Keep the low-mass profile approach for E=17 onward; do not repeat already excluded masses.
