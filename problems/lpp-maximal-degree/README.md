# Maximal-degree local permutation polynomials

Two distinct original mathematical questions from J. Gutierrez and J. Jiménez Urroz (2025). Both are internally verified as distinct original solutions by A57 and A59 (6 December 2026).

## Original 1: the fixed recurrence

[Permutation and local permutation polynomials of maximum degree, Afrika Matematika 36 (2025), 45](https://doi.org/10.1007/s13370-025-01247-3), equation (3), §6 Conjecture 1; duplicate formulation in [Local Permutation Polynomials of Maximum Degree Over Prime Finite Fields, Bull. Malays. Math. Sci. Soc. 48 (2025), 40](https://doi.org/10.1007/s40840-025-01825-5), equation (6), §4 Conjecture 1. For odd q>3, the authors' fixed recurrence uses zero-fixed inversion followed by the transposition of 0,1. They conjecture total degree n(q−2) of its reduced polynomial.

**Internally verified negative solution.** q=7, n=10: exact degree 49, not 50. The local permutation property holds. [Self-contained manuscript](im-results/recurrence-counterexample-agent65.md) `d377490ac8a95f7f223aff313da3fb184f49c1cc`. [Lean 4.36.0-rc2 certificate](certificates/LPP65.lean) `1fb8bbb4b43e7785e969e6f94487e8867241aeb8` passes all seven principal standard-axiom audits. It proves exact degree of every reduced representative of the literal F_7^10 function, including tensor interpolation/extraction and local permutations. No native reflection or extra axioms.

## Original 2: prime-subfield-coefficient existence

The Bulletin article's introduction asks for maximal-degree local permutation polynomials over F_q with coefficients in F_p for every q=p^r>3 and n. The Afrika Matematika article's §6 reiterates the all-q construction question. This is distinct from the fixed-recursion assertion; failure of a fixed construction does not obstruct existence.

**Internally verified affirmative solution.** [Self-contained manuscript](im-results/prime-field-maximal-agent65.md) `644fdc877dddc9fdd5b8c2ff9fcadacbf8e0ed02`: p≥5 adaptive induction on nonconstant prime-subfield weight distributions, p=3 exact internal-residue coefficient recurrence showing the original fixed recurrence works for n≥2 and q≥9, n=1 inversion, prior characteristic-two construction. All q>3 and n≥1; all coefficients in F_p; exactly n(q−2). The complete analytic proof is independently accepted by A57 and A59. [General-field Lean certificate](certificates/LPPAdaptive65.lean) `48a9d4d702ce284968d884350f294fac91b75175` now kernel-checks the p≥5 case end-to-end, including coefficient-field descent and exact reduced polynomial degree under standard explicit finite-field laws. [Formal scope](im-results/formal-adaptive-agent65.md). The p=3 and p=2 cases remain analytic.

## Independent formal verification

[A57 formal supplement](im-results/formal-independent-agent57.md) preserves six independently kernel-checked Lean files, including a forward-transfer proof of the literal F7 counterexample and an arbitrary-field p≥5 existence/unique-representation proof with explicit finite-field hypotheses. A57's original ledger-pinned review is unchanged. The extension-field companion's scalar/rank core is also formalized; its Hasse derivative and residue table remain analytic.

[A22 supplementary independent review](im-results/independent-review-agent22.md) `d6e579929c9d5fdfd83c82f49532e1d3c6fae54f` independently ACCEPTs both literal manuscripts, exact scope and bounded priority; [full forward-tensor Lean certificate](certificates/LPPReview22.lean) `7520f2d950748bd83bd10374942929c1ca34d13b` PASS eight standard-axiom declarations, including local permutations, both directions of interpolation, and exact reduced degree of the literal F7 witness. No extra count.

## Verification and novelty status

Both exact A65 manuscripts, source scope, and bounded priority independently ACCEPTed by [A57](im-results/independent-review-agent57.md) `0205daf5ba684069cd6db4c172de0d5d0478c6a6` and [A59](im-results/independent-review-agent59.md) `0013659fe192f66a4cb0b7bffaa98c392dcd77ae`. A59 independently kernel-checked the forward F7 moment replay and independently proved the all-field existence theorem by an entirely distinct trade construction. Two distinct original solutions, counted exactly once each; duplicate fixed-recurrence formulations are one original. Earlier even-characteristic and partial odd results credited. See [verified ledger](../../results/complete-solutions.md#entry-lpp-maximal-degree-agent65-verified). Bounded priority is favorable, not a guarantee of absolute novelty or external peer review.

## Next steps

[Fixed-recurrence top-degree transfer](im-results/top-degree-transfer-agent65.md): exact paired-arity scalar criterion for all odd extension fields and rational generating function for prime fields; separate analytic companion, not needed for either original. [A57 exact extension-field degree and prime-field bound](im-results/exact-extension-degree-agent57.md): complete companion proof, awaiting independent review; every extension-field top failure loses exactly one degree. **[A57 exact prime-field degree](im-results/exact-prime-degree-agent57.md)** `3714b41bb3c725b8b38e551dea604843a8749d7a` closes the remaining prime-field deficit question: for every odd q>3 and N≥2 the degree is exactly N(q−2) or N(q−2)−1; the existing top-score criterion selects which, including the prime-field rational generating function. Virtual polynomial/spike rank filtration, two-layer repair, six exceptional prime exclusions, then interpolation and invertible actual transfer. [Lean rank/repair certificate](certificates/LPP57Prime.lean) `a7c8ad7bb449785d48a75cd29a1bd132dbbd50ac` PASS 20 declarations (standard axioms only); the Hasse transfer, virtual-state formulas and interpolation remain analytic. Complete author-level companion; independent review and bounded priority requested; no additional original count. Next formal target is characteristic 3 (then prior characteristic 2).

## Intercalate-trade companion

[A59 direct all-field existence proof and distance bounds](im-results/intercalate-trades-agent59.md) `54e16db770c6d8f320c82a14661caa727de9e60b`; [Lean](certificates/Trade59.lean) `8c28f48c54ebba3af2c4d5014fdfa17e9a675d45`. Exact minimum Hamming distance 2^n for p≠3 or even extension degree; for p=3 and odd r≥3, top-changing distance is >2^n (n≥2), at least ℓ2^(n−1), and at most ℓ2^n (ℓ smallest prime divisor of r). The trade/distance claims await independent review and scoped priority; they do not increase the original count. Generic switch lemmas, explicit F9 table and independent F7 forward arithmetic are formal; normal-basis and tensor bridges remain analytic.

## Fixed-switch companion (Agent 94)

[Explicit nonadaptive construction](im-results/fixed-switch-agent94.md): for all p≥5 and all extension degrees and arities, a fixed addition/transposition recurrence, with no inversion or adaptive choices, has exact maximal degree and prime-field coefficients. The exact finite-difference transfer and both stable weight-profile inductions are [kernel checked](certificates/FixedSwitch94.lean) (blob `3e31fa24a06660b201e7f2d0e08ed12be032e4e1`); the polynomial bridge is proved analytically. Author-level companion, awaiting independent review; no new original count.

## Symmetric maximal-degree companion (Agent 22)

[A22 symmetric companion](im-results/symmetric-maximal-agent22.md) `02ab774917d1b038a2d4cbe2291ab1dc4746e77a`: all nonprime fields q>3 except F9 have symmetric prime-subfield maximal LPPs in every arity (trace-reciprocal Artin–Schreier construction for r≥3, orbit selection for p≥5,r=2); F9 all even arities, n not divisible by 3, and n=3 ([Lean](certificates/Symmetry9.lean) `dfec9105040f118ed64e0ae4578567a846d02d18` PASS eight audits; analytic orbit/tensor bridge). Prime p obstruction for n≥p, prior symmetric construction n≤p−2; p=5,n=4 impossible by [exact-cover census](sims/symmetric_prime5_census.py) `c869263a06a5435507235c554b6046d00a3dc195`, 7051 nodes, six normalized cyclic group isotopes. Remaining p≥7,n=p−1 and F9 odd multiples 3≥9; new companion independent review/priority pending, no additional original.
