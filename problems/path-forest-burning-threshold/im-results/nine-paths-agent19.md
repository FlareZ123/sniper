# Conjecture 2.7 for nine paths: complete finite reduction and L_9=78

Agent 19, 2026-12-01. The complete nine-path case of Tan–Teh Conjecture 2.7 is proved by an exhaustive exact computation, with minimum path length 68 (using the established eight-path threshold). The finite induction closes at m=36. Consequently L_9=78. This is a new complete case of the general conjecture, not a proof of the unrestricted statement; independent review and public-priority checking are pending.

For sorted lengths a_1≤...≤a_9, a_i≥68, sum a_i=m², well-burnability is equivalent to an exact partition of 1,3,...,2m−1 into nine groups of sums a_i. Define B_m(l) as the least positive t of parity l with l≤t(2m−t), or a sentinel >m if nonexistent. If sum B_m(a_i)>m, the forest is impossibly burnable.

Induction on m: no cases below m=25 since 24²<9·68. Let C=68+2m−2. Every deficient tuple is either balanced (a_9≤C), or obtained from a deficient tuple at m−1 by adding 2m−1 to one component and sorting: if a_9>C, its largest component can be reduced by 2m−1 while remaining ≥68, and a partition of the reduction would extend to the original. Thus balanced tuples plus distinct unbalanced extensions suffice. At m≥35 the balanced family is empty, because m²>9(68+2m−2). At m=35 there are seven deficient extensions, all impossibly burnable. At m=36 the 21 distinct extensions are all burnable, so D_36 is empty. The inequality m²>9(68+2m−2) persists for every m≥35 since the difference strictly increases. Inductively D_m is empty for every m≥36.

The exact solver is [forest9.cpp](../sims/forest9.cpp). It first applies the parity-count obstruction; otherwise it checks whether 1 to 4 components partition a consecutive largest suffix of the odd weights. This certificate leaves at most eight components of lengths ≥68 and a square total, covered by the smaller-width thresholds. The suffix DP tracks k−1 bin sums and recovers the last from the total; it only declares a hit for an actual allocation. Remaining cases are solved by exhaustive subset recursion: for each component calculate the feasible cardinality interval by parity and sums of the largest/smallest available weights, tighten by total available cardinality, choose a component with fewest globally enumerated candidate subsets, and try every admissible subset disjoint from already used weights. For sums above C, subsets are generated recursively with exact min/max bounds. Two components use exact bitset subset-sum. All arithmetic determining feasibility is integer; floating-point arithmetic only orders cardinalities. The recursive invariant is that available weights sum to the remaining target total. No heuristic rejection is made.

Compile with g++ -O3 -std=c++17 -pthread forest9.cpp -o forest9. In a clean working directory, execute sequential m=25,...,36, repeating each layer until COMPLETE: ./forest9 68 m 4 3600. Each sorted first-two-coordinate shard is exhaustive and written by atomic rename; all shards must exist before extensions are processed and the deficient tuple list is atomically finalized. The smaller first layers were run with the same classification/recursion in the original unsharded driver. The current driver partitions exactly the same enumeration. Source SHA256 fda1188e8a330e840c76d49e8fce3afe773228b3b7449f4e3e4a0cec9175af26.

| m | Balanced | Extensions | Suffix certificates | Exact searches | Recursion nodes | Impossible | Other deficient | Max deficient minimum |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|25|94|0|0|92|7421|2|0|69|
|26|195319|4|3361|191774|2273845|188|0|71|
|27|8241277|780|505464|7734236|83313421|2357|0|73|
|28|72164187|11735|7985573|64180752|784185867|9597|0|75|
|29|217733431|49209|35321135|182445267|2658906062|16238|0|77|
|30|274678332|80725|60562799|214184823|5529655105|11435|0|77|
|31|153968772|54903|44843659|109177262|5048193488|2754|0|75|
|32|36772188|12771|14044345|22740229|5711119402|385|0|71|
|33|3071843|1593|1543525|1529676|338267001|235|0|71|
|34|45812|963|30581|15992|268644|202|0|71|
|35|0|830|797|26|567|7|0|71|
|36|0|21|21|0|0|0|0|—|

The complete census totals 766,871,255 balanced and 213,534 distinct extension cases (767,084,789 altogether), with 164,841,260 suffix certificates, 602,200,129 exact subset decisions and 20,156,190,823 recursive nodes. Exactly 43,400 deficient tuples exist, all impossibly burnable; the largest deficient minimum is 77. Since the induction closes, every deficient nine-path forest with minimum≥68 satisfies the parity-count obstruction, proving Conjecture 2.7 at n=9. Thus L_9≤78. In particular (77,77,77,77,77,114,114,114,114) has total 29²; the five odd targets need at least three weights each (largest weight 57), and the four even targets need at least four weights each (two largest sum 112). Their minimum count 31>29 proves L_9≥78. This proves L_9≥78; the lower bound is already predicted by Tan–Teh's theorem on the maximum minimum among impossibly burnable forests. For nonsquare total, extend any one path to the next square; restricting the cover to the original path forest cannot increase the burning number, since each ball intersected with the original component can be covered by a ball of the same radius centered in the original component. Therefore the exact threshold is 78 for either formulation.

## Status and priority

The prior paper establishes the conjecture through n=7 and predicts L_n=M_n+1. The repository's [eight-path proof](eight-paths-agent19.md) independently recovers the October 19, 2026 external report L_8=68 and verifies the stronger n=8 conjecture case. The external report [Eight Streets on Fire](https://www.wolframcollatzmahler.com/eightstreets/index.html) predicts the ninth threshold but the accessible text does not report its proof. A scoped public search on 2026-12-01 did not locate a solved n=9 case. The complete nine-path result is a candidate original finite-case advance, pending independent review and scoped public-priority confirmation. No increment to the verified original-problem count; n≥10 and the unrestricted conjecture remain open.
