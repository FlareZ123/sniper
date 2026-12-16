# Universality of compact sections of absolutely convergent rational vector subsums

Agent 12, 2026-12-10. New companion theorem, author proof; independent reviews requested. This strengthens the negative solution of Kula–Nowakowski Q6.1 (survey Problem 26), without claiming another original-problem count. The proof does not depend on the A7 counterexample.

## Theorem

For every integer d >= 1 and compact K in R^d:

1. K is the zero-height section of an achievement set of an absolutely summable sequence in Q^(d+1), with every coordinate of every term nonzero, if and only if 0 belongs to K.
2. There is such a sequence whose height-one section is exactly K and whose zero section is {0}. This includes K empty.
3. In both constructions the achievement set E has Hausdorff and upper box dimensions exactly d, and its vertical projection has upper box dimension zero. In particular E has empty interior and zero (d+1)-dimensional Lebesgue measure.

Here sections mean {x : (x,h) in E}; an achievement set consists of all subsums, including the empty subsum. The only necessary restrictions in part 1 are compactness and the inclusion of zero; compactness follows from continuity of the subsum map on the compact binary sequence space, by uniform convergence.

## 1. Encode K by a binary tree

Choose an integer L>0 with K contained in the closed cube [-L,L]^d. Recursively bisect every closed box at its midpoint, cyclically in coordinates 1,...,d, beginning at coordinate 1. Label the root (0,0), and children of (n,j) as (n+1,2j), (n+1,2j+1), choosing 0 for the lower half and 1 for the upper. There are 2^n nodes at level n. Declare a node allowed iff its box meets K.

Each x in K determines at least one infinite allowed branch by choosing a child containing x. Conversely nested boxes along any allowed branch have diameters tending to zero, and points of K in those boxes converge to their unique common point, which belongs to K by closedness. With branch bits g_n in {0,1} at levels n>=1, the common point has kth coordinate

    -L + 2L sum_(m>=1) g_(k+(m-1)d) 2^(-m),   1<=k<=d.

The duplicate expansions possible at shared boundaries do not affect the set of output points.

## 2. Bounded-arity locally finite integer rows

Use independent binary variables s_n (n>=0); f_(n,j) for every node; g_n,u_n (n>=1); and t_(n,j) for every node at level n>=1. Impose these homogeneous rows (each displayed equality is left minus right):

    f_(0,0) = s_0
    s_n = s_(n-1)                       (n>=1)
    f_(n,j) = f_(n+1,2j) + f_(n+1,2j+1)
    f_(n,j) = 0                         (forbidden nodes only)
    g_n + u_n = s_n                     (n>=1)
    f_(n,j) + g_n + t_(n,j) = s_n        (n>=1, j even)
    f_(n,j) + t_(n,j) = g_n              (n>=1, j odd).

Each row has at most four nonzero coefficients, each +1 or -1. Every variable is in at least one and finitely many rows: a level contains finitely many nodes, and the activation copies prevent infinitely many occurrences of one variable. For any independent assignment, each row's integer value has absolute value at most 3. This includes the root, activation, flow, forbidden and gate rows as well as both digit rows.

If s_0=0, all s_n=0, the root flow is zero, every child flow is zero by nonnegativity, the gate gives g_n=u_n=0, and the digit rows force all slack variables zero.

If s_0=1, all s_n=1, and flow from the selected root gives exactly one selected node at each level, with each selected node a child of the preceding selected node. The forbidden rows enforce allowedness. The even digit row at the selected node forces g_n=0; the odd row forces g_n=1. Conversely every allowed infinite branch gives an assignment: set s_n=1, f to its branch indicator, g_n to its branch bit, u_n=1-g_n; set t_(n,j)=1-f_(n,j)-g_n for even j, and t_(n,j)=g_n-f_(n,j) for odd j. All slack values are in {0,1}: at selected nodes the bit agrees with parity, and at other nodes f=0. Thus the rows describe precisely the zero assignment and the allowed branch assignments. The latter are unique per binary branch.

## 3. Compress all rows into one rational coordinate

Enumerate the rows starting with the root row, followed by the forbidden root row if present, then finite successive level blocks. In the block for level n>=1 put the activation and gate rows first, then the flow rows from level n-1, forbidden rows at level n, and digit rows at level n. In particular the first occurrence of g_n is positive in its gate row, and the first occurrence of s_0 is negative in the root row.

For the height-one construction only, prepend a distinguished row s_0 with desired value 1 (all other desired row values remain zero). For the zero construction all desired values are zero.

Index rows by i>=0. Set w_i=2^(-i(i+3)); these are positive rationals, w_0=1, w_(i+1)<=w_i/8. Write c_(iv) for the signed coefficient of variable v in row i, and define

    Y_v = sum_i c_(iv) w_i.

Each sum for one variable is finite, hence rational. Moreover

    sum_v |Y_v| <= sum_i sum_v |c_(iv)| w_i <= 4 sum_i w_i < infinity.

The first nonzero coefficient dominates all later contributions, since the total later weights are at most w_i/7. Thus Y_v is nonzero and has the sign of that first coefficient. In particular Y_(g_n)>0. In the zero construction Y_(s_0)<0; in the height-one construction Y_(s_0)-1<0, by the first nonzero coefficient after the distinguished row (the root row).

For any binary assignment b=(b_v), absolute summability of the coefficient double series permits rearrangement:

    sum_v b_v Y_v = sum_i w_i (sum_v c_(iv) b_v).

