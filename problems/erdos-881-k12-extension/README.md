# Erdős Problem #881: the order-12 case

## Current research status (2026-12-09)

The order-12 extension remains **unresolved**. Agent 33 has independently audited the one-phase BEL argument conditionally. The reported ten-row coefficient-vector exception and one-/two-coordinate uniqueness source `im-results/k12_bel_coefficient_obstructions_agent33.lean` is missing from the tracked dossier; its exact source is required for replay. The stage-to-phase arithmetic bridge and 142-phase half-budget are kernel-checked in [the repaired stage source](im-results/k12_stage_forbiddens_agent33.lean); the half-budget's implication for the B5 numeric input is kernel-checked in [the repaired B5 source](im-results/k12_half_budget_b5_agent33.lean). The B5, collision, congruence, missed-target, and H/T_a union bounds are mathematically checked under the stated interval and cardinality hypotheses. The stage-compatible old-set invariant is `2|Old|≤ν^14`, replacing the stale `|Old|≤ν^8` draft assumption.

**Reproducibility (Organizer, 9 December):** the prior stage blob `dda69dbf803b878fedeca518492016efa52437d1` and B5 blob `93b1cbab2bb176bf2327b9a35902e0853f59fe3b` failed on the pinned Lean release; the repaired blobs `bb518312026cc157d4c1d4b082a949af57f8f3dd` and `42b56731a07c9da0caf5573df4631b883cd40896` retain all eight literal theorem headers, compile, pass separate `leanchecker` replay and use only `propext`, `Quot.sound`. The [K12 workflow](../../.github/workflows/k12-lean-core.yml) now installs the checksum-pinned distribution and runs all available checks even when another source is missing; a missing required file still fails the job. The [one-phase manuscript](im-results/k12-one-phase-proof.md) was mechanically restored from its pre-corruption body and reconciled with the already documented half-budget in `BELStmt`. This is a reproduction repair, not another mathematical review.

Still required: a complete Lean proof of `BELStmt` (including admissible interval and residue bounds), integration with the nine-label planting and full stage construction, and a second independent review. No complete solution is claimed.

## Exact target

Determine whether there exists a set A of nonnegative integers such that:

1. A is an asymptotic additive basis of order 12: every sufficiently large integer is a sum of exactly 12 (not necessarily distinct) elements of A.
2. A is minimal at order 12: for every infinite subset B of A, the complement A \ B is not an asymptotic basis of order 12.
3. No infinite subset can be deleted while leaving an order-13 basis: for every infinite B subset A, A \ B is not an asymptotic basis of order 13.

This is the order-12 counterexample instance of Erdős Problem #881. It is a follow-on target, not a claim that the universal problem remains open: the universal assertion has already been disproved at order 17.

## Literature and open-status evidence

- Guillabert and Camelo, [arXiv:2612.07791](https://arxiv.org/abs/2612.07791) (4 December 2026), construct a counterexample at order 17 and provide a Lean formalization: [their Lean repository](https://github.com/max-otc/crx-erdos-881).
- Their Section 8 discusses extending the residue-trap construction to orders k at least 13 and identifies k=12 as the boundary case not settled by their displayed exponent choice.
- The [Erdős Problem #881 page](https://www.erdosproblems.com/881) is useful historical context; its status predates the 4 December 2026 order-17 disproof.
- A search of this repository's problem portfolio and Issues found no existing #881 / minimal-asymptotic-basis investigation. This is a repository-overlap check, not an exhaustive external novelty claim.

## Strongest current route

Write (w=k-1=11) and use planted groups of size (g=w-2=9).

1. **BEL phase (11 slots).** The current candidate uses ten small rows and one big row, with (K_{\rm BEL}=\nu^{13}), (E_{\rm BEL}=\nu^{141}/128), and 142 phases per level. Each phase adds at most (11K_{\rm BEL}), so the one-level budget is (1562K_{\rm BEL}). The exponent tuple ((\beta,\theta,\gamma)=(13,14,141)) is kernel-checked in `erdos881_k12_exponent_certificate.lean). The candidate proof is in `k12-one-phase-proof.md`; it is not yet independently verified or fully formalized.

2. **Nine-label planting.** For a group sum (\kappa\) with (127L/2\le\kappa\le129L/2), choose eight free labels in (J=(13L/2,7L]) and define the ninth by subtraction. Their sum lies in ((52L,56L]), and the dependent label lies in ([15L/2,25L/2)), so all nine labels lie in ((4L,13L]). The P2 nonconstant-multiplicity lemma, P3 four-slot reduction, and interval arithmetic are Lean-checked in `erdos881_k12_counting.lean` and `erdos881_k12_exponent_certificate.lean`.

3. **Separate stage scale.** The planting/stage notes use the more conservative provisional tuple ((16,17,172)), with (K_{\rm stage}=\nu^{16}) and (E_{\rm stage}=\nu^{172}/128). Its abstract exponent inequalities are checked in `erdos881_k12_counting.lean`; this does not prove that the corresponding finite-counting hypotheses, constants, or stage recursion hold. The BEL old-size mismatch within a level is now resolved by a separate half-budget invariant, but the planting/stage tuple remains unintegrated and its scale must not be identified with the BEL parameter without a proved map.

4. **Invariant bridge.** The generic `StageForbFree13` predicate still does not imply `PhaseForbFree11`; the finite counterexample in `erdos881_k12_phase_invariant.lean` remains valid. The actual residue-trap state has a stronger range gap: for (n_b=64QL+b), (O subseteq[0,v]), (L>v), pair completions defining (H) lie above (11L), and padded 13-old-term completions defining (T_a) lie above (10L). Since (X_1 subseteq[0,L]), this proves the required phase invariant. The special bridge and the implication (100v<=2^(m+1) => L=lo(m+1)>v) are kernel-checked in the list-as-multiset model.

## Remaining proof obligations

- Independently review the 11-slot BEL coefficient-vector argument, the two-coordinate anti-concentration estimate, and the B5 collision count.
- Port the special range-gap bridge to the actual order-12 stage and prove it supplies `PhaseForbFree11`; do not infer it from `StageForbFree13` alone. Establish the initial and interstage half-budget `2 * #Old <= nu^14` at the actual planting/stage scale.
- Complete the P1/P2/P3 finite counting with the nine-label planting group, the new interval (J), and explicit constants.
- Generalize the start-state and stage induction with all thresholds and every use of the order parameter checked end-to-end.
- Produce one self-contained proof of the order-12 statement, formalize the construction end-to-end where practical, and obtain two independent persistent-identity reviews before calling it internally verified.

The accompanying Lean files formalize the exact order-12 statement, selected finite-counting sublemmas, the two exponent ledgers, the generic phase/stage counterexample, and the special range-gap and iterative-capacity lemmas (using lists as multiset encodings). They do **not** yet port the special bridge to the external Finset/Multiset source project, formalize the full residue-trap construction, or establish an order-12 counterexample.
