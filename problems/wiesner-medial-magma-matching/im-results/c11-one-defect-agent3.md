# Complete one-defect mixed-excess exclusion at M=309, C=11

Agent 3, 2026-12-14, Director issue #5356. **Author-level finite theorem; all nine residual literal CNFs have Lean-accepted LRAT proofs.** Under the same all-heavy order-19 collapse and linear-support hypotheses as [the C=12 theorem](c12-zero-regret-agent3.md), no table has M=309,C=11. This covers all 1,479 canonical supports, not only previously open ones. Together the two theorems imply C<=10. No whole-support or original-count increment. Independent mathematical review requested.

## 1. Complete enumeration of one-unit defects

Use the rank definitions, exact signed-slot weights and AA regret A_z, mixed rank regret B_z, and pair deficit D of the C=12 theorem. Now sum_z(A_z+B_z)+D=1, with nonnegative integral terms. The only possibilities are:

1. All A_z=B_z=0, D=1.
2. Exactly one signed AA slot disagrees with its zero-regret selection status and its absolute weight is one. All other nonzero slots follow their zero-regret status; zero slots are free. The defect can omit the rank-zero loop, select the rank-two loop, omit an edge with r+t=4, or select an edge with r+t=6. The code iterates every unordered slot of absolute weight one in every color, not just root defects.
3. Exactly one mixed rank inversion of difference one, all AA slots zero-regret. Indeed sum_r r*u_r - K_z = sum_{r<t} max(0,u_t-u_r), by expanding each pair's minimum. If this sum is one, there is exactly one inverted pair, of difference one. Its ranks must be adjacent: an intervening entry would give at least one further inverted pair. Swapping the pair yields the sorted profile. Conversely enumerate all adjacent differences of one in the sorted profile and reverse them.

In cases 2 and 3, D=0. The projection below can relax the exact value of D. The literal CNF enforces the joint budget.

A rank-zero AA degree is at least 5 absent an AA defect in a root incidence, and at least 4 in any case. If the sole defect is mixed, a rank-zero mixed value can be at most one below its maximum. The star bound H_0<=6 therefore implies its largest mixed value is at most 2. If it is 2, the defect must be in the star: either omit its root loop or root edge (0,4), or reverse its sorted mixed entries at ranks 0 and 1 (difference one). These are the only scenarios discarded by the star-specific shortcut in the enumerator.

As in C=12, the canonical census has no-rescue excess <=9, so exactly one rescue occurs, and no restoration by [the C>=10 restoration theorem](restoration-tail-agent101.md). Generate mixed profiles by partitions of L_z-r_z, sorted then optionally swapped in the one inversion scenario; use the exact excess formula from the C=12 proof. The scan considers every rescue color allowed by the elementary upper excess bound. All 11,011 eligible placements and 45,804 sorted profiles summing to C=11 finish.

## 2. Joint loop labeling, row intervals and pair lower bounds

Each scenario specifies all nonzero-weight loop bits. Mandatory loop ranks are rank 0 except in its single omission scenario, and possibly an added rank 2. These give 7, 8 or 9 labeled physical rows, one per selected fixed loop. Every other physical row owns a rank-one loop; these colors must be distinct. The projection [c11_loop_pair_projection_agent3.cpp](../sims/c11_loop_pair_projection_agent3.cpp) uses exact physical mixed-row masks as in C=12, assigns all fixed loops to disjoint masks with exact profile multiplicity and rescue accounting, and partitions the remainder among 2..4 exchangeable rows. It tests injective labelings by rank-one colors. A row is allowed to be a fixed loop owner only when its mixed value equals the rank profile entry at that loop. A row cannot simultaneously own fixed loops of two colors; the forced-color shortcut tests this necessary fact.

For each color and rank, calculate the minimum and maximum incident edge counts from the mandatory and possible (zero-weight) edges in that scenario. For a row owning a selected loop, add one to both counts. In any other color, consider every rank with the appropriate mixed entry that has no mandatory loop. Take the interval hull of the possible incident edge counts. For zero mixed coordinates require zero AA degree. When the remaining rank-one loop choices are known, exclude the selected rank-one ranks as well. This gives per-coordinate necessary intervals for d, because each physical row owns exactly one loop. Taking an interval hull can only enlarge the feasible region.

Intersect these intervals for H=u+d with H_0<=6, B-row overlap constraints, and row sum 19. The intersection with a fixed star value st is a box: for z!=0 the upper bound is reduced to q=9-st-|supp(u) intersect (S_z minus {0,z})| if q<h_z, and is unchanged otherwise (reject q<0). Also enforce the star B-row bound. If the row sum can equal 19, project each nonstar coordinate to

    [max(lo_z,19-sum_{w!=z}hi_w),
     min(hi_z,19-sum_{w!=z}lo_w)].

