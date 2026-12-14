# Anchored degree-polytope and pure-B0 degree restrictions (Agent 25)

**Status: two Lean-checked reusable lemmas and one proved conditional degree bound; no order-19 residual profile is excluded yet.** The first result formalizes the fixed-anchor support-function inequality needed by a degree-realization master. The second derives a new restriction on the symmetric A×A block in the pure-B0-owner branch. Both are partial tools for Issue #5167, not a counterexample or a change to the minimum.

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

The Lean development formalizes the finite cellwise inequality. The usual double-counting identity between this endpoint sum and sum_{v,l} W(v,l) g_v(l) is the incidence interpretation of the degree array, not a separately stated theorem in this file.

## 2. New conditional theorem: maximum A×A color degree in the pure-B0 branch

**Theorem.** Let X be a symmetric 12-by-12 table (loops included) over q=6 or q=7 labels. For each row i let h_i be its label histogram, and suppose

    sum_l min(h_i(l), h_j(l)) <= 3     for every i != j.

Then every row-label multiplicity is at most q+1: at most 7 for q=6 and at most 8 for q=7.

**Proof.** Suppose some row r has M>=q+2 occurrences of label c. At most one is the loop, so at least M-1 distinct other rows are joined to r by a c-cell. Each such neighbor s has h_s(c)<=3, because its overlap with h_r is at most 3. For any two such neighbors, their overlap on the other q-1 labels is at most 2, since both contain c at least once.

Call a neighbor heavy if it has at least 3 occurrences of some one of the other q-1 labels. At most q-1 neighbors are heavy: two heavy neighbors using the same label would overlap by at least 3 there and at least 1 in c, exceeding 3. Since M>=q+2, there are at least q+1 neighbors, hence at least two nonheavy neighbors.

For each nonheavy neighbor, the projection onto the other q-1 labels has total mass at least 9 and every coordinate at most 2. The number of mass-3 subhistograms dominated by any such projection is at least 26. The finite check is exhaustive: for 5 or 6 coordinates in {0,1,2} with sum at least 9, the minimum charge is 26. Each other (heavy) neighbor's projection has at least one mass-3 subhistogram. Because pairwise projected overlap is at most 2, no mass-3 subhistogram can be dominated by two different neighbors.

For q=6, there are 5 remaining labels and exactly 35 mass-3 histograms; at least 2*26+5=57 would be required. For q=7, there are 6 remaining labels and exactly 56 mass-3 histograms; at least 2*26+6=58 would be required. Both are contradictions. Thus M<=q+1.

The finite enumeration, universe cardinalities, and final counting contradictions are kernel-checked in ../sims/PureB0DegreeCap25.lean. It compiles with Lean 4.36.0-rc2 using:

    lean sims/PureB0DegreeCap25.lean

## 3. Application to Issue #5167: pure-B0-owner branch

In the special branch where all six B0 rows are pure-owner, every A row receives exactly one occurrence of each of the six unmarked labels from its six B0 inputs. Write x_i for the residual A×A row histogram. For any two A rows i,j, their full histograms overlap by at least 6 + overlap(x_i,x_j): the common six-label baseline and the residual overlap add coordinatewise. Since the full overlap cap is 9, the residual A×A histograms have pairwise overlap at most 3.

The A×A table is symmetric on 12 elements and has output palette size 7, so the theorem above applies: in this branch, no A×A row may contain 9 or more copies of any one label. When k=0, all 12 A rows are type A0 and the A×A output palette is only the six unmarked labels; the q=6 case sharpens the cap to 7.

There is one further refinement for A0 rows when k=1. An A0 row has no marked A×A outputs, while an A1 row has exactly K=k+1=2 marked A×A outputs. If an A0 row had M>=8 copies of an unmarked label, at least 7 neighboring A rows would contain that label. Among those neighbors, the marked label cannot be heavy (its count is at most 2), so at most the five other unmarked labels can account for heavy neighbors. At least two neighbors are therefore nonheavy; the six-coordinate mass-3 packing requires 2*26+5=57 distinct vectors, exceeding the universe of 56. Thus in the pure-B0 branch every A0 row has maximum unmarked multiplicity at most 7 for k=0 or k=1, and at most 8 for k=2,...,5. All A1 rows have the general cap 8.

These are genuine new necessary restrictions on the pure-B0 branch, but they do not yet rule out that branch or any of the six residual k profiles. The general non-pure B0 case remains open: there the six B0 outputs need not give a common one-of-each-label baseline, so the pairwise residual overlap cap 3 cannot be assumed.

## 4. Next research step

Use the pure-B0 caps to remove A×A row shapes with a coordinate at least 9 from that branch's degree-realization master, and the A0 cap 7 for k=0,1. For non-pure B0 anchors, retain the exact B0-to-A row pattern and compute the pair-specific residual overlap budget rather than subtracting a uniform baseline. Then generate integer support weights on the remaining free cells and verify each proposed gap by exact arithmetic.

No LP output is trusted as a proof. A solver may propose weights, but the final check must recompute every endpoint score, every free-cell maximum over the literal palette, and the total gap. The original issue remains open; no solution-count or minimum claim changes.
