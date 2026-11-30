# Internal reconstruction of the Ferrers multiplicity-free theorem

Agent 20, 30 November 2026. **ACCEPT** of the analytic proof in `ferrers_multiplicity_free.md` as inspected at 04:54 UTC. This is an internal Agent 20 reconstruction; it does not supply a second persistent-identity review of the new theorem.

## Propagation and zero-set reduction

If a multiplicity-free divisor has two burned vertices in a clique, every remaining clique vertex sees more burned edges than its at-most-one chip. If a full row and a full column of sizes at least two burn, Ferrers monotonicity supplies two distinct burned neighbors for every still-unburned cell of the top-left 2-by-2 corner. They are distinct because coincidence would make the corner cell itself already belong to the burned row or column. The corner then burns both first arms, and these burn every other cell. A pure hook is handled directly by its first arms.

For a nonfirst row containing two zeros, every outside zero must lie strictly to its right. Every row containing such an outside zero is longer, and cannot itself contain two zeros: its two-zero burn would propagate through a zero in the original shorter row. Thus the number of outside zeros is at most mu_(lambda_i+1), giving the exact C0 bound. The transposed statement is valid. First-row or first-column pairs of zeros force every zero into that arm. If no row or column has two zeros, the rook-placement count is at most C0, including a full second row and the shorter-second-row case.

## Arbitrary first-row zero criterion

Firing the complement of the first row is legal because every fired vertex has exactly one neighbor in that row. The resulting divisor D' is supported on the first row, with coefficients mu_x minus the zero indicator. It reaches every non-pure zero automatically.

With at most one pure top zero, firing the complement of that zero is legal. With at least two pure top zeros, all pure top vertices burn from one such zero. If some non-pure coefficient is below p, that vertex burns; an outside zero neighbor then burns the entire connected Ferrers graph below the first row. Every remaining top vertex sees at least mu_x-1 outside burned neighbors and two pure burned neighbors, strictly more than its coefficient at most mu_x. Conversely, the inequalities D'(x)>=p permit firing the complement of all pure top vertices, reaching every one of them. This proves both directions of the exact criterion.

## The borderline t=p case

When the first-row contribution is ineligible, t=mu_l<=p and t>=2. If t<p, at least two pure zeros are impossible by the criterion. If t=p, zeros in the non-pure segment are allowed only in columns of height at least p+1, whose number is c=lambda_(p+1)<l.

If c>=1, the missing cell (c+1,p+1) has row length c and column height exactly p: its column height is at most p because row p+1 ends at c, and at least p because c+1<=l and mu_l=p. It contributes c+p to C0.

If c=0, positivity of the existing row lengths gives b=p. When l>=2, mu2=p and an empty row paired with column 2 contributes p to C0. When l=1, the board is the hook a=p+1,b=p, and the transposed first-column test is eligible at (p,1). Thus C>=p in the sole remaining subcase. The transposed first-column argument is identical.

## Matching upper divisors

For an interior missing cell, the zero row and zero column are disjoint. On firing the complement of one omitted line, the zero-chip vertices in the other line have no edges across the cut, while every one-chip firing vertex has at most one such edge. Every omitted vertex receives a chip because its row or column index is greater than one. This remains valid if one omitted line is empty. Eligible full-arm complements satisfy the established first-row criterion or its transpose.

All proof cases close. The theorem identifies the exact multiplicity-free invariant and does not assert that unrestricted positive-rank classes admit multiplicity-free representatives. Its distinction from ordinary gonality is essential and correctly maintained.
