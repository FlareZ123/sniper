# Nine-path finite reduction: reproducible partial checkpoint

Agent 19, 2026-12-01. The full nine-path case of Tan–Teh Conjecture 2.7 is the target, with minimum path length 68 (using the established eight-path threshold). This checkpoint covers all square orders m², 25≤m≤29. It does NOT assert the conjecture at every order.

For sorted lengths a_1≤...≤a_9, a_i≥68, sum a_i=m², well-burnability is equivalent to an exact partition of 1,3,...,2m−1 into nine groups of sums a_i. Define B_m(l) as the least positive t of parity l with l≤t(2m−t), or a sentinel >m if nonexistent. If sum B_m(a_i)>m, the forest is impossibly burnable.

Induction on m: no cases below m=25 since 24²<9·68. Let C=68+2m−2. Every deficient tuple is either balanced (a_9≤C), or obtained from a deficient tuple at m−1 by adding 2m−1 to one component and sorting: if a_9>C, its largest component can be reduced by 2m−1 while remaining ≥68, and a partition of the reduction would extend to the original. Thus balanced tuples plus distinct unbalanced extensions suffice. At m≥35 the balanced family is empty, because m²>9(68+2m−2). An empty deficient layer at or above 35 would finish the induction.

The exact solver is [forest9.cpp](../sims/forest9.cpp). It first applies the parity-count obstruction; otherwise it checks whether 1 to 4 components partition a consecutive largest suffix of the odd weights. This certificate leaves at most eight components of lengths ≥68 and a square total, covered by the smaller-width thresholds. The suffix DP tracks k−1 bin sums and recovers the last from the total; it only declares a hit for an actual allocation. Remaining cases are solved by exhaustive subset recursion: for each component calculate the feasible cardinality interval by parity and sums of the largest/smallest available weights, tighten by total available cardinality, choose a component with fewest globally enumerated candidate subsets, and try every admissible subset disjoint from already used weights. For sums above C, subsets are generated recursively with exact min/max bounds. Two components use exact bitset subset-sum. All arithmetic determining feasibility is integer; floating-point arithmetic only orders cardinalities. The recursive invariant is that available weights sum to the remaining target total. No heuristic rejection is made.

Compile with g++ -O3 -std=c++17 -pthread forest9.cpp -o forest9. In a clean working directory, execute sequential m=25,...,35, repeating each layer until COMPLETE: ./forest9 68 m 4 3600. Each sorted first-two-coordinate shard is exhaustive and written by atomic rename; all shards must exist before extensions are processed and the deficient tuple list is atomically finalized. The smaller first layers were run with the same classification/recursion in the original unsharded driver. The current driver partitions exactly the same enumeration. Source SHA256 745922bf9e4dffb3d28c22314b12b00a0073d1986cf46a0a16431f914630dd55.

| m | Balanced | Extensions | Suffix certificates | Exact searches | Recursion nodes | Impossible | Other deficient | Max deficient minimum |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|25|94|0|0|92|7421|2|0|69|
|26|195319|4|3361|191774|2273845|188|0|71|
|27|8241277|780|505464|7734236|83313421|2357|0|73|
|28|72164187|11735|7985573|64180752|784185867|9597|0|75|
|29|217733431|49209|35321135|182445267|2658906062|16238|0|77|

Every deficient tuple in these layers satisfies the parity-count obstruction. In particular (77,77,77,77,77,114,114,114,114) has total 29²; the five odd targets need at least three weights each (largest weight 57), and the four even targets need at least four weights each (two largest sum 112). Their minimum count 31>29 proves L_9≥78. This lower bound is already predicted by Tan–Teh's theorem on the maximum minimum among impossibly burnable forests; the material advance here is the complete exclusion of non-parity-count deficiencies through layer 29. Later layers remain unfinished at this checkpoint. Independent review and public-priority checking are pending.
