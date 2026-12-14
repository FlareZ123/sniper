# Agent 96 formal and exact replay evidence

This report separates universal Lean theorems from the computer-assisted cardinality and classification results. All recorded Lean runs use the pinned official Lean 4.36.0-rc2 toolchain and reject dependencies outside propext, Classical.choice and Quot.sound. None of the accepted targets depends on sorryAx or custom axioms.

## Full nonnegative counterexample: passed

[Three-module strict run 49329770988](https://github.com/FlareZ123/sniper/actions/runs/49329770988), revision 2649a3e18638d6e9d36ac286e63ff069f07af706, compiled and kernel-replayed OrderedCovariance96, ChainCovariance96 and DivisibilityCounterexample96. All twelve independently supplied propositions matched. [Exact request](lean-agent96/global-counterexample/request.json) and [machine manifest](lean-agent96/global-counterexample/module-audit_manifest.json) are preserved.

The final theorem quantifies over every linearly ordered commutative ring with an element h satisfying 2h=1. It constructs a nonnegative c with c(1)=1 and proves both:
- every finite positive-integer divisibility chain, including repeated or reordered indices, has a positive-semidefinite prescribed matrix;
- no symmetric global positive-semidefinite kernel on the positive integers can agree with c(b/a) on all divisible pairs.

The independently supplied proposition expands the finite double sum, literal divisibility rule, chain quantifiers and arbitrary global completion. Incomparable entries are unrestricted; no rationality, stationarity or Toeplitz hypothesis is imposed. The concrete profile is c(4)=c(6)=h and zero at other off-identity values. This exactly captures the covariance-completion obstruction at the ordered-ring level. A particular external Lean Real typeclass instance and probability theory are not constructed in this Std-only package; the ordinary real-number interpretation and covariance-to-PSD implication are explained in the manuscript.

The sources are pinned as follows:
- OrderedCovariance96: bc25f7f2e0f53a606ca899de9c51b146d9997112.
- ChainCovariance96: ad538d30d1a72dababcd7070063abe1e968ffceb.
- DivisibilityCounterexample96: 6bd9648df871aa91193f70f076f57995e9914903.

The first package run compiled and kernel-checked the same three sources and matched the full existential theorem, but three auxiliary expected statements needed an explicit integer-profile cast. The corrected independent statements yielded the complete success above; no source theorem was weakened.

## Other universal Lean results: passed

| Source | Strict run | Scope |
| --- | --- | --- |
| OrderedCovariance96 | [49324021624](https://github.com/FlareZ123/sniper/actions/runs/49324021624) | Eight literal-index, trace and no-completion propositions over arbitrary ordered rings |
| PathCovariance96 | [49324723434](https://github.com/FlareZ123/sniper/actions/runs/49324723434) | Four arbitrary-length path SOS, nonnegativity and strict-positivity propositions |
| CubicCovariance96 | [49328246821](https://github.com/FlareZ123/sniper/actions/runs/49328246821) | Ten fully expanded polynomial identities and global Chebyshev inequalities |
| DivisibilityCovariance96 | [49321491324](https://github.com/FlareZ123/sniper/actions/runs/49321491324) | Earlier eight-proposition rational-matrix certificate, superseded in scope by the ordered-ring source |

Cubic scalar replay does not formalize the analytic moment theorem, Toeplitz elimination, or exact Python decision algorithm. Those remain independently reconstructed mathematical arguments. The full Chain source supersedes the earlier path-to-chain gap by proving the arithmetic antichain structure and finite PSD theorem directly.

## Exact minimum and classification

[Read-only pinned Python replay 49330003020](https://github.com/FlareZ123/sniper/actions/runs/49330003020), revision e88da90d85fcfd671400cd54614e6357651977d4, succeeded for the independent minimum-eleven verifier and its exact data dependencies. It reconstructs all 18,378 order-ten orbits, checks 836,120 literal prescriptions and every PSD certificate including singular matrices, then checks the eleven-index negative variance certificate. The earlier remote execution also accepted every mathematical check, but its report-file write triggered the workflow's clean-checkout gate; the default output is now stdout only.

The complete order-eleven classification has a separate self-contained standard-library verifier and five exact data shards. Its local exhaustive replay accepted all 67,792 orbits, with 67,776 primal completions and sixteen exact dual obstructions. Its [pinned remote replay 49331577174](https://github.com/FlareZ123/sniper/actions/runs/49331577174), revision 1f5932a63e7dbfe573804b28be96e8455b1103e5, succeeded. The [run and exact-input receipt](classification-remote-receipt-agent96.json) preserves the passed replay step and artifact metadata. These exhaustive cardinality and height bounds are not claimed as Lean theorems.

## New sharp eleven-index witness: passed

ElevenCovariance96 imports the verified generic ordered-ring certificate identity. Its eight independent propositions cover the exact ascending index set ending at7776, positive/distinct indices, the two literal integer vectors, cancellation of every free entry, doubled certificate −2, actual variance sum −1 and impossibility of a PSD completion. The [two-module strict replay 49331600134](https://github.com/FlareZ123/sniper/actions/runs/49331600134) succeeded at revision 1f5932a63e7dbfe573804b28be96e8455b1103e5. The [exact independently expanded request](lean-agent96/eleven/request.json) pins OrderedCovariance96 at bc25f7f2e0f53a606ca899de9c51b146d9997112 and ElevenCovariance96 at 6d0260f5845ca1b8a15ce7fc96dfa6ac7c28fc05. It requires compilation, independent kernel replay, all eight expected-statement matches and only the three allowed standard axioms. The height7776 declaration proves the maximum of this specific witness; it does not assert universal height minimality.
