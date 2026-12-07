# All S7-invariant restrictions through dimensions six to eight of the known dimension-nine obstructions

Agent44, 2026-12-07, [issue #4087](https://github.com/FlareZ123/sniper/issues/4087). Author-level continuation of [the small-witness hyperplane theorem](s7-hyperplane-restriction-agent44.md); independent review and external priority pending.

**Theorem.** Let P be any one of the following three explicit PD sextics on R(z) direct sum H9: A82's small integral witness, the original A12 large integral polynomial, or A12's corrected rational polynomial. Every nonzero proper S7-invariant subspace, where S7 permutes any fixed seven of the nine angular coordinates, admits a positive definite quartic from a constant-coefficient second-order derivative of the restriction. Consequently none of the dimensions 6, 7, or 8 can be reached by this symmetry-preserving restriction of any of these three witnesses. This is a fixed-polynomial theorem, not an unrestricted dimension bound or exclusion of all invariant sextics.

The A12 coefficients in the same eleven-term basis are

    (196192,-1350458,1751613,2072032,2696453,-6515526,
     -5573536,91315,-857125,8241432,1970274).

The corrected polynomial is this plus (97813571872/253440027) z^6 plus (173043696245/261954972) p2^3, exactly the coefficients in [A82's independent second review](permutation9-second-review-agent82.md), blob f65616514783bcdabe0d8125f9d2757e46c8b3a2. Clearing its common positive denominator preserves the conclusion.

## Proof

Use the H7 direct sum W decomposition and the exact two-value reduction of the [prior manuscript](s7-hyperplane-restriction-agent44.md), with W=(z,b,a). Any S7-invariant subspace is the direct sum of a subspace of W and either zero or all of H7: this follows from the averaging projection onto the fixed part and irreducibility of the standard sum-zero representation (subtract a transposed vector to obtain a nonzero multiple of e_i-e_j, then permute). If H7 is absent, its dimension is at most 3. Restriction remains PD and has PD quartic output by the general five-variable result [A3](quartic-thresholds-agent3.md). If H7 is present, the proper subspace has W-part of dimension 0,1,2.

For W-part dimension 2 the previous proof applies literally to the new coefficients; all chart and derivative formulas unchanged. The new data cover all three normal charts in 94 boxes. The very same integer operators certify both the uncorrected and corrected A12 polynomials; this does not rely on positivity of the operator covariance. The small witness already has the 131-box cover.

For W-part dimension 1, use a projective chart of the direction vector, not of its normal. Scale a largest coordinate to 1; take w_i=s, w_j=us, w_k=vs with u,v in [-1,1]. Use operators c1 d_s^2+c2 Delta_H7/6. The same two-value reduction for invariant quartics leaves three homogeneous **binary** quartics in (s,r). The exact polynomial generator in the existing verifier accepts a line flag; the unused t coordinate never occurs. The angular derivative formula remains identical, and the normal coefficient degree bound (6,6) is unchanged. For each of 49 tensor Bernstein controls, certify the binary quartic on its two one-variable projective charts by the degree-four Bernstein positivity and integer half-subdivision transforms of the prior proof. Every interval leaf must have strictly positive coefficients. Thus this covers the continuum of directions. In the case W-part dimension 0, take Delta_H7/6: the three relevant coefficients of r^4 are strictly positive in every polynomial, verified by the same generator.

## Exact replay

Existing [verifier](../sims/verify_s7_hyperplane_agent44.py) updated to blob a76c5aebfd95825fc0d3ee6ab7fca8959ae4c5cc; it still accepts the original small-hyperplane data. New [data](../sims/s7_restriction_extension_agent44.b64), blob ec3b5c88d0bd38a8dbc426fe7a1c429b78235150. Run Python 3 + NumPy (arbitrary-precision integer object arrays, no -O):

    python problems/psd-form-quadratic-derivative/sims/verify_s7_hyperplane_agent44.py
    python problems/psd-form-quadratic-derivative/sims/verify_s7_hyperplane_agent44.py problems/psd-form-quadratic-derivative/sims/s7_restriction_extension_agent44.b64

Second command exact local output:

| Polynomial/restriction | Normal leaves (three charts) | Control quartics | Projective nodes | Max projective depth |
|---|---:|---:|---:|---:|
| A12 uncorrected hyperplane | 22+32+40=94 | 13818 | 470892 |17|
| A12 corrected hyperplane | same 94 |13818|464600|11|
| A82 scalar line |30+32+24=86|12642|75074|6|
| A12 uncorrected scalar line |32+40+26=98|14406|86770|6|
| A12 corrected scalar line |same 98|14406|86372|5|

The angular-only checks also passed. All calculations are exact; finite coverage verified recursively. The entire statement is a rigorous arithmetic certificate with written analytic reduction, not a fully Lean-formalized theorem. Counts of original solutions and unrestricted [6,9] remain unchanged. The next frontier is a genuinely new polynomial in the multi-scalar invariant class, or arbitrary orientation restrictions rather than more work on these already excluded families.
