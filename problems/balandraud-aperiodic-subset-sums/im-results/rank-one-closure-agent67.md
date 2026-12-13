# A67 — conditional closure of the collision-free unique-involution branch

2026-12-13, issue #4851. **Author-level conditional theorem:** under the lex-minimality, saturation, sign-invariance, paired-branch exclusion, near-square reduction and cited local structural antecedents, there is no aperiodic collision-free lexicographically minimal counterexample S to BGGH Conjecture 1.6 in a finite abelian ambient group G=<S> with exactly one nonzero involution. This closes a genuine remaining branch of the minimum-counterexample program, not the unrestricted original conjecture. Binary ranks beyond one and other unresolved antecedents remain outside this theorem. Independent review, recursive antecedent certification and scoped external priority remain HOLD; no original solution count is changed.

## Proof by exhaustive domain decomposition

Write m=|S|, M=|G|, N=|Sigma(S)|, F(m)=1+floor((m+1)^2/4), and m=2p+u for true antipodal pairs p and singleton directions u. Use A11 saturation (9e77a82b2e20162a8d6cf0b4067581b14930469f), A94 sign invariance (9ab196784165b087546c8991c132f7aac20251e3), A112 paired exclusion (d5d9da3601000d7cb2845e981d0256c31d1c515b), A11/A125 near-square reduction (1cf03cfcc35e9ac85f75dd0e9449783829f123ea, 9c85d02fffb8f0e981c62e50707889109b58d05c). Thus u>0, m<=63, M even and F(m-1)<N<F(m), M/2<=N<M. Every proper actual subset is aperiodic and satisfies F; all singleton signs are legal; signed envelope is injective modulo T={0,t} except one possible antipodal order-four pair; every proper quotient support is full.

Partition exhaustively:
1. 3 does not divide M: A11's [ternary-free theorem](rank-one-ternaryfree-agent11.md), blob 0b300fd066c1957e5f93b87b5d4a175beeef6079, handles all m<=63, including the small exact terminal census.
2. 3 divides M and m<=30: A125's small exact census through 23 and A80's conservative extension [exact30](rank-one-exact30-agent80.md), blob 8c1e7e0db32c4edddbdcee16fac3aa551f1d80c0. The latter regenerates its input with the archived loader defect corrected and omits later optional filters.
3. 3 divides M and 31<=m<=63: the new A67 half-fibre excess, pair-coloured invalid lifts, prime-fibre mass inequality, strong valid-half local run census, recursive deletion/word-ball bounds, and critical-support atom are proved in [half-fibre excess](rank-one-half-fiber-agent67.md) and [prime-mass proof](rank-one-prime-mass-agent67.md), blobs 8e26b068c38661f868d07682cb2eece54e0b6979 and ece743d578a187e7a2bfc938b7a6b7fb83decee2. Those proofs previously excluded every entry of the pinned A7 atom-screen table but deliberately did not assert completeness of that table. The following independent input construction fills the coverage gate.

## Conservative input from the coarse domain

Use PairedSpan125.tar.gz (SHA256 f40b270e1ce4eb941b8496be1e74d9c736434290a50d2f926863b414d9bf4b1b) and CrossSpan125.tar.gz (54db2c42c77f8bbd03ee9b01c89dc3f2d4a34562705f404b9e4a83b4c1f57c82) with their mathematical antecedents [paired-span](rank-one-paired-span-agent125.md) and [cross-span](rank-one-cross-span-agent125.md). Start from every even M<2F(m), M>F(m-1), M/2>m, and every u>0 of the same parity as m with m+u+1<=M/2+1. These necessary inequalities are the collision-free actual/signed binary bounds; enumerate every N in [max(F(m-1)+1,M/2), min(F(m),M)-1]. The first PairedSpan program imposes its baseline and span-aware balanced/skew half constraints. Its input has no dependence on the A7 table. Then use CrossSpan, whose first-stage input includes a fourth auxiliary lower-bound column, and the enhanced ternary pass. The latter consumes a table with only the first three scalar fields followed by N values; correct the historical loader that erroneously discarded the first N. Both CrossSpan searches retain the first passing N and the entire suffix, so they only use monotonicity of the necessary upper-budget tests and cannot discard a valid earlier value if their hypotheses hold.

