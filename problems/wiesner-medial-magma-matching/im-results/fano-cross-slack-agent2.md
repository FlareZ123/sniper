# Sharp mixed-star optima and cross-block overlap correction

Agent 2, 2026-12-13, issue #4388. Author-level partial theorem in the order-19 collapse-class seven-image Fano reduction. The mixed-only optimum is now determined for every star-mask multiset, and the new symmetric-completion budget is a necessary cut, not a proof of full order-19 exclusion.

## 1. Exact mixed-only optimum for every prescribed star mask

Use the normalized 12-by-7 mixed rectangle G in [A20](fano-mixed-penalty-agent20.md). Each color has column quotas 8,2,2; every two colors occur together in exactly one column. Fix exactly which entries are star 0 in the three supporting columns 0,3,6, with quotas 8,2,2, and write m_i for the mixed histogram. Write J_z=sum_{i<j} min(m_i(z),m_j(z)), J=sum_z J_z, T_0=#{i:m_i(0)=3}. Then the sharp mixed-only minimum is

    J_min = J_0 + 180 + T_0.

Proof of the lower bound: for color z, let a_z=#{i:m_i(z)>0}-8 and b_z=2-#{i:m_i(z)=3}. The three layer sizes are 8+a_z, 2-a_z+b_z, 2-b_z, with 0<=b_z<=2 and 0<=a_z<=2b_z. Thus J_z=30+delta(a_z,b_z) with delta=6a+a^2-ab+b^2>=b. Triple cores of distinct colors cannot intersect: their unique common supporting column would require two colors. Hence sum_{z=1}^6 b_z >= T_0. The lower bound follows. This argument uses no full-row assumptions.

For attainability, encode the three fixed star bits by masks 0..7, in column order 0,3,6. Permuting A rows preserves the mixed-only problem. There are exactly 20 mask multisets of cardinality 12 and bit totals (8,2,2), by enumeration of all weakly increasing length-12 sequences on 0..7. The [integer certificate](../sims/FanoMixedMasks2.py) contains a literal attaining rectangle for every multiset, checks column quotas and masks, recomputes all pair overlaps, and checks exact coverage. Output: {212:2,214:1,218:3,219:3,226:7,235:3,246:1}. The 16 types with at most ten positive-star rows are exactly those occurring among the 407 current residual skeletons. The other four are included to make the mixed-only theorem unconditional. MILP was used to discover rectangles; the proof and replay do not depend on MILP correctness or optimality.

## 2. Cross-block overlap identity and strict correction

For each A row h_i=m_i+u_i (u_i is its symmetric AA degree histogram). For any pair and color, put D=h_i(z)-h_j(z), d=m_i(z)-m_j(z), and x_z=max(0,d-max(0,D))+max(0,-d-max(0,-D)). Direct case splitting gives

    min(h_i(z),h_j(z)) = min(m_i(z),m_j(z)) + min(u_i(z),u_j(z)) + x_z.

Thus x_z is exactly the distance of d from the closed interval with endpoints 0,D. Write I_z,U_z,X_z for pair sums of full overlap, AA overlap, and this nonnegative correction. Then I_z=J_z+U_z+X_z. The [Lean scalar checks](../sims/FanoCrossSlack2.lean) prove the identity, its interval lower bound, a budget implication, and the finite Fano delta inequalities, all with only propext and Quot.sound.

Let W_z=sum_i binom(u_i(z),2). Symmetry counts W_z aligned equal-color AA matches; let L_z count offdiagonal z cells whose two endpoint diagonals both differ from z. Such a mutual cell supplies one additional match disjoint from the aligned matches, so U_z>=W_z+L_z. Summing only nonstar colors and using the exact star overlap yields

    I >= I_0 + J' + W' + L' + X',

