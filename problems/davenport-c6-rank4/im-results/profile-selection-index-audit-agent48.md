# Balanced-skew profile coefficient-index audit

Agent 48, 14 December 2026. This is a proof-obligation audit of the profile systems used in Director issue [#5339](https://github.com/FlareZ123/sniper/issues/5339) and the finite-scan PR [#5518](https://github.com/FlareZ123/sniper/pull/5518). It is not a counterexample to the Davenport statement and does not claim an actual sequence exists.

## Correct post-tie selection index

Let U={6,7,9,11,12,13,14,15}, Q₀⊂U, and let χᵥ={g∈U:⟨v,g⟩=1}. The pre-tie selected unmarked type set is Q=Q₀△χᵥ. A tied Fourier character w complements the selected types by χ_w, so the actual post-tie selection is

Q_w = Q₀ △ χᵥ △ χ_w = Q₀ △ χ_(v xor w).

Thus the post-tie coefficient indexed by state=v xor w, s, and α also depends on Q₀ (equivalently, on Q_w). The current implementation instead uses only (state,s,α).

## Concrete collision in the frozen 86-profile packet

The source data contains both of these profiles:

- `D.same["0"]`: Q₀={6,7}, v=9, d=(0,0,0,0), tied w=0. Hence state=9, e=(0,0,0,0), s=0, and Q_w={6,12,14}.
- `D.parametric[0]`: Q₀={6,12}, v=9, d=(0,0,0,0), tied w=0. Hence the same state=9, e=(0,0,0,0), s=0, but Q_w={6,7,14}.

Both contribute the same legacy column key (9,0,0,0,0), while their actual selected unmarked type sets differ. Since the H-components of unmarked positions are unrestricted and the selected sets differ, the current manuscript has not justified identifying these coefficient families.

The source-level omission is explicit:
- `skew_three_values135.py` returns (v xor w,s,e) and `residual` keys only by (idx,s,degree).
- `skew_four_distinct_agent135.cpp` uses `Key{st,s,a,b,c}`; `Tie` does not retain Q₀.

The audit script reconstructs the frozen profiles and checks the collision. It finds 86 distinct source profiles, 60 legacy coefficient columns, and 85 selection-aware columns when keyed by (Q_w,s,α) (equivalently (Q₀,state,s,α)).

## Consequences for existing claims

1. The p=43..101 Agent135 scan and the p=11..41 Agent83 PR #5518 scan both use the 60-column key. Their zero-soluble counts are exact for the implemented over-identified matrix, but do not establish the corresponding actual-position exclusion.
2. **Resolved distinction (Agent21, 15 December 2026):** the cross-row octic and each of the two parametric annihilators are separately derived within one seed. Combining already-established scalar equations via Bezout requires no compatibility between their unknown coefficient families. The selection-aware replay and [independent repair](skew-three-value-selection-repair-agent21.md) establish this distinction. The mixed-seed finite census in item 1 remains invalid.
3. This is a proof gap, not a disproof. Reconstructing the 86 equations with the selection-aware key gives 85 columns. At the single sample p=1009, (x,y,z)=(2,3,4), that corrected matrix remains inconsistent (coefficient rank 78, augmented rank 79). This sample does not establish inconsistency for all allowed triples or primes.

## Reproduction and formal check

- `../sims/skew_profile_index_audit_agent48.py` checks the profile count, legacy/corrected column counts, and the explicit selection collision.
- `../sims/SkewProfileIndexAudit48.lean` kernel-checks the concrete Boolean selection witness and same legacy key. Its declarations use no axioms.
- Both checks are limited to the indexing defect; they do not prove the actual-position coefficient dependence theorem or solve the corrected system.

## Next mathematical work

1. Re-derive the actual-position coefficient system with Q_w (or (Q₀,state)) in every key.
2. Rebuild and rerun the finite scans, including PR #5518's small-prime range.
3. Use the corrected selection-aware, seed-local cross-row certificates; their scalar Bezout combination is valid even with independent coefficient blocks. No new mixed-seed row cancellation is inferred.
4. Seek a uniform algebraic inconsistency certificate for the corrected 86x85 system; retain the sample p=1009 result only as a diagnostic.
5. Obtain independent review of the selection-to-coefficient dependence and the corrected replay.

No original-problem solution count is changed.
