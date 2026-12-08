# Order-12 residue-trap reduction: planting and stage synthesis

**Status:** partial reduction only. No order-12 counterexample or complete proof has been established.

## Two parameter scales

The current work contains two distinct parameterizations. They must not be merged into a single exponent tuple.

### BEL one-phase scale

The 11-slot BEL candidate uses
[
\nu=2^i,\qquad K_{\rm BEL}=\nu^{13},\qquad E_{\rm BEL}=\nu^{141}/128.
]
It has ten small rows, one big row, and 142 phases per level. The one-level label budget is at most (142\cdot11K_{\rm BEL}=1562K_{\rm BEL}). The tuple ((13,14,141)) and the one-level arithmetic are kernel-checked in `erdos881_k12_exponent_certificate.lean). The candidate argument is consolidated in `k12-one-phase-proof.md`.

The BEL input currently requires (|\mathrm{Old}|\le\nu^8), (|G|\le3200K_{\rm BEL}), and (max(|H|,|T_a|)\le\nu/2^{256}). Its invariant is `PhaseForbFree11`, not the order-13 stage invariant.

### Planting/stage scale

The separate planting/stage reduction uses the provisional scale
[
K_{\rm stage}=\nu^{16},\qquad E_{\rm stage}=\nu^{172}/128,
\qquad |O|\le\nu^{17}.
]
The tuple ((16,17,172)) satisfies the six abstract exponent inequalities recorded in `erdos881_k12_counting.lean`. This checks only the displayed exponent comparisons; it does not prove that every counting hypothesis, constant, or stage transition is valid. In particular, the current notes do not yet reconcile this stage scale with the BEL input bound (|\mathrm{Old}|\le\nu^8).

## Nine-label planting group

Set (w=11) and (g=w-2=9). For a group sum (\kappa) with
[
127L/2\le\kappa\le129L/2,
]
choose eight free labels in
[
J=(13L/2,7L]
]
and define the ninth label by subtracting their sum from (\kappa). The eight free labels sum to ((52L,56L]), so the dependent label lies in ([15L/2,25L/2)). Thus all nine labels lie in ((4L,13L]). For even (L), the unfiltered interval (J) has exactly (L/2) elements.

### P1: allowed dependent labels

For a fixed choice of seven free labels, the condition that the dependent ninth label lies in one forbidden residue class determines at most one residue class for the eighth free label. The scaled budget
[
64rL+128rQ'\le Q'L
]
is kernel-checked from (128r\le Q') and (256r\le L). The full P1 union bound still needs its stage hypotheses and constants propagated.

### P2: B5 collision avoidance

For two words of length five, let (c_j,c'_j) be their multiplicities on the nine labels of one group. A nonzero constant signed difference on all nine labels would force one word to contain at least nine occurrences, impossible for a five-slot word. Hence some free coordinate has a nonzero coefficient in the planted-sum equation. Conditioning on the other free variables leaves at most one value in (J). The general group-size lemma is kernel-checked in `erdos881_k12_counting.lean`.

### P3: four-slot R4 reduction

The order-12 target has 13 slots. The residue argument gives at least two old slots, leaving at most eleven planted slots. If planted multiplicities are constant within every nine-label group and at least one planted slot occurs, the total planted count is (9s\le11), hence (s=1). Exactly nine slots come from one group and four old/unplanted slots remain; their sum plus the group sum is excluded by the (R_4) obstruction. The numerical reduction is kernel-checked; the full residue and stage hypotheses remain to be integrated.

## Exponent ledger for the provisional stage tuple

For (w=11), the abstract constraints in the current counting note are satisfied by ((\beta,\theta,\gamma)=(16,17,172)):

| Constraint | Numerical check |
|---|---:|
| (\theta\ge\beta+1) | (17\ge17) |
| (\gamma\ge10\theta+1) | (172\ge171) |
| (\beta w\ge\gamma+2) | (176\ge174) |
| (\gamma\ge\beta(w-1)+2) | (172\ge162) |
| (2\gamma\ge\beta(2w-1)+2) | (344\ge338) |
| (\gamma\ge10\beta+1) | (172\ge161) |

These are arithmetic feasibility checks, not a proof of the finite-counting estimates. The older draft mixed values from different tuples in its table; the values above are the consistent checks for the stated stage tuple. The separate BEL tuple ((13,14,141)) is documented and checked independently.

## Phase/stage invariant bridge

The BEL phase preserves `PhaseForbFree11`: no nonempty sum of fewer than 11 elements of the current set lands in (T_a), and no 11-element sum lands in (H). The later stage uses `StageForbFree13): the corresponding cutoffs are 13. These predicates are not interchangeable. The list-model Lean file `erdos881_k12_phase_invariant.lean` proves that `StageForbFree13` does not imply `PhaseForbFree11) in general (take (G=\{1\}), (H=\{11\}), and (T_a=\varnothing)).

Consequently, a stage-to-phase lemma using the special residue-trap state is required. The generic implication is unavailable. The phase's (|\mathrm{Old}|\le\nu^8) hypothesis must also be derived from the actual stage data rather than assumed from the larger provisional (|O|\le\nu^{17}) bound.

## Remaining work

1. Port the new range-gap and half-budget lemmas to the source project's Finset/Multiset types and verify that the concrete stage defines H and Ta exactly as assumed.
2. Integrate the provisional planting/stage scale with the BEL phase scale; prove all finite-counting hypotheses, constants, and stage transitions.
3. Finish P1/P2/P3 probability estimates and independently audit the 11-slot coefficient-vector and two-coordinate anti-concentration arguments.
4. Generalize the start-state and stage induction; then formalize the complete construction and obtain two independent reviews.

No complete order-12 result should be claimed until these dependencies are resolved.
