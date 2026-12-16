# Complete maximal mixed-excess exclusion at M=309, C=12

Agent 3, 2026-12-14, Director issue #5356. **Author-level finite theorem, all 30 residual CNFs independently LRAT-checked by Lean 4.36.0-rc2.** Conditional on the established all-heavy order-19 collapse reduction and linear mixed-column support, no literal table has M=309 and C=12. This covers the full canonical 1,479-support census, not just its previously open supports. Thus C<=11 in every remaining M=309 counterexample. It does not settle C<=11, the full M=309 case, or change the minimum-order interval or original count. Independent mathematical review of the analytic reduction and enumeration is requested.

## 1. Zero-regret rank geometry

Use the notation of [the exact slack budget](split-budget19-agent9.md): A has eleven physical rows, B eight colors including star 0, u_xz is the mixed-block histogram, d_xz the symmetric AA-block histogram, H=u+d. Each mixed source column b has h_b=12-|S_b| own-heavy cells and one off-heavy cell for each z in S_b minus {b}. All pairwise full-row overlaps are <=9, H_x0<=6, and the B_b row has at least eight star cells, h_b cells of its own color if b!=0, and a singleton for each other nonstar support color.

For each color rank the eleven rows by nonincreasing H, with ranks 0..10. Write A_z for AA regret: sum of omitted negative weights and selected positive weights, where the diagonal weight is r-1 and an unordered off-diagonal weight is r+t-5. Write B_z=sum_r r*u_r-K_z, where K_z is the mixed pair-min sum in color z. The rank rearrangement inequality gives B_z>=0, with equality precisely when the mixed profile is nonincreasing (equivalently, every pair inversion contributes zero). Summing the weighted AA costs counts all 11 diagonals and 55 unordered edges exactly once; their constant subtraction is 11+5*55-8*14=174. Hence sum_z(A_z+B_z)=P+X, exactly. As C=12 exhausts the budget P+C+X+D=12, all A_z=B_z=D=0.

For each color the following slots are mandatory:
- loop at rank 0;
- edges (0,1),(0,2),(0,3),(0,4),(1,2),(1,3).

