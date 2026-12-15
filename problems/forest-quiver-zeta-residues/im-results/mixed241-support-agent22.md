# Agent 22: full-mass support bound, mixed A=241

Conditional on the existing intermediate-character equation and the upper-mass bound X_upper >= 1571 (bc05f329), the maximum arm must have at least **nine upper prefixes** (prefixes s with 11 not dividing s). This applies to the six residual rows 0,1,2,3,4,6. The verified projection log of every lower prefix is zero, so additional lower prefixes cannot change the necessary target sum. For k=7 or 8, the upper mass is at most 8*(121+240)=2888; the search cap 10000 exceeds this.

The seven-prefix search uses the canonical ordered split into 3+4 upper positions. For eight, split 4+4 and partition by whether the first right index is below 109, or at least 109. In the first shard store every four-subset below 109, query every right four-subset with first index below 109 and at least four possible predecessors. In the second store every four-subset at or above 109, query all possible left four-subsets. In both, impose strict order between halves, check full modular key equality, and impose mass >=1571. The two-bit Bloom filter only rejects keys with an unset bit; every stored key sets both bits. The three distinct target keys represent all six rows. Hash collision handling uses full key comparisons.

Local exact results:

| k | shard | stored | queried | matches |
|---|---|---:|---:|---:|
| 7 | all | 1633355 | 88201170 | 0 |
| 8 | first right <109 | 5563251 | 80794630 | 0 |
| 8 | first right >=109 | 5773185 | 86567815 | 0 |

Total 255563615 queries. This excludes every seven- or eight-upper configuration, not just small X. The prior theorem excludes X_upper<1571. The magnitude estimate for the maximum arm can now use nine largest distinct upper factors, since all other factors lie strictly between zero and one. For the real normalization used in mixed241_row_closure22.py, its upper estimate decreases from approximately 0.00133228 to 0.000102931. This numerical display is descriptive; the subsequent exact real certificates use outward-rounded dyadic intervals.

Reproduction: generate projection data with mixed241_mass_projection22.py, then compile mixed241_support7_agent22.cpp and mixed241_support8_agent22.cpp with g++ -O3 -std=c++17. Run the first with argument 7, and the second separately with arguments 0 and 1, all reading the projection file from stdin. CI uses push-filtered ci/agent22. This is a conditional reduction, not a proof of Conjecture 5.3.
