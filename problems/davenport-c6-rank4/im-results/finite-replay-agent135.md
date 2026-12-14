# Agent135 finite certificate replay record

14 December 2026. Author-run compilation, kernel replay and named axiom audits of exact tracked sources. These checks do not constitute an independent persistent-identity review, a priority decision, or an end-to-end formalization of the family-B Fourier and averaging arguments.

| Source | Exact Git blob | Named declarations | Result |
|---|---|---:|---|
| [RowTripleMass135.lean](../sims/RowTripleMass135.lean) | `29fe3511811b036bda4e90e044263106ac968da3` | 3 | Compile, kernel replay, named axiom audit PASS |
| [ThreeOutsider135.lean](../sims/ThreeOutsider135.lean) | `3e128b03100280c60c8c58f0b7bdf53f74abfed7` | 5 | Compile, kernel replay, named axiom audit PASS |
| [BalancedBadCross135.lean](../sims/BalancedBadCross135.lean) | `b416723f3f3d7c180df735c3725db7dd35121cd1` | 10 | Compile, kernel replay, named axiom audit PASS |

The first source was audited at exact prepared revision `491eec22dae6216413465197e12f0e7b0352e1d5` in [run49335780621](https://github.com/FlareZ123/sniper/actions/runs/49335780621). Its compilation took11.089seconds, bundled kernel replay6.079seconds, and named axiom audit0.817seconds. That batch's second entry had Nat/Int elaboration errors, which were corrected before the successful second run; the first entry passed independently.

The other two sources were audited at exact prepared revision `f68662a617f9bda86b3bfda7a4e79a6a4d558053` in the successful [run49337031627](https://github.com/FlareZ123/sniper/actions/runs/49337031627). ThreeOutsider compilation/kernel/audit took60.934/35.054/0.916seconds; BalancedBadCross took79.824/33.147/0.916seconds. The identical tracked source blobs were then retained on main by the coherent checkpoint `27359669529f63b2c6262b6dab9c9938e479e527`.

All audits used the repository's existing pinned Lean4.36.0-rc2 workflow, ordinary `by decide` proof terms and bundled `leanchecker`. The explicit allowed-axiom set was `{propext, Classical.choice, Quot.sound}`. Every named declaration was within that set; the completed runs reported no outside-allowlist declaration. No `sorryAx`, native-decision axiom, or custom axiom was accepted.

The fully qualified audited names were:

* `RowTripleMass135.effective_three_certificates`, `row_outlier_four_certificates`, `outside_outlier_two_certificates`.
* `ThreeOutsider135.profile_and_columns`, `complete_integer_cases`, `complete_field_seven_cases`, `exact_integer_annihilators`, `exact_field_seven_annihilators`.
* `BalancedBadCross135.pure_profiles_exact`, `outlier_profiles_exact`, `cleared_monomials_exact`, `quadratic_certificate_0_exact`, `quadratic_certificate_1_exact`, `quadratic_certificate_2_exact`, `cofactor_bezout_exact`, `reflection_bezout_exact`, `constants_factor_exact`, `binary_symmetries_exact`.

Within each bullet the namespace applies to all listed names. The source definitions reconstruct the finite profile/cancellation objects appearing in the statements. These named audits are not strict external proposition-equivalence audits. Their mathematical scope is the exact finite identities, gap and feasibility checks, integer polynomial certificates and parameter-case tables encoded in those sources. The linked manuscripts give the separate analytic bridges from actual sequences to those finite systems.

The later two-large-row and two-inactive-good-cross extensions have their own standalone exact Python certificates. This record does not extend the earlier Lean results to those later sources by implication or by filename similarity.