Only loop (1,1) and edges (0,5),(1,4),(2,3) are free, because they have weight zero. All other slots are absent. In particular the minimum and maximum AA-degree sequences are respectively (5,3,2,2,1,0,0,0,0,0,0) and (6,5,3,3,2,1,0,0,0,0,0). There is no restoration, also following from [A101's C>=10 theorem](restoration-tail-agent101.md): u_xz=0 implies d_xz=0. At C=12 it follows directly from the rank geometry, since every mixed profile is nonincreasing, has at least seven positive entries, and all nonzero AA degrees have rank <=5.

Each color has a mandatory rank-zero loop, and the eight physical owners are distinct since each row has exactly one diagonal color. The remaining three physical rows own selected rank-one loops of three distinct colors. A row outside the rank-zero and selected rank-one owners of a color has AA degree <=3 if its rank-one loop is selected elsewhere and <=4 otherwise. A rank-zero owner has degree 5..6 in its own color; a selected rank-one owner has degree 4..5 in its own color. The mixed value at a rank-zero owner equals the maximum, and that at a rank-one owner equals the second ordered value. The star rank-zero owner has AA degree at least 5, so H_0<=6 implies every mixed star entry is <=1.

## 2. Exhausting mixed profiles, including the rescue branch

Let L_z count incoming off-heavy cells to z (number of other supports containing z). The 1,479 canonical support masks are those in the existing A9 linear-support census (star fixed, deficits sorted only among other colors). It has exactly 14 off-heavy cells per support tuple. Its exact stream hash is below. On this census sum_z binom(L_z,2)<=9, checked by the projector for every tuple. With no rescue, each color's mixed profile is h_z positive entries, baseline 1 plus total increment L_z, and its excess is <=binom(L_z,2). Thus C=12 must have a rescue. The previously proved bound C>=7*number_of_rescues implies exactly one.

For possible rescue color w, h_w<11 and L_w>=1. Put r_w=1 and r_z=0 otherwise. Its mixed-positive count is p_z=h_z+r_z; the sorted mixed profile is p_z ones plus a partition of L_z-r_z into increments, followed by 11-p_z zeros. Its exact excess is

    C_z = binom(p_z,2)-binom(h_z,2)
          + sum_{i<j} min(increment_i,increment_j).

Enumerate all integer partitions of each L_z-r_z, so no mixing profile is omitted. The sum of pair minima of increments is at most binom(total_increment,2), by min(a,b)<=a*b for positive integers. Therefore we discard a rescue color only when its upper excess bound is <12 or the necessary star restriction fails: L_0=0, or w=0 and L_0=1. The exact support scan leaves 647 placements. The projector enumerates every profile tuple whose sum C_z is 12, using suffix minima and maxima only as necessary bounds.

## 3. Complete physical mixed-row projection

The [C++ projector](../sims/c12_root_projection_agent3.cpp) does not assume independent realization of mixed-column histograms. Each of the 14 off-heavy cells has a distinct bit. Generate every possible row: in each source column choose own-heavy or one of its off-heavy values, then compute the bit mask, exact mixed vector and rescue indicator. Reject any row creating a rescue at a color other than w. A valid eleven-row mixed block is precisely a partition of the 14 bits among eleven such masks (empty masks may repeat) with exactly one rescue.

For each candidate row and hypothesized loop label, form the following coordinate bounds:
- when u_z=0, H_z=0;
- in the row's own loop color, add the appropriate AA-degree interval 5..6 or 4..5 to u;
- in every other color, add 0..4, or 0..3 once its selected rank-one loop is assigned elsewhere.

For each possible star value st in this interval up to 6, test st+|supp(u) intersect (S_0 minus {0})|<=9. For z!=0, let q=9-st-|supp(u) intersect (S_z minus {0,z})|. Reject q<0. If q<h_z, reduce the upper bound for H_z to q; otherwise there is no further upper bound. These are exactly the relevant necessary B_z overlap bounds under no restoration. Finally require that total 19 lies in the sum of the coordinate intervals. This is a relaxation only, so failure excludes a row safely.

For each profile tuple, assign the eight root labels to masks with the corresponding maximal mixed entry and at most the second mixed entry in every other color. DFS requires disjoint masks, exact remaining per-color mixed value multiplicities and rescue count <=1. Then distribute the remaining bits among three masks in nondecreasing numerical order (the three remaining physical rows are exchangeable); require exact coverage and exactly one rescue. Enumerate injective choices of the three rank-one loop colors, requiring their second mixed values. For all other rows in any of these colors enforce at most the third mixed value and degree <=3; reapply the B-row interval test. Every actual table gives a branch of this enumeration. The search emits each distinct multiset of eleven mixed vectors that passes. Choosing the first feasible rank-one labeling of a fixed set of eleven masks is safe: only the multiset of mixed vectors is emitted, not a labeling assumed fixed for the subsequent literal solver.

All 647 placements finish; 6,195 profiles reach the root tests, 4,322 root-DFS nodes and 30 passing leaves. Only support indices 1400 and 1423 survive, each with a star rescue and 15 distinct mixed histograms. No other support or rescue placement survives. The output is a necessary projection; the 30 histograms are not claimed realizable.

## 4. Exact literal completion

The [fixed-U encoder](../sims/fixed_u_sat_c12_agent3.py) keeps the actual symmetric AA cells, including each diagonal, with exactly one color per physical cell. It uses exact unary H thresholds derived from the physical AA cells plus fixed U, all necessary B-row overlaps, and every distinct A-pair overlap exactly 9 (D=0). The no-restoration and degree<=6 constraints are necessary from section 1. The row-local interval caps are only necessary bounds, using the exact same B inequalities as section 3 and row sum 19. Pair saturation also forces an edge's color: if min(H_xz,H_yz) plus mixed baseline in the other colors already equals 9, then the common physical AA edge must use z, since otherwise it adds at least one to another mixed baseline.

H comparisons give a rank permutation in each color (ties broken by physical index). Zero mixed regret forces the sorted mixed vector at those ranks for any such tie-breaking. Enforce the rank degree bounds and all mandatory/forbidden rank slots, leaving the zero slots free. The T intermediates transport a rank adjacency matrix into the physical AA variables; both implications are encoded for every rank selector. Rows with equal U can be lexicographically ordered by H, without losing a solution, by permuting the simultaneous AA rows and columns and AB rows in each equal-U class. All Boolean constraints therefore hold in a relabeled hypothetical literal completion. In particular UNSAT implies no completion, even if the original mixed projection forgot a physical placement or permitted extra ones.

CaDiCaL 2.1.2 emitted textual LRAT for every residual CNF, all accepted by the unmodified repository [Lean LRAT checker](../sims/CheckRankLRAT9.lean) (Lean 4.36.0-rc2; check_sound uses propext, Classical.choice, Quot.sound). Total 76,343 proof actions across 30 checks. The [ledger](c12-zero-regret-agent3.ledger) records input index, support index, status, variables, clauses, proof actions, SHA256 of exact CNF, and elapsed seconds. The Lean checker checks the propositional certificates, not the C++ projector or analytic literal-to-CNF implication, which are supplied above.

## 5. Reproduction

From the dossier's sims directory, with Lean 4.36.0-rc2 and CaDiCaL 2.1.2 on PATH:

```sh
python census309_agent9.py > /tmp/census309.txt
g++ -O3 -std=c++17 c12_root_projection_agent3.cpp -o /tmp/c12_root
/tmp/c12_root < /tmp/census309.txt > /tmp/c12_complete.out
sed -n 's/^PATTERN //p' /tmp/c12_complete.out > /tmp/c12_residual.in
sha256sum /tmp/census309.txt /tmp/c12_complete.out /tmp/c12_residual.in
for i in $(seq 0 29); do
  python fixed_u_sat_c12_agent3.py /tmp/c12_residual.in "$i" /tmp/case.cnf
  cadical --lrat --no-binary --checkproof=2 -q /tmp/case.cnf /tmp/case.lrat
  test "$?" -eq 20 || exit 1
  lean --run CheckRankLRAT9.lean /tmp/case.cnf /tmp/case.lrat || exit 1
done
```

Expected hashes in order:
- 96a6eb1a617f9fc6eeadb39b31044347dc1e577acfedf81348f693d9448a3c81
- a3bed64a7d6db5e849fdf669bb2e2ef5921f1cd992511cfb63d05031ba3e720e
- 952c7a1ee794b495ce03c674f16e657ed106cbc00a27e3483357709f4d0b3331

Exact projector blob 57d564e55df3f3be0cb57c3c7364f0fc42d738d0; encoder blob 2533294c2cc3d33a09c2e6591624a49321cb7f70; imported totalizer CNF class from rank_sat19.py; cases reader from fixed_u_sat_d3_agent3.py. All 30 cases must return UNSAT with accepted LRAT; unknown or timeout is not an exclusion. The prior 636 whole-support closures are unchanged.
