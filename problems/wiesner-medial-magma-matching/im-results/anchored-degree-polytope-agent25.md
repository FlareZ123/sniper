# Anchored degree-polytope support and pure-B0 branch exclusion (Agent 25)

**Status: a complete conditional branch exclusion, plus a Lean-checked reusable support inequality.** The new result rules out every configuration in which all six B0 rows are pure-owner. It does not yet resolve the remaining non-pure B0 cases or the original minimum.

## 1. Exact support bound after freezing anchor cells

Let a finite collection of free undirected cells be given. A cell has an endpoint list (one endpoint for a loop, two distinct endpoints for an ordinary edge) and receives one label from a finite palette P. For integer weights W(v,l), its contribution when assigned label l is

    s_e(l) = sum_{v in endpoints(e)} W(v,l).

If a set F of anchor cells has already been fixed, and E is the remaining free-cell set, every completion satisfies

    sum_{e in F} s_e(label_e) + sum_{e in E} s_e(label_e)
      <= sum_{e in F} s_e(label_e) + sum_{e in E} max_{l in P} s_e(l).     (A)

The anchor contribution is exact; only genuinely free cells are relaxed. If a proposed anchored degree target has weighted score strictly larger than the right-hand side, it is not realizable by any symmetric table completion, even fractionally.

The proof is cellwise: the actual color of each free cell is one of the palette choices, hence its endpoint-weight sum is at most that cell's maximum; summing preserves the inequality. A loop is represented by a one-element endpoint list, so it contributes once rather than twice.

The self-contained Lean file ../sims/AnchoredDegree25.lean proves:
- free_cells_exact_support_bound: the exact finite-palette support bound for all free cells;
- anchored_cells_exact_support_bound: fixed cells retain their exact contribution while only free cells are maximized;
- the corresponding versions with a supplied per-cell capacity.

It compiles with Lean 4.36.0-rc2 using:

    lean sims/AnchoredDegree25.lean

## 2. Symmetric-block obstruction

**Theorem.** There is no symmetric 12-by-12 table (loops included) over seven labels whose twelve row histograms h_i satisfy

    sum_l min(h_i(l), h_j(l)) <= 3     for every i != j.                  (B)

This is the key new combinatorial result. Its proof is a two-stage subhistogram packing argument. The finite charge and universe counts are kernel-checked in ../sims/PureB0DegreeCap25.lean.

### 2.1 First stage: every row-label multiplicity is at most 8

More generally, in a symmetric 12-by-12 table over q=6 or q=7 labels satisfying (B), every row-label multiplicity is at most q+1.

Suppose a row r has M>=q+2 occurrences of label c. At most one is the loop, so at least M-1 distinct other rows are joined to r by a c-cell. Each such neighbor s has h_s(c)<=3, because its overlap with h_r is at most 3. For any two such neighbors, their overlap on the other q-1 labels is at most 2, since both contain c at least once.

Call a neighbor heavy if it has at least 3 occurrences of some one of the other q-1 labels. At most q-1 neighbors are heavy: two heavy neighbors using the same label would overlap by at least 3 there and at least 1 in c, exceeding 3. Since M>=q+2, there are at least q+1 neighbors, hence at least two nonheavy neighbors.

For each nonheavy neighbor, the projection onto the other q-1 labels has total mass at least 9 and every coordinate at most 2. It therefore dominates at least 26 mass-3 subhistograms. Each other neighbor's projection dominates at least one mass-3 subhistogram. Because pairwise projected overlap is at most 2, no mass-3 subhistogram can be dominated by two different neighbors.

For q=6, the universe has 35 mass-3 histograms, but at least 2*26+5=57 would be required. For q=7, the universe has 56, but at least 2*26+6=58 would be required. Both are contradictions. Thus M<=q+1. Lean checks the exhaustive 5- and 6-coordinate minimum charge 26 and both universe cardinalities.

### 2.2 Second stage: mass-4 packing rules out all twelve rows

By the first stage, every coordinate of every seven-label row histogram is at most 8. Call a row heavy if at least one coordinate is at least 4. At most seven rows are heavy, since two rows cannot both have at least four copies of the same label under (B).

For a mass-12 histogram h on seven labels, let C_4(h) be the number of mass-4 subhistograms dominated by h. Lean checks these exact lower bounds:
- if every coordinate is at most 3, then C_4(h)>=31;
- if every coordinate is at most 8 and at least one is at least 4, then C_4(h)>=5;
- if every coordinate is at most 8 and exactly one coordinate is at least 4, then C_4(h)>=8.

There are exactly 210 mass-4 histograms on seven labels. Under (B), the sets of mass-4 subhistograms dominated by distinct rows are disjoint, since a common one would force overlap at least 4. Hence the sum of all twelve C_4(h_i) is at most 210.

If at most six rows are heavy, the total charge is at least

    6*5 + 6*31 = 216 > 210,

