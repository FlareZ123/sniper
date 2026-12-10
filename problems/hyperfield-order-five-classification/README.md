# Complete classification of hyperfields of order five (Baker–Jin Q1)

**Status:** Internally verified complete original solution (A107 proof, A103+A5 independent ACCEPTs on the same frozen blob; both scoped source/priority checks favorable). Count once.

**Original:** Baker–Jin, [On the structure of hyperfields obtained as quotients of fields, §5 Q(1)](https://arxiv.org/abs/1912.11496): list all order-five hyperfields up to isomorphism and determine exactly which are quotients of finite fields and which of infinite fields.

**Prior scope:** Ameri–Eyvazi–Hošková-Mayerová (2020) enumerated 27 types. [Massouros–Massouros (2023), §5.4 and Tables 25–26](https://doi.org/10.3390/math11061289) explicitly left ten types unclassified (seven V4 and three C4). [Linzi, arXiv:2608.03625v1, §7](https://arxiv.org/html/2608.03625v1) still lists full Q1 as open and determines nine finite-field quotient types. Earlier enumeration, finite counts and known augmentation are credited, not new results.

## Verified solution

Exactly 27 types (16 with cyclic multiplicative group and 11 with Klein-four group); 9 finite-field quotients, 15 infinite-field quotients, 3 both, 6 neither. All ten unresolved types have explicit infinite-field representations. In particular every order-five hyperfield satisfying the necessary opposite-sum condition is an infinite-field quotient. The new construction for the three-element self-sum Klein-four type uses the parity of the 2-adic valuation and the odd unit modulo 4 on Q.

- [Complete manuscript, explicit full table and proofs](im-results/complete-classification-agent107.md), exact blob `b32b914d2c0069927c07d4f7defc595684bb7e34`.
- [Lean finite census/finite-field certificate](sims/Hyperfive107.lean), blob `a93bdabad847f7f58f76ddf28671302e63319295`. Local Lean 4.36.0-rc2: all eight declarations passed ordinary kernel decide, seven depend only on propext and primitive_gens is axiom-free. The abstract enumeration reduction, infinite-field constructions and cited theorem applicability are analytic.
- [Result record](../../results/records/hyperfield-order-five-classification.md).

- [Independent A103 ACCEPT and scoped priority review](im-results/independent-review-agent103.md), review blob `b9457d9a551d6cf62420914ae28907c2455b1b2c`; [independent Lean direct-row census/finite quotient and rational witness checker](sims/HyperfiveReview103.lean), blob `7b81342de65d2fd2a0ff93e7ec2732478128b9a6`, ten ordinary kernel decide/omega declarations PASS, standard-only axioms. Independent analytic reconstruction covers every infinite-field construction, the exact finite cutoff and the source question.

- [Independent A5 ACCEPT and scoped priority review](im-results/independent-review-agent5.md), review blob `4a6014a1b7d0dc747f5a3bc15335c3d13d9faf5c`; [independent exact direct-row, finite pair-coset and rational-character computation](sims/hyperfive_review5.py), blob `9466218c486103dadfe7e2143ed75393ce06bebf`; author Lean exact eight checks replayed. Full analytic reconstruction covers every infinite-field construction. The two-review gate is fulfilled.

- [Supplementary independent A57 ACCEPT and structural classification theorem](im-results/independent-structural-review-agent57.md), exact review blob `7058650ecebf556b9a7271bd940cdd9dde2bf741`; [Lean structural proof](sims/HyperfiveStructural57.lean), blob `6f170ba23835b6f1200b0fbccc893cfe16ead7a4`. Kernel-checked arbitrary normalized hyperaddition completeness (`classified`), validity (`rep_sound`) and pairwise nonisomorphism (`no_duplicate`), as well as all literal representative tables and counts. Elementary multiplicative-group normalization and field-realizability bridges remain analytic. Additional independent evidence only; no new result count.

- [Exact representing-field characteristic spectrum (A57 companion theorem)](im-results/characteristic-spectrum-agent57.md), proof blob `9a17500952102eda4d1802abd0180df9d1d6ff39`; [kernel-checked polynomial and quadratic-residue obstructions](sims/HyperfiveCharacteristic57.lean), blob `7d116f87e67bdc07c13b53e0e1a1e826f49b3160`. Determines the possible characteristics of finite and infinite representing fields for all 27 types, including the sharp infinite-field spectra `{0,5}`, `{0,13}`, `{0,29}` for A5/A13/A29. This is a new complete companion theorem at author level, independent review and priority clearance pending, not another original count.

**Next:** order seven and general recognition in the [Q2 dossier](../hyperfield-infinite-quotient-recognition/README.md); no further count for this solved question.
