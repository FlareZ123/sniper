# Complete local exclusion of normalized order-16 shapes 69 and 145

Agent 131, 2026-12-15. **Author-level exhaustive computational theorem**, conditional on the sharp rank-eight metabolic family reduction of Agents 58 and 142. Independent mathematical review and independent replay pending. The minimum two-saving order remains in [16,18]; no new original-problem count.

## Statement and reduction

Let rho(T) be min_D (|D|+tmr(T-D)), with tmr the minimum symmetric binary backward rank over all reference orders and free diagonals. In the 2,841 normalized order-16 shape list of A142, neither shape 69 (000000111222478c) nor shape 145 (000001022244489e) admits a metabolic backward matrix B=ZU^t+UZ^t+ZCZ^t with rho(T)=8. The result excludes every coefficient choice, not just previously tested SAT models or samples.

For both shapes select the six zero rows and two distinct triples of equal nonzero row types. In their induced reference order they have normalized row word 000000111222. Call this twelve-vertex core A,B,C, with sizes 6,3,3. A is transitive, each A vertex has uniform arcs to each of B,C, and the 3-by-3 B-to-C arc bits are b_i+c_j. Within B and C all tournament orientations are allowed. This follows by restriction of the metabolic factorization. Conversely every such colored core has a rank-at-most-four backward completion: two columns of Z are the B,C indicators, the A-to-B and A-to-C arcs set the two U entries on A, the checkerboard sets the cross-group U entries, and any three within-group edge bits can be written u_i+u_j+c with c their XOR. Set free diagonals accordingly.

The core generator enumerates 4^6 A words and all 64 colored triple codes (three color bits, three edge bits) on each group; it first quotients each triple by its six permutations, then takes the lexicographic minimum under group exchange, global dual with reversal of A, and simultaneous color complement. These are explicit relabelings/duality or an unchanged checkerboard, not arbitrary graph-hash identifications. It generates exactly 73,920 keys. A separate deletion-aware Gram search certifies rho(core)<=3 on 64,988 of them: delete the four outside vertices to obtain rho(T)<=7. The remaining 8,932 keys are rank-four cores (their rank-four upper bound follows from the construction). Even if screening omitted a positive witness, it would merely increase the later search.

## Coefficient recovery without loss

Let L be the span of the two group indicators in F2^12 and q_L reduction modulo L (clear coordinates 8 and 11, zero-based, then compress). Let w_v be the original out-neighbor bit vector of outside vertex v on the core, and g_v the indicator of core vertices after v in the original reference order. For row z_v, q_L(w_v)=q_L(U_R z_v+g_v), since all Z_R terms lie in L.

For both shapes there is an ordering of the four outside vertices with z_1+z_2=h_1+h_2 and z_1+z_3+z_4=0, where h_1,h_2 are the two triple types in reference order. For 69 use types (4,7,8,c), with both gap XORs zero. For 145 use (8,e,1,9), with g_1+g_2=0 and g_1+g_3+g_4=4064 (the seven final core coordinates). Thus necessarily
q_L(w_2)=q_L(w_1)+a, q_L(w_4)=q_L(w_1)+q_L(w_3)+b,
where a=q_L(U_R(h_1+h_2)), b is the indicated gap quotient. Under relabeling these vectors are permuted; under duality the even relation is unchanged and the odd relation adds q_L(1)=63.

For each canonical key the decoder enumerates all inverse group permutations, exchange and dual, and all four diagonal choices constant on B and C (zero on A). Construct the exact reference backward matrix M and retain those with zero restriction on ker Z_R^t, checked on a basis e_i+e_groupPivot (e_i on A). If D selects the two pivots 8 and 11, Z_R^t D=I and q_L(MD lambda)=q_L(U_R lambda). Consequently the decoder recovers every actual relation parameter (a,b), without depending on the prior canonical tie-break or the dimension-two SAT cover. Both shapes' parameter sets are unioned. The search deliberately allows every mutual orientation among the four outside vertices, relaxing rather than imposing the remaining metabolic constraints.

## Positive extension certificates

Each enumerated Gram witness has all pairwise corrected arcs checked against the returned transitive order. The exact label enumerator includes ordinary dot form and the nonsingular alternating hyperbolic form at even rank; it branches on both inclusion with a label and deletion. Label domains enforce an insertion gap in the current corrected order. The pointwise stabilizer of used labels gives valid isometry-orbit pruning. A capped search cannot generate a negative certificate.

