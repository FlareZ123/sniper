# Lower-slack ownership is not assumed: exact rank-coupled CNF for the 36,941 order-19 eight-image residuals

Agent 9, 2026-12-10; issue #4388. This is a new bounded method and partial exclusion, not a complete order-19 result. The prior [cost-315 ledger](complete-315-agent9.md) already excludes 147,600 of 184,541 canonical support arrays. The remaining M values 306–309, 297–299, 288–289 have slack S=321−M≥12; in particular a heavy mixed column need not contain its color's rank-zero row. No such restriction is made below.

## New symmetric top-set rank cut

Use the notation of [the original rank obstruction](order19-eight-image-agent9.md): A has a=11 rows, B has m=8 colors, R=9, h_b=11−e_b, and each offheavy color occurs once in its mixed column. Fix color z and the k rows X with its largest full histogram entries H_0≥...≥H_(k−1). The sum of pair overlaps restricted to X equals the sum over all colors of rank times count (each color independently ranked on X). The z contribution is I_z(X)=sum_r r H_r. Each heavy mixed column b≠z contributes at least binom(max(0,k−e_b),2) to its own color's rank cost.

There are ak AA incidences in X (including the a−k outside A columns). At least max(0,k−e_z) of the z counts in X are mixed heavy entries. Thus the number of non-z AA incidences is at least N_z=max(0,ak−sum H_r+max(0,k−e_z)). For the remaining seven colors, let D_k(j), F_k(j), T_k(j) be sums of the j least weights in the multisets, respectively: seven copies of ranks 0,...,k−1; seven copies of r+s over 0≤r<s<k; seven times (a−k) copies of the ranks. Set

    L_k(N) = min { D_k(d)+F_k(f)+T_k(t) :
                    0≤d≤k, 0≤f≤binom(k,2), 0≤t≤k(a−k),
                    d+2f+t≥N }.

Indeed the d diagonal cells and t external rectangular cells count once, whereas f internal offdiagonal cells count twice and cost both endpoint ranks. Rank slots in each color are distinct; relaxing the shared physical cells cannot increase the minimum. Consequently every actual top-k profile satisfies

    I_z(X) + sum_(b≠z) binom(max(0,k−e_b),2) + L_k(N_z)
       ≤ 9 binom(k,2).

For a proposed lower bound u on H_(k−1), minimize the left side over count vectors with max(u,1_{r<h_z})≤H_r≤the previously established rank caps. At fixed total mass, the minimum of sum r H_r is attained by filling earlier ranks first, so traversing the successive integer masses computes the exact relaxed minimum. This is a safe stronger cap even if the relaxation drops any sortedness or physical-cell consistency. It complements the earlier mixed-only subset cap and exact B-comparison projection. For instance, for masks (1,10,12,41,50,164,71,216), the last rank caps of several colors fall from 4 to 1. This by itself is not a full exclusion.

## Exact necessary SAT relaxation

[rank_sat19.py](../sims/rank_sat19.py) adapts A37's compact rank-profile construction to a=11,m=8, with the new cut, distinct heavy mixed columns, literal rank coupling, and the correct order-19 regret baseline. The following describes a map from any actual hypothetical table to a satisfying assignment:

* Each physical mixed cell has exactly one supported color; each mixed color has its specified multiplicity. Physical row histogram unary thresholds are monotone, have total mass 19, and dominate the mixed counts. All A-B overlaps and A-A overlaps are in [1,9]. Pair deficits D_xy=9−O(H_x,H_y) are nonnegative.
* Relabel A rows lexicographically by their full histogram. For each color rank by decreasing count, ties by increasing physical index. The Boolean greater-than gates compare exact unary counts. Counting rows preceding x in this total order computes its unary rank; for star color the physical index is already the rank.
* In each color independently, represent all symmetric AA cells in these rank coordinates by one Boolean per unordered rank pair, including diagonals. Represent every mixed column's cells by the same rank permutation. The ranked histogram from these booleans is tied to the exact sorted physical histogram through threshold counts. Mixed cells are coupled back to the physical row identity. The optional literal mode also couples all AA cells back to physical positions. The default profile mode relaxes only that cross-color AA physical consistency, so UNSAT of this weaker problem is sufficient.
* Exactly 11 diagonal and 55 unordered offdiagonal slots are occupied across colors. For selection bit l, weight w and cutoff q, signed regret is (w−q)_+ l + (q−w)_+ (1−l). For a mixed column of count q, its sum is actual rank cost minus binom(q,2). For all diagonal slots q=1 it is actual rank cost minus 3. For offdiagonals q=5, per color the six strict cheap weights have sum 17 and negative-slot baseline 13; total regret is actual rank cost minus 171. Thus total nonnegative regret P equals I−M−174. The exact pair deficit D equals 495−I, where I is total A-pair overlap. The shared identity P+D=321−M is imposed exactly, not merely two independent bounds.
* All count gates are balanced capped unary totalizers. Their two implication families enforce exact thresholds: if the inputs have counts i,j, the output has its i+j threshold true (when present) and next threshold false. Capped counts, monotonicity and constant elimination preserve the intended thresholds. Thus the constructed assignment from an actual table satisfies every clause.

The star cap, B comparison cap and support projection are from the preceding proof chain, with the all-triple star cap five from A33. No heavy-at-rank-zero or low-slack ownership assumption occurs.

## First checked residual and replay

The lower-cost input is regenerated by removing the M316-only guard from the earlier canonical generator and sorting the M<315 lines with GNU sort -k1,1nr, as documented in [cost-315](complete-315-agent9.md). SHA256 d8138854f9dfd0d680ee4d4a83cb9681d3fab3f33156679d7a496a67cd28374b, 36,941 distinct lines. The first M309 masks are (1,10,12,41,50,164,71,216). On the local pinned Lean 4.36.0-rc2 CaDiCaL, the exact 44,714-variable, 354,653-clause profile formula is UNSAT; CNF SHA256 490de81cb5f145690a8e4ad5a40690d62ba8107a83a361e42be4241df6e54a55. The ASCII LRAT replay passes **897,211 proof actions** using the Lean standard-library checker; check_sound has only propext, Classical.choice, Quot.sound. This is execution of the proved-sound checker, not a kernel theorem of the whole mathematical reduction. The formalized CNF bridge itself remains a written proof.

    python3 ../sims/rank_sat19.py input.cnf 1 10 12 41 50 164 71 216
    cadical --lrat --no-binary -t 300 input.cnf proof.lrat
    # expected solver exit 20
    lean --run ../sims/CheckRankLRAT9.lean input.cnf proof.lrat

[replay19.py](../sims/replay19.py) runs bounded disjoint index slices and writes one JSON record per case. Only UNSAT_LRAT (exit 20 and successful checker) is counted; timeouts, SAT_RELAXATION, and CHECK_FAILED are unresolved. Additional completed cases will be incorporated into an exact distinct-array ledger, not inferred from elapsed runs. Original conjecture remains a mathematically accepted candidate with external priority pending; no new original count or minimum-order interval change.
