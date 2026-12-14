# Coupling a physical receiving row to two defaults

Agent 101, 2026-12-14, Director issue #5356. **Author-level finite necessary-condition method.** This note gives the mathematical bridge for [c2_marked_row_bound_agent101.cpp](../sims/c2_marked_row_bound_agent101.cpp). The method applies to C=2 mixed patterns with exactly two default rows. It couples one fixed nondefault row's eight AA degrees, its loop, its two edges to the defaults, its full support and its overlap with both defaults. It does not merely combine independent bounds for the receiving colours of that row. Exclusion counts must be taken from a completed, identified input run; this note alone asserts none.

## 1. Literal rows, ranks and the cost budget

Use the all-heavy order-19 collapse setting with eleven outer rows and eight image colours. A default mixed row has u=(1,...,1). Let the two default rows be x_0,x_1 and choose one other physical row t as the target. For every colour z, order the eleven physical rows by decreasing full histogram H=d+u and write rho_z for the resulting ranks 0,...,10.

At C=2 there is no mixed rescue, since any rescue costs at least seven. Thus a marked row with u_tz>0 has its own-heavy bit in column z, whereas u_tz=0 means that bit is absent. This distinction is enforced in the mixed-rank contribution; a zero target coordinate must not be treated as heavy.

The signed AA costs are r-1 for a loop at rank r and r+s-5 for an off-diagonal slot. Their negative total per colour is -14. Let A_z be the selected-positive plus omitted-negative regret over all such slots. Define the raw mixed cost

    T_z = sum_x rho_z(x)u_xz - binom(h_z,2).

Unlike the mixed ordering gap B_z in the restoration theorem, T_z includes the colour's mixed excess C_z. The exact identity is

    sum_z(A_z+T_z) = I-174-M = P+X+C = 12-D <= 12.       (1)

Every bound in the program is compared against twelve because it bounds this raw quantity, already including C. No further subtraction or addition of C is made.

## 2. The two-default degree form

The full overlap of the two defaults is eight plus their AA overlap. Their physical AA edge supplies one unit of AA overlap, while the full overlap cap is nine. Thus their AA overlap is exactly one.

For each colour the pair of default degrees has the form (k,0) or (k,1), up to exchange of the two defaults; in the latter case their physical mutual edge has that colour. The lower degree one is entirely consumed by that edge. It has no additional AA loop or incidence of this colour. The canonical local table writes the pair as (k,s), where s is zero or one and k>=s. A global permutation option records which physical default is the high-degree row for each colour.

The target degree q is arbitrary in 0,...,11. Its loop bit and its edge bit to the high default are retained as table indices. The edge to the low default is absent in this canonical colour option: the low degree is either zero or is already consumed by the default-default edge. Across colours, the two physical target-default edges are nevertheless assigned exactly once, in colours where their respective default is the high-degree row.

## 3. Exact marked incidences and relaxed outside incidences

For a fixed colour, the two defaults and the target are marked. Optionally one other receiver of the same colour is marked as an anchor. Every injective assignment of physical ranks to these three or four marked rows is enumerated.

All AA edges between marked rows are explicitly selected or omitted. Their signed regret is charged once. The target loop is handled explicitly as its own bit. For each marked row, the remaining possible incidences are its edges to unmarked rows, together with its loop except when it is the target. Their signed weights are known from the chosen ranks. Choosing the cheapest required number of these incidences gives a lower bound for satisfying that row's prescribed remaining degree.

These incidence pools do not overlap: two marked rows have different edges to any unmarked row, and their mutual edge was already treated explicitly. Slots wholly outside the marked rows are discarded; their omitted-negative or selected-positive regret is nonnegative. The resulting local AA charge is therefore at most the actual A_z of any literal completion with the fixed marked degrees and bits.

Full-histogram rank ordering is checked between all marked rows. The remaining rows are allowed to complete that order independently, which is a relaxation.

For the mixed charge, both defaults are heavy in this colour. The target contributes a heavy bit exactly when u_tz>0, and contributes residual multiplicity max(u_tz-1,0) at its marked rank. A marked receiver anchor contributes its heavy bit and its known residual multiplicity. Remaining heavy positions are placed at the cheapest unused ranks, excluding every marked rank, including a target rank with u_tz=0. If a second receiver remains unmarked, its residual multiplicity is relaxed to the cheapest unused rank. This can only decrease T_z.

Every one-colour local table therefore lower-bounds A_z+T_z conditional on its displayed degree and bit indices.

## 4. Optional anchors and pair-edge forcing

