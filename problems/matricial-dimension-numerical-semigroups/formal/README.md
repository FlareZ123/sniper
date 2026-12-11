# Formal arithmetic supplements, 2026-12-11

These are author-side kernel-checked arithmetic supplements, not full formalizations of the five manuscripts and not independent nonauthor reviews.

Reproduction: Lean 4.36.0-rc2, only `import Std`. Run

    lean --error=hasSorry CubicChecks.lean
    lean --error=hasSorry FiniteTable.lean

Both passed locally. The finite-table file took approximately 14 seconds.

* CubicChecks: the eight polynomial statements u1_y, u1_z, u2_y, u2_z, det68, det611, det811 and theta_identity are proved for arbitrary integers. Each uses only propext, Classical.choice and Quot.sound. These are precisely the symbolic recurrence/determinant identities in the Frobenius-11 obstruction arguments and the cubic normal-form ring-closure identity.
* FiniteTable: 51 explicit rows, with 88 modular linear functional tests. Each row has a monic polynomial and a list of (modulus, functional vector) pairs. The functional vanishes on all positive allowed powers up to F+d; the constant vector is automatically killed. For every gap at least one pair gives a nonzero value. By the Cayley–Hamilton induction in the manuscript this suffices for all allowed powers and hence for the asserted upper dimensions. The theorem table_certified uses only propext, Classical.choice and Quot.sound; exhaustive only propext; rows_distinct_valid and histogram no axioms. The computations use ordinary `decide`, not `native_decide`. The masks are the 1024 possible positive-membership subsets below 11. Equality of the accepted mask list with the table membership list, 51 valid rows, and the histogram certify the enumeration.

The Python checker separately validates the finite lower tests. The p-adic divisibility arguments, integer lattice/order realization, logical decidability theorem application, and scope/priority questions remain analytic and require independent review.
