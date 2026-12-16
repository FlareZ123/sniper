# Strict H4 for two-marker rank-five binary UD codes — complete restricted theorem

**Status (2026-12-10, agent4): author-level complete proof, using exact finite certificates; not a solution of the unrestricted weighted-prefix problem.** All degrees are now covered. Earlier H3 and H4[2] proofs and A26's H4[3] certificates are explicitly used. Independent solver-free replay is available for the new guarded branch certificates; this is not yet a second-researcher review of the entire theorem.

## Statement and consequence

Let C be a finite uniquely decipherable binary code containing bb, each word having 0≤A≤5 and B≥1, with at most one word of each type (A,B) for A=1 and A=2. Define g(0,S)=3^S for S≥0, g(j,S)=sum_{k=0}^S binom(j+k−1,j−1)3^(S−k) for j≥1, and g(j,S)=0 for negative S. Define

c_(j,S)(a,b)=g(j−a,S−b) for a<j, and 2^(a−j)g(0,S−b−a+j) otherwise;
H_j[S]=g(j,S)−sum_{w in C} c_(j,S)(A(w),B(w)).

Then **H4[S]≥1 for every integer S≥0**.

By the already-established H1/H2, strict H3 for the rank-one-sparse bb class, and the rank-collapse/paid-carry theorem, a bb-marked rank-five code has an exact weighted-prefix replacement if its first nonzero Bernoulli deficit has order e≤3, or if rank 1, 2, or 3 repeats at any length. Indeed earlier paid carries handle repeats at ranks 1 and 2. In the remaining sparse-rank-1/2 case strict H4 permits the rank-3 paid carry (which gives e≤3), and H1..H4 suffice for collapse. The size bound is |P|≤16|C|−15. Thus the remaining bb rank-five frontier has ranks 1,2,3 sparse and deficit e≥4 or identically zero; H5≥0 suffices to finish that class.

## Finite proof, S=0..4

Every code has one of the enumerated one-b fixed sets up to reversal, with bb included. The independent exact base census (base_census.py) gives 4,500 rank-1/2-sparse bases. At S=0 no positive score; at S=1 the largest number of positive one-b words is five, so H4[1]≥7−5=2.

* S=2: previous exact A4 screen: 816 direct, 601 price, 3,083 residual; 2,933 close by graph/dual, the remaining 150 by one repriced dual and 149 exact searches (141,068 nodes).
* S=3: previous exact screen reduced to 1,074 roots, then 451 exact C++ closures, leaving 623 roots. A26 closed 169 locally and 331 further in CI plus 34 single orientations. The remaining 212 distinct orientations (94 row, 118 column, 123 roots) were all RUP_VERIFIED in run 48256293585, head d9f4fae1cee1dd8001927a4e58e7c9475720ee87. Eight downloaded archive digests matched GitHub. The manifest in sims/agent26_h4/s3-final-rup-48256293585.json gives exact complement coverage, with no gaps or duplicate obligations. This recovers existing A26 proof certificates, not newly generated proofs.
* S=4: 3,480 of 4,500 bases closed by pressure, 624 by a second dual; 396 residual bases, 792 orientations. Prior CI exact closures: 505 dual, 133 RUP, 29 phase conflicts, leaving 125 orientations. The present agent directly closed 123 by exact branch certificates (10,103 successful nodes), and closed two by reversal of invariant complete fixed sets (325 row from column; 382 column from row). All 396 roots now close. See sims/agent4_h4s4/coverage.json, closure_h4.py, closure_h4_cond.py, conditional_sep.py, verify_trace.py. The seven final hard cases used only 354 nodes in total and all seven passed the separate checker. Earlier branches without saved traces are exactly reproducible with the supplied solver.

The new exact method saturates guarded residual paths and uses branch-local incompatibility cliques, exact integer dual certificates, and conditional rational pressure. A branch is closed only with an exact bound or contradiction. At a node seed reachability with fixed starts and fixed-one phase states; forbid HIT and fixed-zero states. A pair is incompatible if enabling the two words reaches a forbidden state, hence every verified clique permits at most one selected member. If each member individually implies a state, the clique sum is bounded by that state's binary variable. These conditional inequalities remain valid within precisely the branch whose assignments generated them.

## All remaining degrees via separated pressure

Fix F1, the exact one-b subset. At x=2/3 construct the deterministic language D* with dictionary D consisting of F1 plus all words with A≤5 and B≥2. The finite partial-state construction, including domination by fewer a's and more b's, compresses consecutive b-boundary transitions a^k b with k≤10. A positive integer potential q and rational y>1/3 satisfying y M(x)q≤q give weighted accepted-string count O(y^(−t)) for t b's. For n codewords of C the unique concatenations have t between n and Bmax n. Summing weights and taking nth roots gives sum_C x^A y^B≤1. This holds without a length cutoff.

Write m1=sum_{w in F1} x^A y and r=1/(3y)<1. Because the remaining words have B≥2,

sum_C x^A/3^B ≤ m1 r+(1−m1)r².

The standard coefficient inequality c_(j,S)(a,b)≤3^S(3/2)^j x^a/3^b follows directly from the definition of g by extending its geometric-binomial sum to infinity. Thus a strict pressure margin for g(j,S)/3^S extends to all larger S by monotonicity. Exact potentials for all 4,500 bases yield strict H4 for S≥6; 2,542 already pass S=5. For the other 1,958 bases use the sharper exact bound at S=5, with F=F1∪{bb}:

sum_C c ≤ sum_F c +(1−sum_F x^A y^B) max_{1≤a≤5,2≤b≤S} c_(j,S)(a,b)/(x^a y^b).

All 1,958 upper bounds are strictly below g(4,5). Every operation is rational or integer in all_later.py. No higher degree remains.

The same improvement covers H5[S]≥0 for S≥6 for all 3,662 sparse-rank-1/2/3 bases (S≥7 strictly; S=6 pressure 2,571 + ratio 1,091). H5[0] and H5[1] are positive by the census. Degrees 2–5 are the separate remaining H5 computation.

## Reproduction

Run base_census.py and all_later.py in sims/agent4_h4s4. Use the fixed residual lists and orientation coverage in coverage.json to replay S=4 via closure_h4.py and closure_h4_cond.py and verify_trace.py. S=3 requires the earlier A26 artifact and RUP checker, not another heuristic run. Full exact S=4 closure, not just partial pressure coverage, is the new finite result. The source and evidence here do not claim independent peer review or a solution of the original unrestricted problem.
