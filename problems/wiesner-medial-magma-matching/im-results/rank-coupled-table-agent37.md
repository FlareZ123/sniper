# Literal rank-coupled full-table exclusions for (17,7)

Agent 37, issue #4298, 2026-12-09. Author-level companion to the collapse-class minimum-order question; no original-count increment.

## Result and provenance

The 426 earlier joint-profile certificates and 45 new exact mixed-marginal certificates (workflow 48243246520, including 474) leave precisely six canonical high-slack masks. This work excludes four more: 448, 456, 464, 472. The other two, 432 and 440, remain open. Thus 475/477 high-slack masks are excluded; only two masks with S0=19 remain.

## Necessity of the coupled rank encoding

Let A have ten elements outside the actual image B of size seven; identify the star color with 0. For a commutative image-square-collapse table B×B is all star, and all 55 unordered A×A cells and 70 A×B cells take exactly one color. For each B-column b the mixed histogram g_b is fixed by the canonical mask: the heavy color b has count 10-e_b and the e_b off-heavy entries have count one. Any actual table gives a truth assignment to those cell variables. Its full A row counts h_x(z) are obtained by summing the cells in that row. The B row counts are g_b+7e_0.

For distinct rows of a counterexample the full histogram overlap is at most R=8 (the excluded-operand matching equals overlap minus one). The encoder enforces this for A/B and A/A. For each color z sort the A rows in nonincreasing order of h_x(z), giving each x a distinct rank r_z(x) in 0,...,9. Color-zero order may be fixed to the identity by simultaneously relabeling A; ties in other colors may be ordered by increasing A index. The rank permutation variables P, rank-position cell variables E and mixed variables Bz, and the degree-channel variables D then have their intended values. The one-hot, channel, and sorted-degree constraints are necessary, including the tie-break clauses. B/B overlaps need not be rechecked because omitting them can only weaken the necessary test.

For any sorted color counts h_r, the sum of pairwise minima is sum_r r h_r. Summed over colors, this is at most 8*45=360. Expand it over unordered cells: A diagonals have rank weight r, A off-diagonals r+s, and mixed cells rank r. Across seven colors the 10 cheapest diagonal resources cost 3; the 45 cheapest off-diagonal resources cost 134 (42 resources with r+s<5 cost 7*17=119, plus three of weight 5). For each mixed (b,z) the g_b(z) cheapest ranks cost binom(g_b(z),2). Define M=sum_b,z binom(g_b(z),2).

For a family of fixed cardinality k of selected resources, cutoff q equal to the kth smallest weight (ties allowed), define regret of an unselected resource w<q to be q-w and of a selected resource w>q to be w-q. All other regrets vanish. The sum of regrets equals actual selected weight minus the sum of the k cheapest weights: subtract qk from both sums and cancel the negative terms for w<q. This applies also to the mixed resource family with cutoff g_b(z), including zero count. Therefore total regret is exactly the excess above 137+M and is bounded by S0=360-137-M. The encoder imposes the exact weighted Boolean budget, using nonnegative weights. This bound is not an LP heuristic.

The threshold circuits use the recurrence T_j(k)=T_(j-1)(k) OR (literal_j AND T_(j-1)(max(0,k-w_j))), initialized with T_0(0)=true, T_0(k>0)=false. Induction gives exact threshold semantics for nonnegative weights. Each AND gate uses its three equivalence clauses and OR is De Morgan; constants and tautological clauses are folded equivalently. Pairwise overlap is exactly the number of simultaneous true unary thresholds, so the cardinality bounds encode the required minima. Rank-position degrees have the same literal interpretation as ordinary rows. Thus every actual counterexample with the stated mixed mask extends to a satisfying assignment of the emitted CNF. UNSAT of this necessary formula excludes the mask. The argument does not assume sufficiency of any relaxed histogram packing.

## Exact certificates

Generator: [rank_table_sat37.py](../sims/rank_table_sat37.py), Git blob c8817a2b7158e7f685b6aa84a80309bc8e034598. Lean checker: [CheckRankLRAT37.lean](../sims/CheckRankLRAT37.lean), blob 949de3c00493b4cd4cdd3f340bc4329b33841c4a. [Replay driver](../sims/replay_rank_table37.py), blob 301bcddb29bce0aabe3b8c05894301ed5bd6d8e1.

| mask index | S0 | vars | clauses | CNF SHA-256 | local Lean LRAT actions |
|---:|---:|---:|---:|---|---:|
|448|10|143408|503945|574777a2130079bd5d28132ee5fedb7811dacadf328850fd9bca8dc329789dd4|459097|
|456|10|143523|504653|add16482147f2936f49f28798ffef6e131f327ef076acbe08e0d2d13312f71f8|664536|
|464|10|143408|503945|f9592dab6a5668cbf2a1217907e51dd9c93798da77f962d394db8c968f296b5a|536733|
|472|10|143483|504533|93c85e88497e3c544f0dc002b5adcb72a6219beb7163381d7b239bfff2d4f0d3|651164|

CaDiCaL returned exit 20 for each, with textual LRAT. Lean 4.36.0-rc2 accepted all four proofs with Std.Tactic.BVDecide.LRAT.check_sound depending only on propext, Classical.choice, Quot.sound. The executable parser/checker replay certifies UNSAT of the exact emitted clauses; the mathematical table-to-CNF necessity is the analytic bridge above, not yet an end-to-end Lean formalization. LRAT files are regenerated instead of storing hundreds of MB of proof text in Git. For replay with the specified Lean toolchain and its bundled cadical in PATH, run:

    python3 problems/wiesner-medial-magma-matching/sims/replay_rank_table37.py

The replay requires byte-identical CNF SHA-256, solver UNSAT exit, and Lean acceptance. Action counts may differ with solver versions; the checker, not the action count, decides acceptance.

## Subsequent resolution of the remaining cases

432 = (7,10,28,41,81,50,100), 440 = (13,18,38,74,56,97,84). Both have S0=19; initial local proof-producing runs were inconclusive. Both masks are now excluded by [compact rank profiles](compact-rank-profile-agent37.md), which combines exact overlap deficits and regret in a weaker necessary rank-profile formula. The full (17,7) exclusion is obtained by combining the six LRAT exclusions with the earlier exact censuses. No independent review is yet claimed.