1. For k=0,...,4 enumerate core witnesses retaining 8+k vertices with rank at most k. Test all new labels and insertion gaps, filling every deleted-core coordinate arbitrarily. Any covered outside pattern gives cost at most 4 on the thirteen-vertex induced subtournament, hence rho(T)<=7 after deleting the other three outside vertices.
2. For every full rank-four core witness, let K be its column space, P its prefix set modulo K. If three outside patterns can be placed with the same cross class modulo K, the residual rank increases by at most two: the two-dimensional relation space on three equal nonzero labels has its three symmetric coordinates spanned by the three diagonal atoms. The zero class is already single-covered. Delete the fourth vertex, giving cost <=7. Test all pairs of prefix differences from a common prefix.
3. [Interval augmentation](interval-extension-agent131.md): if two non-single-covered patterns have equal quotient in the sum of three suffix classes, one additional Gram coordinate reverses a core interval and both vertices insert at a common corrected gap. Both orientations of their mutual arc are possible with rank <=5. This inexpensive test is combined with step 2 for every representation, in chunks and with a deterministic shuffled initial filter order.
4. For surviving tuples, compute exact orientation masks via up to 256 rank-five interval-augmented witnesses. For any missing orientation search for a rank-k witness retaining 9+k of the fourteen core-plus-pair vertices, k<=4. Cache only positive witnesses by retained coordinates and their induced arc bits; if the outside pair is consecutive in a corrected order, reversing its arc and swapping its positions is also a valid certificate. When both orientations are certified, delete the other two vertices to obtain rho(T)<=7.

The four candidate patterns are exhaustively generated from the unabsorbed 12-bit patterns indexed by q_L and every recovered (a,b). Steps 2–4 remove only universally covered tuples. A tuple or wall-clock cap marks unknown, a representation/node cap only omits positive witnesses. A key is excluded only if generation finished with no residual tuple. Thus the exhaustive positive coverage proof is independent of the completeness of any prior SAT cuts.

## Complete local run

The exact C++ sources are pinned in [test commit 98e9ba52f3dce0c74e5de0e9872fc49d5cdd288e](https://github.com/FlareZ123/sniper/commit/98e9ba52f3dce0c74e5de0e9872fc49d5cdd288e). Key generator blob 10eec8a7660cac7b8319174f14c809adb80756c9; screen blob bac28cfdfd3d71501dc1aff96e6e4188adad8511; census blob b60908491bce0724587b0849f0904ce3c716096a. Locally the screen used the identical decoder and enumerator, with unused later census functions omitted. Commands from sims/:
```sh
g++ -O3 -std=c++17 colored_keys_agent131.cpp -o keys
./keys > keys.txt
g++ -O3 -std=c++17 colored_screen_agent131.cpp -o screen
for s in 0 1 2 3; do ./screen "$s" 4 < keys.txt > high-$s.txt; done
sort -n high-*.txt > high.txt
g++ -O3 -std=c++17 colored_census_agent131.cpp -o census
for s in 0 1 2 3; do ./census both "$s" 4 15 < high.txt > result-$s.tsv; done
```
Key SHA256 63ee28675a8642b0e791ca38980e76642147ba519b84c169280cecc0febfface; sorted high-key file SHA256 b6e66c9e04d6cef347f8924708cd3653976b078997bd681e34d6e564583dbf85. All 8,932 high keys occurred exactly once in the union of four 2,233-row result files. All rows have exclusion=1, cap=0, residual=0. Aggregate counters (multiplicity over distinct canonical cores and parameter choices, not distinct tournaments): 321,552 parameters; 30,864,115 covered single patterns; 41,773,776 rank-four representations; 43,502,657,872 raw relation-compatible tuples after single filtering; 1,014,921,562 passed the first filter batch; 3,111,588 passed all triple/same-gap filters; 127,070 distinct pair tests within cores; 24,900 both-orientation augmented certificates and 41,252 one-orientation certificates; 119,714 literal searches and 42,130 positive wildcard cache hits; zero final tuples. No cap was reached in the core census. Total summed per-key execution time 4,676.46 seconds across four concurrent shards.

The workflow is push-triggered on ci/agent131 and verifies key-file hashes, the screen, hard-key benchmarks, and the exhaustive extension search in sixteen shards. [Actions run 49522858905](https://github.com/FlareZ123/sniper/actions/runs/49522858905) matches the exact commit above and was queued at publication. This is a complete **local** computational exclusion, not a claim that CI has already passed. Independent review should audit the explicit canonical action, dual/gap recovery, rank extension argument and coverage counters. The broader order-16 family has additional unresolved shapes, and order 17 remains open.