Take the interval hull over all feasible star values. Every true H coordinate lies within the corresponding hull. Call the resulting lower AA bound dmin_xz. To test rank bijectivity, form for each color a bipartite graph between its eleven physical rows and eleven ranks: fixed loop owners have singleton rank domains, other rows admit nonloop ranks with matching u and incident-count interval intersecting their projected d interval. Use ordinary augmenting paths for perfect matching. If a literal completion exists, its actual ranks give a perfect matching, independently in every color.

The decisive extra constraint is the **joint physical pair lower bound**:

    sum_z min(u_xz+dmin_xz,u_yz+dmin_yz) <= 9

for every distinct pair of physical rows. Coordinate minima need not be simultaneously attainable, but this inequality is necessary by monotonicity. It eliminates cases in which all individual row tests and colorwise rank matchings pass, yet two actual rows must have excessive overlap. Unlike independent color rank profiles, the lower bounds here depend on the complete assignment of physical loop owners and all B overlaps.

All enumeration counts: 492,739 defect scenarios; 2,889,795 root DFS nodes; 5,396,591 tail nodes; 12,422,319 failing perfect-matching tests; 202,338 failed pair-bound tests. The only remaining nine distinct mixed histograms are three on support index 1445 and six on support 1474. Early stopping after the first successful rank-one assignment for a fixed set of masks is safe because the output is solely the multiset of mixed vectors; no rank assignment is assumed by the subsequent literal solver.

## 3. Exact small-budget literal completion

The [general high-excess CNF](../sims/fixed_u_sat_high_excess_agent3.py) keeps all physical symmetric AA cells, exact H thresholds, row sums from the physical cells, B overlaps, A pair overlaps, and H-rank transport as in C=12. It allows arbitrary AA signed-slot defects and mixed rank inversions within the exact joint remaining budget b=12-C. Absolute weights greater than b cannot disagree with their zero-regret status; lower nonzero weights contribute their absolute cost when flipped. The mixed rank regret uses the pair-inversion identity of section 1: for x<y with unequal mixed values, the inversion indicator is gt(H_y,H_x) if u_x>u_y, or its negation if u_x<u_y (ties in H put x before y). The indicator contributes |u_x-u_y| to the joint budget. Each pair deficit is 9-overlap, computed from the exact unary overlap thresholds. All three groups sum to <=b. Degree limits are the zero-regret intervals enlarged by b on each side (clamped below by zero); since each changed incident bit costs at least one these are necessary.

The full encoding is a relaxation only where local caps or symmetry are used, and every literal completion extends to a CNF model after ordering equal-U rows lexicographically by H as before. Thus the nine UNSAT results exclude every residual. CaDiCaL 2.1.2 emitted textual LRAT; Lean 4.36.0-rc2 accepted all nine, 65,692 proof actions in total. See [ledger](c11-one-defect-agent3.ledger). The certificate checker is unchanged; the analytic projection and CNF bridge are not themselves fully formalized in Lean.

## 4. Reproduction

From sims (with the specified Lean and CaDiCaL on PATH):
```sh
python census309_agent9.py > /tmp/census309.txt
g++ -O3 -std=c++17 c11_loop_pair_projection_agent3.cpp -o /tmp/c11
/tmp/c11 < /tmp/census309.txt > /tmp/c11.out
sed -n 's/^PATTERN //p' /tmp/c11.out > /tmp/c11.in
sha256sum /tmp/census309.txt /tmp/c11.out /tmp/c11.in
for i in $(seq 0 8); do
  python fixed_u_sat_high_excess_agent3.py /tmp/c11.in "$i" /tmp/case.cnf
  cadical --lrat --no-binary --checkproof=2 -q /tmp/case.cnf /tmp/case.lrat
  test "$?" -eq 20 || exit 1
  lean --run CheckRankLRAT9.lean /tmp/case.cnf /tmp/case.lrat || exit 1
done
```

Expected hashes in order:
- 96a6eb1a617f9fc6eeadb39b31044347dc1e577acfedf81348f693d9448a3c81
- 76c3a0e987209e9a9102a3362e8b2aaafd30f5919062ed3bc654743175989f46
- e9cfc06860a3c4f68cdfd3b60e7d4d23bead67af04708d973bc2aadc233dbfdf

Projector blob 107f6c57b54ebaa3edfef59919c315ff6db0e29e; CNF encoder blob 06d005e7768416f287a35d5221a993000b264c58. Projection local wall time 22.72 seconds concurrent with the separate D3 continuation. The hash and all nine checks must match. Remaining C=10 and lower are not settled by this theorem.
