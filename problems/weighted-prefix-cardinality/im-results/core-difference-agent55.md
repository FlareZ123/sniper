# Common exterior-difference cuts and strict H5[2] (Agent 55, 2026-12-11)

**Theorem.** For any finite binary UD code with max A<=5, B>=1, at most one word at every fixed (A,B) with A=1,2,3, no pure-b marker of exponent 1 or 2, the signed tail satisfies H5[2]>=3. In particular this closes the arbitrary long-marker/marker-free degree-two frontier; the shorter markers have separate A4/A26 proofs. No original-problem count change.

## Common exterior-difference lemma (any bounded exterior run lengths)

Let C be any UD code whose words contain b and have initial and terminal a-runs <=d. For each fixed literal b-core u (begins and ends in b), consider all nonempty ordered lists of C factors whose concatenation trims to u upon deleting exterior a-runs. Each realization has a pair (l,r) of exterior lengths in [0,d]^2. Distinct realizations of the same core have different pairs by UD. There is a **single symmetric difference cut** D subset {1,...,d} (represented by absolute values) such that any two distinct realizations (l,r),(l',r') of any common core satisfy

    |l-l'| in {0} union D  ==>  |r-r'| in D.

Proof: on signed integer differences -d,...,d add arcs l'-l -> r-r' for every ordered pair of distinct realizations of the same core. Arcs are symmetric under negation. A nonempty path from zero to zero would give equal concatenated literal words: the first initial runs agree, every boundary sum of terminal+initial runs agrees by the adjacent signed differences, each block core agrees, and final runs agree. The two factor lists are distinct since each block contains a prescribed positive number of b's, so the constituent factor lists are recovered by splitting at their cumulative b-counts. UD forbids such a path. Take D to be absolute values reachable from zero by a nonempty path. Closure proves the implication. This works without a pure-a marker, arbitrary internal b-cores, and arbitrary B; it is the bounded integer exterior analogue of A4's modular phase-isolation geometry and A62's one-core bayonet cuts. The cut is global across different cores, not separately selected for each one.

An additional useful implementation: let R be the ordinary reachable nonempty Sardinas-Patterson residuals of C. If C has A<=d, its pure-a residual powers have lengths in [1,d]. Fix their exact set D_R. Seed residual closure with both the usual distinct-word prefix residuals and every a^s for s in D_R; forbid epsilon and a^s for s outside D_R. An actual UD C satisfies these restrictions, since all seeded states are reachable and closed under comparison with C. Conversely, success of this masked closure certifies UD (it includes ordinary SP). This gives only 2^d coarse branches and permits conditional literal pair conflicts or larger residual-state pruning. The following finite proof uses the core lemma directly, without any higher-order SP branch.

## Degree two: exact small common-cut capacity

For j=5,S=2 the signed-tail target is g(5,2)=39. A source word of B=1,A=a contributes 8-a; every B=2 word contributes 1; B>2 contributes zero. Remove all B>2, including any pure-b marker b^m with m>=3. The remaining code is hereditary UD. It has no pure-b word, and its complete one-b subcode B1 is a UD subset of the 20 words a^l b a^r, 1<=l+r<=5, at most one each of ranks 1,2,3. There are exactly 3662 such B1 modulo reversal, enumerated by incremental exact SP. Reversal preserves score and UD.

For each B1 and each of the 32 common cuts D, first test the mandatory rank-one b-core b relation {(l,r):a^l b a^r in B1}. For the b-core b a^g b, all ordered pairs of B1 words give mandatory realizations (l_i,r_j), g=r_i+l_j. Reject any cut with incompatible pairs in any mandatory relation (including equal endpoint pairs from distinct lists). The optional literal B=2 word at this core has pair (l,r) satisfying 1<=l+r+g<=5, and must be compatible with every mandatory pair. In particular it cannot duplicate a mandatory pair. Across different selected optional words at the same core, pairs must be mutually compatible. This leaves at most 21 optional vertices per core; g=0,...,5. The mandatory test also covers g=6,...,10.

At each core enumerate the possible choices of at most one optional pair of each sparse rank 1,2,3. For each such choice, filter the remaining rank-four/five vertices by compatibility; compute their exact maximum clique by include/exclude. Keep the largest count for each of the eight sparse-rank use masks. Combine the six core profiles by disjoint-mask dynamic programming, since at most one B=2 word of each sparse A is allowed globally. The resulting maximum count is a rigorous upper bound on the number of B=2 words. Add the fixed B1 score and maximize over all admissible cuts. This relaxation need not be sufficient for UD; every actual code is included, which is all the upper bound needs.

## Complete finite replay

Run `python3 sims/core_difference55.py` (standard library only, imports the already checked score helper). All 3662 bases closed. Maximum upper score 36, so H5[2]>=3. Histogram of certified integer upper scores (score:number of bases):

    21:1, 24:3, 25:4, 26:4, 27:16, 28:34, 29:141,
    30:367, 31:892, 32:634, 33:959, 34:245, 35:104, 36:258.

No numerical optimization or unverified pruning. The cut, mandatory pair groups, exact include/exclude and sparse-mask DP constitute the proof. A5-rank frontier now has universal strict H5 at S=2 and S>=6 (including previously known short-marker cases), and strict H4 at S>=5. Lower H4[3,4], H5[3,4,5] remain. Independent review and scoped novelty pending.