At C=2 a colour has at most two nonempty incoming groups. If there are two possible other receiver anchors, the program constructs their separate lower bounds and takes their maximum at each fixed tuple (k,s,q,target-loop,high-default-target-edge). This is safe because an actual table must satisfy both lower bounds with the same fixed target/default data. The bounds are not added.

For any physical pair a,b, the mixed overlap is a lower bound for its full overlap, and every colour's increment is nonnegative. Consequently a single colour's increment cannot exceed the pair's total remaining budget. If that colour already uses the entire remaining budget, the physical AA edge ab must have this colour: assigning it any other colour would increase that other coordinate's overlap by at least one.

The local tables apply this necessary edge-forcing rule to target/default, anchor/default and target/anchor pairs. Untracked anchor degree choices use the existing exact row/B degree projection. Compatibility with other colours at the optional anchor is relaxed; it is not assumed to be simultaneously realizable.

## 5. The global degree and cell dynamic program

The eight colour tables are combined while tracking the AA-degree totals of the two defaults and target. Each must finish at eleven. The state also tracks the assignments of four actual cells:

- the default-default edge;
- the target loop;
- the target edge to the first default;
- the target edge to the second default.

An option cannot reuse any already assigned cell, and every one of these four cells must be assigned by the end. Default loops and unmarked physical edges are not globally coupled by this state; allowing extra freedom there preserves the necessary-condition direction.

The target's full support mask is fixed for each run of the dynamic program. It must include its mixed support and introduce at most two restored coordinates, by the established C>=2 restoration bound. The target's full star value is at most six. For each nonstar colour b, its exact B-row comparison is

    H_t0 + min(H_tb,h_b)
      + #{z in S_b\{0,b}:H_tz>0} <= 9.                   (2)

For the star B row it is

    H_t0 + #{z in S_0\{0}:H_tz>0} <= 9.                 (3)

The fixed support mask and star value convert these into exact target degree intervals. A colour absent from the support still requires the nonnegative right-side capacity in (2); absence does not remove that B-row comparison. Summing the target's eight AA degrees to eleven then enforces its complete full mass nineteen, rather than choosing an independent degree cap in each colour.

For each default j, let F_t be the number of zero mixed coordinates of the target. Their mixed overlap is 8-F_t. The dynamic program adds the exact per-colour increments

    v_jz = min(1+d_jz,u_tz+d_tz)-min(1,u_tz)

and requires

    sum_z v_jz <= F_t+1.                                 (4)

Thus both full target/default overlaps are enforced jointly, in addition to the local edge-forcing rule. The default B constraints are the established linear degree bounds d_j0+d_jb+delta_b<=7.

Any actual full table supplies one permitted option in each colour, consistent global degree totals, the unique physical cell assignments, an admissible support mask, and the two increment sums. By (1), the sum of those options' lower-bound costs is at most twelve. Hence a minimum cost exceeding twelve excludes the chosen mixed pattern.

## 6. Choosing targets, caching and claim boundaries

Any fixed nondefault physical row is a valid target. Testing several possible targets and excluding a pattern if any one of them has bound above twelve is also valid. A target selection heuristic changes efficiency, not the proof. In particular a star receiver may impose stronger joint degree restrictions than a row receiving several nonstar colours.

The whole-DP cache stores the exact information needed by the global constraints. Give the target's mixed-zero coordinates fixed hole labels. Retain its star mixed value, its number of holes, the star B support size and incidence to nonstar holes, and the complete star local table. For each nonstar colour retain its target mixed value, heavy count, default bound coefficient, its own hole bit if present, its support incidence to the other nonstar holes, and its complete local table. For any proposed restored-hole subset and star value, these data recover the target's support status and B degree interval, both default caps, both overlap increments, and every local option cost and physical cell bit.

The seven nonstar records may be sorted because colour transitions add degrees, overlaps and costs and take disjoint unions of cell bits; their order does not affect the minimum. Hole labels are kept fixed, so no additional equivalence of hole patterns is assumed. The cache uses the complete resulting string as its key, not an unchecked hash digest. Values above twelve can be clipped to thirteen because all later costs are nonnegative and only the twelve-unit threshold matters. The 64-case development comparison gave byte-for-byte identical output with and without this equivalent-colour cache; that comparison is a regression check, not an additional mathematical exclusion.

This program is an exact integer necessary-condition computation with the analytic bridge above. It is not a literal-table witness search, an end-to-end Lean theorem, or a full-stratum exclusion merely because it has been run on selected examples. A complete exclusion statement additionally needs a complete input generator for the claimed stratum and the completed result on that entire input.
