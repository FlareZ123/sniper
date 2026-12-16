# Joint receiver projection with one, two or three defaults

Agent 101, 2026-12-14, Director issue #5356. **Author-level necessary-condition method.** The program [c2_forest_joint_bound_agent101.cpp](../sims/c2_forest_joint_bound_agent101.cpp) strengthens the existing default/anchor projection by marking both receivers of a split colour at the same time. It supports one, two or three default rows. This note gives its proof bridge and records no exhaustive exclusion count. An incomplete streamed run is not a stratum exclusion.

## 1. Setting and raw cost

Use the all-heavy order-19 collapse setting with M=309 and C=2. A rescue costs at least seven, so no rescue is possible. Every colour has at most two nonempty incoming receiver groups, and there are at most ten receiver groups in all. The default-row theorem requires at least eight nondefault rows. Consequently the number d of default mixed rows is one, two or three.

Write h_z for the own-heavy support size of colour z and rho_z(x) for the full-H decreasing rank of physical row x. AA signed-slot costs are r-1 on a loop and r+s-5 on an edge. Their negative total is -14 per colour. If A_z is the selected-positive plus omitted-negative AA regret, the quantity bounded by the program is

    sum_z [A_z+sum_x rho_z(x)u_xz-binom(h_z,2)]
      = I-174-M = P+X+C <= 12.                           (1)

Thus the local mixed cost includes C. All regrets and mixed-rank lower bounds are nonnegative, so discarding an unmarked contribution and pruning any partial sum above twelve are valid.

## 2. Default degree form

Any pair of default rows has mixed overlap eight. Its physical AA edge contributes at least one unit of AA overlap, while the full overlap cap is nine. Their AA overlap is therefore exactly one. For each colour, the default degree vector has one of the forms

    (k),       (k,s),       (k,s,0),

according as d is one, two or three, up to permutations of the actual default rows. Here s is zero or one and k>=s. When s=1, the physical edge between those two nonzero default rows has that colour; the lower degree one is entirely consumed by that edge. When d=3, three positive degrees in one colour would force the three physical default-pair edges into that colour, contradicting the degree-one overlap condition. This is the established default form used by the earlier projection.

The local table uses the displayed canonical order. The global options enumerate every assignment of these degree values to the physical default labels. Default B comparisons give d_x0<=5 and d_x0+d_xz+delta_z<=7, where delta_z=e_z-1_[0 in S_z] for nonstar z. These bounds are imposed in the global combination.

## 3. Simultaneously marked receiver rows

For a split colour, let the two receiver multiplicities be 1+l_1 and 1+l_2. Mark the d defaults and both receivers. There are q=d+2 marked physical rows. The program enumerates every injective assignment of ranks from {0,...,10} to them.

All marked rows are own-heavy in this colour. The other h_z-q heavy positions are placed at the cheapest unused ranks, and the two residual multiplicities l_1,l_2 are charged at their marked ranks. This lower-bounds the actual mixed term in (1). The projected AA degree sets of the receivers come from exact single-row B comparisons; compatibility of their projected choices with all other colours is deliberately relaxed.

Every AA edge between marked rows is selected or omitted explicitly. The only possible selected default-to-receiver edges are those from the high default: a lower default has either degree zero or has already used its degree one on the shared default edge. The receiver-to-receiver edge is also chosen explicitly.

For each marked row, the remaining possible incidences are its loop and its edges to the 11-q unmarked rows, a total of 12-q slots. The program sorts their signed weights and takes the cheapest required number. These pools are physically disjoint between marked rows; their mutual edges were already charged explicitly. All wholly unmarked AA slot regrets are omitted, a nonnegative relaxation. The resulting local cost is no larger than the actual colour cost in (1).

The full H values of all marked rows must respect their assigned rank order. Each marked physical pair also has a known mixed overlap and hence a total permitted increment. A single colour cannot use more than that increment. If it uses the entire increment, the pair's physical AA edge must have this colour, since assigning that edge elsewhere would add at least one further unit. These conditions are checked for default/receiver and receiver/receiver pairs.

Colours with zero or one receiver use the unchanged earlier default/anchor local table. For two receivers, the new table gives a simultaneous lower bound rather than the maximum of two independently minimized one-receiver bounds.

## 4. Physical cells retained and relaxed globally

The receiver-pair edge bit is minimized out separately in each colour before the global dynamic program. This is a safe relaxation. If two colours happen to refer to the same physical receiver edge, they may choose it independently in this projection, even though a literal table cannot. The program therefore does **not** substitute for the stronger shared-edge certificate in the complete cyclic C=2 proof.

The actual default-default edges are retained globally. With d=1 there is no such cell; with d=2 there is one; with d=3 there are three. A colour option records which one it uses. No option may reuse a cell assigned by an earlier colour, and every actual default-pair cell must be assigned by the end. The AA degree total of each physical default must equal eleven.

An actual full table supplies one permitted local option in each colour, consistent global degree totals and unique default-edge assignments, with total lower-bound cost at most twelve by (1). Therefore a result above twelve excludes that fixed mixed histogram. A surviving projection is only an unresolved necessary-condition result, not a literal AA completion.

## 5. Exact caches and reproducible scope

Local two-receiver keys contain the default count, heavy count, both receiver multiplicities, both projected degree sets, both receiver zero counts and their remaining pair-overlap budget. Exchanging the two receiver records gives the same table, because the rank and incidence enumeration exchanges their physical labels. The cache uses this exchange symmetry and the complete parameter tuple.

The whole-DP key contains the default count, the star table and the multiset of nonstar records consisting of delta_z and the complete local table. These nonstar records may be sorted because colour options combine by addition of degrees and costs and disjoint union of default-edge bits, so their order does not affect the minimum. Costs above twelve are clipped to thirteen; nonnegative subsequent costs cannot make them relevant again. The complete vector is compared for equality, not merely an unchecked hash. The projected row-degree cache is cleared whenever the support family changes.

The optional `--compare-old` mode checks that every new two-receiver table dominates both old single-receiver projections, and that the resulting global bound does not weaken the old one. The development sample covered all three default counts and passed these dominance checks. These are implementation regressions; any mathematical exclusion still requires the complete input and completed output for its stated scope.

The separate remaining-support stream generator supplies only the named unresolved support indices. Its long-running enumeration and the associated joint-projection streams were incomplete when this method note was written. Their partial counts must not be used as complete frontier exclusions. The bounded fixed-support result has its own complete generation, method, ledger and replay wrapper.


## Retained continuation data

The [compressed strict-prefix data](../sims/c2_completed_prefix_agent101.json) retain the completed portions of two interrupted research streams. For the default/anchor stage all retained supports have index below888; for the three-default joint stage they have index below845. Both scopes omit the636 previously LRAT-excluded supports. The last observed support was discarded entirely. Each stage stores its source SHA256, decoded-record SHA256, record count and gzip/base64 payload. Decode the payload to recover the existing lower-bound survivor format; this avoids repeating completed filtering work. These are continuation data and do not assert completion of either larger stream or add whole-support exclusions.