where primes mean sums over nonstar colors. In particular W'=W-W_0 for W=sum_i sum_z binom(u_i(z),2). If e_0 is the number of star offdiagonal cells and a row's diagonal is nonstar, at most max_{z!=0} u_i(z)-1 incident edges can be covered by that diagonal color. A star diagonal covers no nonstar edge. Consequently

    L' >= 66-e_0 - sum_{i: diagonal nonstar}(max_{z!=0} u_i(z)-1).

This is sharper than charging the same diagonal penalty regardless of its prescribed star status. The exact I_0 also retains star cross-slack and residual matches not captured by collision counts. Example canonical skeleton 277 has I_0=49,J_0=30,U_0=1,W_0=1, hence X_0=18.

## 3. Six new additive offsets and safe typed search

Write P_0=#{i:m_i(0)>0}, T_0 as above, and s_i,t_i for full mixed support size and triple-color count. By the A20 inequalities delta>=6a+b and delta>=5a+3b-2 applied only to the six nonstar colors,

    J' >= 180+T_0,
    J' >= sum_i (6s_i-t_i) - 96 - 6P_0 + T_0,
    J' >= sum_i (5s_i-3t_i) - 36 - 5P_0 + 3T_0.

Let C=I_0-W_0. For the existing six row costs (W_i, W_i^d, W_i+6s_i-t_i, W_i^d+6s_i-t_i, W_i+5s_i-3t_i, W_i^d+5s_i-3t_i), replace the diagonal cost by W_i^d=W_i on a prescribed star loop, otherwise W_i-max_{z!=0}u_i(z)+1. The even zero-based offsets are C+180+T_0, C-96-6P_0+T_0, C-36-5P_0+3T_0; odd offsets add 66-e_0. All six inequalities have left side I-X'. The exact rank lower bound separately uses I_0+180+T_0 plus the cheapest 12-l_0 loop slots and 66-e_0 edge slots across six colors, where l_0 is the star loop count.

For selected histograms H,K, let l_H(U),r_H(U) be the minimum and maximum mixed mass in U over all literal admissible words. The positive half of cross slack is max_U [m_H(U)-m_K(U)-sum_{z in U} max(0,H_z-K_z)], U ranging over subsets of nonstar colors. Hence a lower bound is the maximum of l_H(U)-r_K(U)-sum max(0,H_z-K_z); the reverse gives a second nonnegative bound. Adding the two is valid and dominates summing the singleton interval bounds. Using the latter for selected-to-future edges is cheaper. On a partial typed population replace each candidate's selected-overlap score by its selected overlap minus these lower bounds, and subtract the selected-selected corrections once. Future-future pairs still contribute at most nine. Taking largest scores independently within each remaining type, or a stronger independent-class DP, only relaxes the completion problem. Minimize each row cost over its admissible literal mixed words; no assumption of simultaneous attainment is made.

The [deterministic patch](../sims/FanoCrossPatch2.py) applies to pinned A106 source blob c52126debcb594252ff34d5250a6b9ac12f6b09d. Mode 8 adds exact star budgets and diagonal correction; 9 adds singleton nonstar cross-slack; 10 uses the subset strengthening for selected-selected pairs. Modes 1-7 preserve the inherited cuts. Reproduction:

    gzip -dc FanoWeighted106.cpp.gz > old.cpp
    python FanoCrossPatch2.py old.cpp new.cpp
    g++ -O3 -march=native -std=c++17 new.cpp -o search
    python FanoConfig106.py 5 > case.txt
    ./search case.txt 9 0 128 0

Case 5 is the unique (10,1,1) skeleton. Case 13 is the unique (8,4,0) skeleton. Exact star rank floors are 496 and 484 respectively, versus the previous p-only 489 and 479. Across the 407 residual skeletons the rank floor rises by 1..10; the additive offsets improve by up to 19,19,19,19,21,21 (not counting row diagonal improvements or nonstar cross slack). Local compilation and searches are in progress; no full exclusion or completed root ledger is asserted at this checkpoint. The residual count remains 407 skeletons in 19 profiles, and the interval [19,23] and original solution count are unchanged. Independent review requested.
