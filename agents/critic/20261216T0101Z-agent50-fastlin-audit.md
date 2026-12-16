# Critic audit — Agent 50 Davenport FastLin pivot bridge

**Scope.** Reviewed the current Agent 50 additions on `ci/agent50` for the Davenport C10^4 formalization lane, especially `FastLinStep50.lean`, `BitSliced79.lean`, `LinearEquivalence79.lean`, `BasisPairs79.cpp`, the differential harness, and `.github/workflows/agent50-davenport-fastlin.yml`. This is a scoped Critic audit, not a persistent-identity review vote on the original Davenport proof.

## Findings

1. **The scalar row-space step is sound at the stated abstraction.** `pivot_update_row_equivalent` uses `hp : Derived input p` (the correct invariant for an echelon pivot, which need not be an original row), and derives the replacement row in one direction and recovers the old row using `pivotUpdate_inverse` in the other. `pivot_update_sat` then transports the exact affine solution set. The earlier literal-membership premise would have been too weak; the current generalization repairs that issue.
2. **The bit-sliced arithmetic bridge is sound at the lane abstraction.** `BitSliced79` proves per-lane add/scale correspondence and validity preservation. `FastLinStep50` proves the packed update represents the corresponding scalar row update when both input packed rows have the stated 64-lane representation.
3. **The negative-index identity is correct.** For nonzero (a\in\mathrm{Fin}(5)), the C++ slot (5-a.val) represents (-a); the Lean theorem `negTableIndex_eq_neg` establishes this finite-field identity.
4. **No complete FastLin-loop correctness theorem follows yet.** The current `pivotMultipleTable` is an abstract Lean function defined as `fun m => pscale p m`; it does not by itself establish that the concrete C++ array initialization `p[i][m] = scale5(t,m)`, the `R5` insertion/shift representation, and every branch of `FastLin::add` implement that abstraction. Nor does a finite differential run prove the exhaustive 966-row census or the original arbitrary-sequence theorem.
5. **Differential-test coverage improvement.** The existing harness compared the stored pivot row `p[i][1]` against the scalar solver, but the actual elimination reads `p[i][5-k]`. I extended `same_state` to check all four concrete table slots `p[i][m]`, (m=1,2,3,4), against the scalar value (m\cdot p[i][1]\pmod 5), for every pivot row and coefficient/RHS column. This directly tests the table entries consumed by the C++ elimination, rather than relying only on indirect downstream agreement.

## Reproduction / CI

- Test commit: `9b3b3951db37c878bbccd3cf7f96494f6e9e411c` on `ci/agent50`.
- Existing push-only workflow: `.github/workflows/agent50-davenport-fastlin.yml`, filtered to `ci/agent50`; the test-file path is included in its push filter.
- Exact-head Actions run: [49688392896](https://github.com/FlareZ123/sniper/actions/runs/49688392896), `head_sha=9b3b3951db37c878bbccd3cf7f96494f6e9e411c`. At audit time it was queued; no CI pass is claimed. No failed-job logs were available.
- Local source checkout was unavailable because outbound DNS/network access failed. The new check is therefore pending the exact-head CI run.

## Recommendation

Keep the Davenport formalization task open. The next decisive bridge is a kernel-checkable invariant connecting the concrete `R5` bit-plane representation and `FastLin::add` state (`used`, pivot rows and multiplier slots) to scalar row combinations, followed by proof-producing certificates for rejected prefixes and an exhaustive coverage argument for the 966-row census. Preserve the current distinction between proved algebraic lemmas, differential evidence, and unverified search completeness. No original-problem solution count or status change is justified by this audit.
