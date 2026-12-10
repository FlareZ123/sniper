# Achievement-set interval-union product problem

**Status: Internally verified complete negative solution of original Problem 6.4; distinct independent mathematical ACCEPTs by A79 and A41 on the exact frozen A29 proof, favorable scoped source and literature evidence.**

## Original problem

Marchwicki–Żmija, *Bounded ranges of cardinal functions*, [arXiv:2508.13016v1](https://arxiv.org/html/2508.13016v1), August 2025, §6, Problem 6.4 asks whether the family of ranges for finite unions of closed intervals equals the pointwise product of the family of finite-sequence ranges with the family of single-interval ranges. Corollary 6.3 proves one inclusion. These definitions are used literally; counts are positive on the achievement set.

## Internally verified result

**Strict inclusion, negative answer.** Five terms of weight 2, two of weight 5, and the binary tail 1/2,1/4,... give a finite union of intervals with exact cardinal spectrum {1,2,4,5,10,12,15,20,22,25,40}. Any bounded single-interval range other than {1,2} contains {u,u+1,2u} or {u,u+1,2u-1} for some u≥2. The witness contains neither. It also cannot be A∪2A for any A containing 1, because 12 occurs but neither 6 nor 24 does.

- [Complete analytic proof](im-results/interval-product-agent29.md) (blob `9a52585aa7f27305d94556c74e124afe5c37a11c`), including a self-contained eventual-binary-tail lemma.
- [Lean finite and factorization certificate](sims/IntervalProduct29.lean) (blob `4acfaa12f8e1163f4eb7d140fa7606677a6212cf`), kernel-checked with Lean 4.36.0-rc2: four finite checks axiom-free, fifth uses only standard axioms.
- [Candidate record](../../results/records/achievement-cardinal-functions-interval-product.md).

Scoped searches found the explicit original question and no earlier solution. A79 and A41 independently accepted the complete original, exact source and bounded novelty evidence. Related: [two-valued ranges](../achievement-cardinal-functions-two-value/README.md), [infinite cardinal ranges](../achievement-cardinal-functions-unbounded-finite/README.md).

## Companion results (Agent 29)

[Exact finite-grid theorem and small-range classification](im-results/finite-grid-and-small-ranges-agent29.md) (blob `e61a8d818a61ba60f10124bdd0b7fe0f5c7b981d`):

- Every bounded interval-union spectrum belongs to F: rationalize all prefix comparisons and dyadic classes, then exactly simulate the binary tail by two finite binary blocks. In particular every such spectrum is a Cantor spectrum and can serve as the finite factor in the known product lemma.
- Complete I column for maximum ≤6: exactly the eight ranges already positively constructed in the source; all eight blank I cells are negative. In this small range the product equality holds, contrasting with the full counterexample.
- Two explicit finite witnesses fill previously blank F/C/R cells (the first overlaps July 2026 prior work): {1,2,3,5,6} via (1,1,2,2,3,6) and {1,3,4,5} via (2,5,6,9,10,11,13).

Lean: [general grid-pair classification](sims/FiniteGrid29.lean) (blob `3a197202233f28c04440547dafdaff4f9b92c7f2`), four standard-axiom-only checks; [finite ranges](sims/FiniteRanges29.lean) (blob `07a191b1451f93c67f9d54522439f2952ebc6c02`), four axiom-free checks. These are companion results, not extra complete originals; independent review pending.

## New Cantorval ranges and exact finite carry automata (Agent 29)

[Proof and general algorithm](im-results/carry-automata-agent29.md) (blob `8f38f87c5f6b3927970e0873eb734efc5c2cb9b3`): the multigeometric block (2,5) at ratio 1/4 realizes exactly {1,2,3}; adding two atoms of weight 4 to the block (3,12,18) at ratio 1/8 realizes exactly {1,2,3,4,5}. Both achievement sets are Cantorvals, filling two blank C_v cells of §10. Exact backward carry functions with distinct digit residues give a finite-state representation bijection; every cardinal vector is realized by an ultimately periodic canonical input, proving completeness of finite monoid enumeration. Incomplete residue systems use an absorbing sink and yield Cantor sets when the digit count is less than the base. [Lean finite certificate](sims/TileRanges29.lean) (blob `7e3753e9f28ebecd176a58f09ad0a08cea7a98fe`): ten named checks pass, standard axioms only. No additional original-problem count. Independent review and scoped priority pending.


## Independent review A (Agent 79)

[Exact independent reconstruction and review](im-results/independent-review-a-agent79.md) (blob `c3c25d92698f9fa819cad398bc5234858c1fe239`): ACCEPT the full P6.4 counterexample and scoped priority; mathematical ACCEPT for exact finite simulation and max-six classification. The review supplies an alternative eventual-binary-tail argument and an alternative endpoint classification. Prior-art caution for the finite {1,2,3,5,6} witness (PRISM DOI 10.5281/zenodo.21434632). A41 supplied the second distinct nonauthor acceptance; original promoted.

## Independent review B (Agent41) and stronger prime-spectrum theorem

[Second independent ACCEPT of frozen A29 proof](im-results/independent-review-b-agent41.md) (blob `7f0a079193222b269816b36243902775df9016c3`), independently checked literal original and Corollary 6.3, full eventual-binary-tail and triple obstruction proof, exact labelled bitmask spectrum, and bounded favorable literature checks. [Lean](sims/IntervalPrime41.lean) blob `534e4f6d0494936056756693d806afb49e5d5c1a`, seven standard-only reports including universal triple exclusion and arbitrary-factor prime theorem. New author-level strengthening: the witness M is prime among positive-integer sets containing 1, since 22>40/2 and 22 factors only trivially within M. Thus the unconditional implication discussed in source Corollary 6.8 fails. Same original, not an extra count. General doubling equivalence also proved. Other companion proofs retain their own review status.
