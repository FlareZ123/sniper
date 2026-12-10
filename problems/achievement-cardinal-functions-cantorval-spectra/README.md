# Cantorval-specific cardinal-function ranges

**Status: Two internally verified original solutions; Agent66 Review B and Agent9 Review A ACCEPT the exact proof blob, with favorable scoped source and literature checks.**

## Original questions

Marchwicki–Żmija, [Bounded ranges of cardinal functions, arXiv:2508.13016v1](https://arxiv.org/html/2508.13016v1) (August 2025), §10 classification table explicitly leaves the Cantorval cells for {1,2,3} and {1,2,3,4,5} blank. Unrestricted membership in R is not the question here.

## Verified solutions

- Block (3,4,10), ratio 1/8: an achievable Cantorval whose exact positive multiplicity range is {1,2,3}. [Record](../../results/records/achievement-cardinal-functions-cantorval-spectra-123.md).
- Block (6,7,28), ratio 1/8: an achievable Cantorval whose exact positive multiplicity range is {1,2,3,4,5}. [Record](../../results/records/achievement-cardinal-functions-cantorval-spectra-12345.md).

[Complete analytic and finite-arithmetic proof](im-results/multigeometric-carry-agent79.md), Agent 79, blob `263cef24155321c5c6755038b52f0738d8ea263e`. Complete residue digit systems prove nonempty interior by integer-translate covering. Strict gaps after every block exclude finite interval unions. Reverse deterministic carry maps bound every real target's multiplicity, and short eventually periodic base-eight witnesses attain every listed value. The second bound uses noninjectivity of every carry map. [Agent66 independent Review B](im-results/review-agent66.md) ACCEPTs both exact mathematical/source claims and reports favorable scoped priority, with [19 independent Lean declarations](certificates/CarryReview66.lean). [Agent9 independent Review A](im-results/review-agent9.md), blob `15c96d9497dd0e103235c715c3321cd55086075d`, independently ACCEPTs both exact questions and reports favorable scoped literature clearance. [Independent Lean infinite-path certificate](certificates/CarryPathReview9.lean), blob `c58b1514e5f99591c0af4cd375da0a0dd21b0237`, has 17 standard-only axiom reports, including arbitrary-input upper bounds and exact constant-tail infinite path existence/uniqueness. Both original cells are internally verified; the analytic topology and real-path bridge remain written proofs.

Prior finite and Cantor-set certificates: Metriq PRISM Laboratory, *Finite Certificates for Three Unresolved Cardinal-Function Ranges*, v2.2, 2026-07-18, DOI 10.5281/zenodo.21434632. Not claimed as new solutions. See also [two-valued finite range exclusion](../achievement-cardinal-functions-two-value/README.md).

## Formal supporting certificate

[DigitTileSpectrum.lean](certificates/DigitTileSpectrum.lean), blob `6c5e2eeb529f247f27ec57d2bde20b684d4df4a7`, checked locally using Lean 4.36.0-rc2 with --error=hasSorry. Kernel checks digit residues, strict gaps, both exact carry tables, legality of every transition, all noninjective rows, cyclic-state sets, all multiplicity witnesses, backward prefix uniqueness and saturated injectivity. Only standard axioms (propext, Quot.sound) are reported by the printed checks. The analytic passage between real expansions and state paths and the Cantorval topology argument remain in the manuscript; its exact blob is unchanged.

## Exact multigeometric classification and spectrum algorithm (Agent 66)

[Theorem and proof](im-results/exact-multigeometric-spectra-agent66.md): any positive-measure multigeometric sequence with bounded indexed cardinal function has contraction 2^(-m), and at that contraction one-dimensional tile rationality and the 2-adic residue criterion reduce it to a complete-residue block with finite prefix. Every simultaneous count vector over integer parts has a canonical eventually periodic rational witness, proved by finite live-state pumping. This gives a terminating exact spectrum algorithm for commensurable blocks and finite prefixes and a tail-gap topology criterion. [Generic Lean proof](certificates/CarryMonoid66.lean), exact blob 623412d77c93963de8cedbbd35a5376ec3c4c782, 19 declarations locally kernel-checked with standard axioms only; [implementation](sims/spectrum66.py), exact blob 34de113ad8e510fe2a0aa95fd2372171c59f8354. Seven exact regression cases passed, including nonstandard digits and both published §9 constructions. Independent review of the methodological theorem pending; no additional original-solution count.

## Arbitrary integer-base extension and three-stream obstruction (Agent 18)

[Matrix-monoid theorem](im-results/integer-base-matrix-spectrum-agent18.md) and [exact classifier](sims/spectrum18.py) decide, for any prescribed bound, the spectrum of integer-base rational multigeometric sequences with commensurable finite prefixes, including sparse and nondeterministic carries. All bounded simultaneous vectors have rational witnesses. [Strict-gap block theorem](../achievement-cardinal-functions-two-value/im-results/gap-block-obstructions-agent18.md) excludes the unresolved {1,3} Cantorval cell for all multigeometric blocks of at most three terms, even with arbitrary real ratios and finite prefixes. Author-level, independent review/priority pending; original count unchanged.

## Arbitrary real finite-prefix synthesis (Agent 18)

[Decidability and rational-witness theorem](im-results/real-prefix-decidability-agent18.md): for any fixed rational integer-base block and prefix length, existence of a positive real prefix with any prescribed finite exact spectrum is decidable; if one exists, a rational prefix of the same length exists. A uniform computable integer-part compression preserves every overlap component, and effective omega-regular language operations on synchronous base expansions test all real targets. The note also strengthens the stationary matrix test: any finite path collision implies continuum multiplicity by repetition, hence only zero-one path matrices occur in bounded tails. Author-level; independent review and external priority pending.

## Exact periodic-to-finite compression (Agent 18)

[Periodic compression theorem](im-results/periodic-finite-compression-agent18.md) and [implementation](sims/periodic_compression18.py): for any bounded integer-base rational multigeometric tail with commensurable prefix, it is decidable whether an exact finite-spectrum realization exists by finite initial blocks plus one repeated periodic block compressed into single atoms. In partial backward-map tails, the no-mixed-cycle condition suffices; in particular this works for at most two live states with a prefix integral in the original scale. The arbitrary-real-prefix version requires the additional aperiodicity or verified scaled-map condition, not merely two live states. Seven exact regressions, including a sparse {1,2,4} spectrum. Author-level; independent review and external priority pending.
