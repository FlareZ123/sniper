# Bounded obstruction to tagged digit-face improvement (Agent 92)

The normalized constant question is still open. This note excludes a wider but finite family of attempts to improve the coefficient 4 for the two-basis prefix cross sum. It is not a bound for unrestricted bases.

Fix a macro length m and a four-digit equal-radix block of length t^4. On the right use the two complementary 2-dimensional digit faces {0,1}, {2,3}, at macro tags P,Q respectively. On the left allow all four 2-dimensional faces {i,2+j}, i,j in {0,1}, at respective tag sets L_ij. All tags are subsets of {0,...,m-1}. This model imposes *carry-free* complete self coverage:
- (P+Q) intersect [0,m-1] = [0,m-1];
- ((L_00+L_11) union (L_01+L_10)) intersect [0,m-1] = [0,m-1].

Consequently the model allows switching the complementary left split with the macro block; it does not require one fixed pair of left faces.

For finite A,B write T(A,B)=(A+B) intersect [0,m-1]. The carry-free cross output contains a 3-dimensional full digit face at each macro tag in the corresponding one of four sets:
U_0=T(L_00 union L_10,P), U_1=T(L_01 union L_11,P),
V_0=T(L_00 union L_01,Q), V_1=T(L_10 union L_11,Q).
For example a left face choosing digit i from {0,1} and digit 2+j from {2,3}, added to the right {0,1} face, has union of the three active digit positions {0,1,2+j}; every combination of digits there can be realized without carrying by using zero in one summand's shared digit. Distinct orientations omit different digits. Each full face has t^3 elements, and pairwise overlaps have t^2, so the cross cardinality in the prefix [0,mt^4-1] is at least t^3 times
S=|U_0|+|U_1|+|V_0|+|V_1|
minus 6mt^2. Carries cannot delete these outputs. A strict improvement on the coefficient 4 within this model therefore requires S^4 < 256m^3. The exact integer exhaustive search in ../sims/tagged_faces92.cpp proves that no such tag sets exist for 1<=m<=16.

Completeness of search: self coverage at macro 0 forces 0 in P,Q and a complementary pair of left tags at 0. Relabeling the two indices within either digit-pair, without changing the carry-free cost, allows L_00,L_11 at 0; swapping P,Q and transposing the left type matrix preserves the conditions and S. With partial tags, pick the least uncovered macro index z. Any feasible extension must contain some witness x+(z-x), with 0<=x<=z and in an allowed complementary pair of types. Branch on every such witness, adding its two required tags; no tag removals occur. By induction on uncovered indices every feasible extension is represented by at least one path to coverage. Redundant tags can be ignored because S is monotone. Once P,Q are complete, run the analogous branching for the four left sets. Memoization only removes repeated states. The prune 2(|P|+|Q|)>=B is valid because the forced complementary zero tags make each of the four output sets contain P or Q respectively. Left-state pruning uses the actual monotone S. Here B is the least integer with B^4>=256m^3; only S<B is relevant. All bitmask operations are exact, and m<=16 keeps intermediate shifts within uint32_t. The program fails if any improving configuration is discovered. Local C++ exhaustive replay completed through m=16, with 781743 distinct right states at m=16 and 697729 complete right states below the prune. No numerical optimizer or carry assumption is used in the lower bound on actual cross output.

Scope: this excludes only these fixed finite macro lengths and carry-free complete self-cover conditions. It does not exclude carry-assisted self representations, arbitrary non-face sets, all macro lengths, or a better constant from another construction. The normalized limit remains unresolved. The earlier analytical lower coefficient from prefix-redundancy-agent92.md is unaffected.