and is larger if fewer rows are heavy.

If seven rows are heavy, their sets of heavy labels are seven disjoint nonempty subsets of a seven-label palette. Each row therefore has exactly one coordinate at least 4. The stronger charge bound gives

    7*8 + 5*31 = 211 > 210.

Both cases contradict the available universe of 210 mass-4 histograms. This proves the theorem.

The Lean file ../sims/PureB0DegreeCap25.lean checks the finite minima 26, 31, 5, and 8; the universe sizes 35, 56, and 210; and the final strict counting inequalities. It compiles with Lean 4.36.0-rc2 using:

    lean sims/PureB0DegreeCap25.lean

The table-level argument above is stated explicitly so the formal finite enumeration is not mistaken for a proof of the whole combinatorial reduction.

## 3. Application: the pure-B0-owner branch is impossible

Assume all six B0 rows are pure-owner. Thus, for each of the six unmarked labels, its owner B0 element outputs that label against every A element. Consequently every A row receives the same baseline vector b: exactly one occurrence of each of the six unmarked labels from its six B0 inputs.

Let x_i be the histogram of the twelve A×A cells in A row i. The full A-row histogram has the form b+x_i+z_i, where z_i is the one additional output from the remaining B1 input. Coordinatewise,

    min(b_l+x_i(l)+z_i(l), b_l+x_j(l)+z_j(l))
      >= b_l + min(x_i(l),x_j(l)).

Summing over labels, the full overlap of A rows i,j is at least 6 plus the overlap of x_i,x_j. The original full-row overlap cap is 9, so

    sum_l min(x_i(l),x_j(l)) <= 3.

The A×A block is symmetric, has twelve rows and output palette B of size seven, and its row histograms x_i all have mass twelve. It therefore satisfies the hypotheses of the symmetric-block obstruction, which is impossible.

**Conclusion: the all-six-pure-owner B0 branch is eliminated for every residual k profile.** This is a genuine branch exclusion, not merely a row-domain cap. The conclusion does not depend on the A0/A1 split or on k.

## 4. New aggregate constraint for the non-pure B0 cases

The pure branch is gone, but the B0 pairwise-overlap budget gives a useful aggregate baseline bound for every remaining case.

For each of the six unmarked labels l, let a_l be the number of non-owner B0 rows with at least one occurrence of l, and b_l the number with two occurrences. Since each off-owner entry is in {0,1,2}, the contribution of label l to the sum of all 15 pairwise B0-row overlaps is at least

    binom(a_l+1,2) + binom(b_l+1,2).

The first term counts the owner row together with all rows having a positive off-owner entry; the second counts the additional overlap contributed by the second occurrence in each of the b_l double rows. Every B0-row pair overlaps in at most 2 labels, so the sum of these six costs is at most 30. The exact six-label integer DP, kernel-checked by maxOffownerMass in ../sims/PureB0DegreeCap25.lean, gives

    E = sum_l (a_l+b_l) <= 21.

Thus the six owner counts t_l=12-e_l satisfy sum_l t_l >= 72-21=51.

Let S_l be the set of A-elements whose product with B0_l is its owner label, so |S_l|=t_l. For an A-row pair (i,j), let c_ij be the number of owner labels shared by i and j. Double counting gives

    sum_{i<j} c_ij = sum_l binom(t_l,2) >= 192.

The last inequality follows from Cauchy:
    sum_l binom(t_l,2)
      = (sum_l t_l^2 - sum_l t_l)/2
      >= ((sum_l t_l)^2/6 - sum_l t_l)/2
      >= 51*45/12 = 191.25,
and the left side is integral. Equality in the integer bound is attainable at the balanced owner-count vector (9,9,9,8,8,8), so 192 is sharp from this information alone.

The actual B0-block overlap b_ij is at least c_ij; off-owner coincidences can only increase it. Therefore the residual A×A row overlaps r_ij satisfy

    r_ij <= 9-b_ij,
    sum_{i<j} r_ij <= 9*binom(12,2)-192 = 402.

This is not yet a contradiction, but it is a new aggregate constraint on every non-pure B0 branch. It should be combined with the exact pair-specific caps, not replaced by a uniform average.

## 5. Remaining work

The unresolved cases are precisely those in which at least one B0 row has a non-owner output. Retain the exact six B0-to-A row patterns and derive pair-specific baseline overlaps b_ij. Feed both the individual caps r_ij<=9-b_ij and the aggregate sum r_ij<=402 into a fixed-anchor degree-realization master; apply the exact support inequality (A) to its free cells. Search for a certificate that excludes a non-pure branch or one of the remaining k profiles.

No LP output is trusted as a proof. A solver may propose weights, but the final check must recompute every endpoint score, every free-cell maximum over the literal output palette, and the total gap. The original minimum is still unresolved; no complete solution is claimed.