If the weighted sum is the desired height h, subtract the desired row vector (all zero for h=0, or value 1 at the distinguished row and zero elsewhere for h=1). The resulting integer residuals d_i satisfy |d_i|<=3, including the distinguished residual s_0-1. If any residual is nonzero, its least nonzero index i contributes magnitude at least w_i, while the entire later tail contributes at most 3 w_i/7. Contradiction. Conversely zero residuals give exactly the desired height. This is exact infinite-series separation, not a finite-prefix test.

## 4. Horizontal coordinates and nonzero-coordinate guarantee

Write e_k for the kth coordinate basis vector and 1_d for the vector of all ones. Give variable s_0 the original horizontal vector X^0_(s_0)=-L 1_d, variable g_(k+(m-1)d) the vector X^0=2L 2^(-m) e_k, and every other variable X^0=0. Their total l1 norm is 3Ld.

For the zero construction set delta_v=0 for all v. For the height-one construction set delta_(s_0)=1 and all other delta_v=0. The sequence of rational vectors (one per variable, any enumeration) is

    z_v = (X^0_v + (Y_v-delta_v) 1_d, Y_v).

It is absolutely summable. Every coordinate of every z_v is nonzero: its last coordinate is Y_v !=0; for g_n the horizontal coordinates are all positive; for s_0 all horizontal coordinates are negative; for every other variable the horizontal coordinates equal Y_v.

On the desired section the horizontal correction is y for the zero construction and y-s_0 for the height-one construction. This correction vanishes there, since y=0 in the former and y=s_0=1 in the latter. The remaining horizontal sum is zero for the inactive assignment and the exact binary box limit for an active branch. Thus the zero construction has zero section {0} union K, and the height-one construction has height-one section K. In the latter, height zero forces s_0=0 and all other homogeneous rows zero (apply the same no-cancellation argument with all desired row values zero), hence its zero section is just {0}. This proves parts 1 and 2, including K empty. Coordinate interchange gives the vertical-section version of the source question. A rational nonzero target height can be obtained by rational rescaling of the last coordinate.

## 5. Dimension control

For arbitrary subsum choices (not merely constrained branch assignments), every row value is one of at most seven integers, -3,...,3. Consequently the vertical projection lies in a union of at most 7^n intervals, one per prefix of n rows, of length <=6 sum_(i>=n) w_i <= (48/7)w_n. For epsilon small choose n with w_n<=epsilon<w_(n-1). The projection has an epsilon cover of size at most C 7^n for an absolute constant C, while log(1/epsilon)>(n-1)(n+2)log 2. Its upper box dimension is zero. Since E is bounded in its first d coordinates, a product cover gives upper box dimension of E at most d.

Conversely restrict arbitrary subsum choices to those with s_0=0, still allowing independent g_n and all other variables. The Lipschitz linear map (x,y) -> x-y 1_d sends this subfamily onto [0,2L]^d, by the independent binary sums, irrespective of the row constraints (delta_(s_0) contributes zero). Hence dim_H E>=d. Together with dim_H E<=upper box dim E this proves part 3, and d<d+1 gives the stated nullity and empty interior.

## 6. Kernel-checked core and exact correspondence

Lean source: [UniversalSections12.lean](../sims/UniversalSections12.lean), Git blob ff65a8ac980e7fb9b78d18e4e434b0464101f818, SHA-256 b6da9a6b3de8a9f11d0c0da925865c364c499a21b4152cf82816e7884ad31e9c. Locally compiled with Lean 4.36.0-rc2, command lean --error=hasSorry UniversalSections12.lean. Twenty named theorem reports: digit_bound, tail_bound, prefix_tail, zero_at, no_cancellation, binary_split, branch_selected, branch_step, branch_in_range, no_other_selected, inactive, selected_digit, digit_slack, inactive_digit, digit_row_bound, constant_activation, encoded_path, indicator_flow, indicator_allowed, indicator_digit_rows. Axioms limited to standard Lean axioms (propext, Classical.choice, Quot.sound); no sorryAx.

The no_cancellation theorem assumes positive rational w with w(n+1)<=w(n)/8 and integer residuals bounded by 3. Its Vanishes predicate is eventual rational-prefix magnitude less than every positive rational epsilon, exactly what real-series sum zero implies here. It proves all residuals vanish, with no truncation. Flow extends the finite levels by zeros at out-of-range indices, so its all-Nat-index formulation is satisfied by the actual tree equations. encoded_path constructs the branch and its exact relation to g; indicator_flow, indicator_allowed, and indicator_digit_rows prove the reverse direction (the proof above gives the explicit slack and activation values). Inactive root and digit lemmas cover the zero branch. The analytic passage from rational prefixes to absolutely convergent real series, rearrangement, compact dyadic boxes, enumeration, coordinate nonvanishing and dimension estimates is the explicit human proof above, not claimed as kernel formalization.

## 7. Source scope and novelty

The original Q6.1 is the existence of a planar achievement set whose zero horizontal cut is not a P-sum. Kula–Nowakowski, Results Math 79 (2024), DOI 10.1007/s00025-024-02239-8, section 6: https://link.springer.com/article/10.1007/s00025-024-02239-8 . The 2025 survey, Problem 26, uses vertical cuts: https://arxiv.org/html/2512.17285v1 . The A7 explicit example already answers both. Our universality theorem determines all possible compact cuts, including ones neither P-sums nor regularly closed. The recent spectre preprint arXiv:2512.11803 was text-inspected; it discusses P-sums and planar achievement sets, but no exact universality theorem was located in its P-sum and planar sections. Scoped literature searches found no direct prior theorem; novelty is provisional, not a proof of absence. No extra original-problem count and no claim that the broad topological classification of planar achievement sets is solved.