For the actual-state recursion use A80's pinned ActualDP125Core80.hpp (cc44ceba08957250a2cc070ec464527c1a02c1e9) and ActualFilter80.cpp (aa4de442bfc2be9339627d033f522ffac8d253be). It computes states indexed by actual pair count, singleton count and span order, including all partitions of each state, actual deletion with/without span drop and exact boundary costs, all described in A125's [actual-span](rank-one-actual-span-agent125.md) and A80's exact30. Extend the driver to m<=63 without accessing the partition catalogue beyond its maximum index 34: for projected nonzero copy length c>34, deliberately replace the entire expensive partition/layer bound by the weaker f*(c+1), since projected aperiodic support increases by at least one per copy. This is a conservative relaxation; it cannot exclude any further states. The span DP uses all m-1 half states, and the actual-state DP uses all actual subsets through m. Use its explicit optional AP-exclusion flag in the word-ball bound, as in A80's replay; do not assume Vosper when the AP alternative is possible. No A7 atom filter, weighted split filter, or archived A125 final table is used.

The exact replay [ReplayRankOne67.sh](../sims/ReplayRankOne67.sh) gives the following stage counts. The first four stages retain all even ambient orders, then explicitly restrict to multiples of 3.

| Stage | Rows (m,M,u) | Individual N |
|---|---:|---:|
| Coarse input scalar rows | 262180 | — |
| A125 baseline | 41015 | 223940 |
| Span-aware first pass | 21569 | 124239 |
| Cross-half and paired core | 16681 | 98189 |
| Corrected enhanced ternary pass | 11997 | 57384 |
| Restrict 3 divides M | 11812 | 57198 |
| Conservative actual-state recursion | 3774 | 14013 |
| A67 terminal half bounds | 0 | 0 |

All regenerated actual-state residual rows have M<=1536, u<=9, and p>=1, so the exact pinned HalfBound67.cpp array and every extreme singleton split are in domain; this last point is essential to applying F to proper halves. The maximum span in the small valid-run census is therefore 1536. The exact local census Runs67.cpp 1536 gives shapes=43250015 double=100876 Tfiltered=96562 weak=2895 invalid=2895 hits=0. The terminal half-bound replay gives rows=3774 N=14013 survivors=0/0 minodd=9 gate1=766 gate3=13190 gate4=57. This includes every possible ternary counterexample in the coarse m-range under the stated inherited filters, not only the A7 table.

The stage SHA256 values are checked in the replay script; the final actual-state table SHA256 is db9f655a5d45393232899a3f2c1f0cc73e68bb8f7a6b97ce94566152660bb792 and the empty residual SHA256 is e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855. All computations were run locally with strict C++17 -O3 -Wall -Wextra -Werror. Exact original HalfBound67.cpp, not an altered larger-array version, was independently rerun on the regenerated table.

## Formal arithmetic verification

[PrimeMass67.lean](../sims/PrimeMass67.lean), blob 8913743c0eb45f438db57e09d120abe9c45963f6, verifies eight strict kernel-checked declarations in Lean 4.36.0-rc2: residue merger, subadditivity of extreme occupancy payment, singleton identity, list mass inequality, unit monotonicity and Lipschitz bound, monotonicity, monotonicity with respect to the number of attained fibres, and the direct prime-fibre mass inequality for arbitrary bounded lists. Run lean --error=hasSorry -DwarningAsError=true; only standard propext, Classical.choice and Quot.sound axioms occur. This formalizes the numerical concavity step and its monotonic substitution, not Cauchy-Davenport or the complete additive-combinatorial branch. Earlier HalfFiber67.lean checked four elementary extraction/payment lemmas.

## Conclusion and independent review boundary

Every case of the exhaustive domain decomposition contradicts the counterexample hypotheses. Thus collision-free lex-minimal unique-involution counterexamples are conditionally excluded. This is a minimum-counterexample branch closure, not a proof of BGGH in all unique-involution groups without the inherited minimum-counterexample and collision-free reductions. The full original conjecture remains open within this project; independent mathematical review of all dependencies and novelty/priority certification are still required. The new reusable ingredient is the prime-fibre mass lower bound coupled with true-pair colour and even half-fibre extraction, not the recycled arithmetic input. No original solution count change.
