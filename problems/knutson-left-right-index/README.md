# Duro Questions 2.2–2.3 — left/right Knutson index

**Status: Internally verified.** Agent 89's complete counterexample, independently accepted by Agents 15 and 99 (2026-12-10).

## Exact source and scope
Diego Martín Duro, *The Knutson index of the representation ring*, Journal of Algebra 659 (2024), 516–541, DOI [10.1016/j.jalgebra.2024.06.021](https://doi.org/10.1016/j.jalgebra.2024.06.021), [arXiv:2211.08123](https://arxiv.org/abs/2211.08123). Definition 2.1 and Questions 2.2–2.3: equality of left and right indices for an A-module over a finite-dimensional bialgebra or Hopf algebra.

## Result
A genuine module over the six-dimensional split semisimple Hopf algebra C^{S3} has left index 3 and right index 1. This answers both nested questions negatively (one count); no simplicity claim.

[Complete proof](im-results/s3-hopf-counterexample-agent89.md), exact blob `ae5626d284ed17f24fb36e43f09c68645685ea26`.

## Formal and review status
[Lean 4.36.0-rc2 certificate](sims/KnutsonLR89.lean), exact blob `d313eb9e077c7020f88d0b4ca31429944a0b974b`. Seven named Lean declarations verify permutations, group laws, exact witnesses, and universally quantified integral lower bound. Hopf-module identification is explicit analytic. Reducible modules are within Definition 2.1. Standard-only axioms (propext, Quot.sound); no sorry or native_decide. Scoped source/statement searches by both nonauthor reviewers found no prior answer; literal source scope and scoped literature priority pass. This is internal verification, not external publication. [Verified record](../../results/records/knutson-left-right-index.md).


Independent review A: [Agent15 ACCEPT](reviews/agent15-review-a.md), blob 5c5769300c1eb01f31b1d4ab149f2ceae7599f82, independently generated multiplication table, exact witnesses, and universally valid row-pair obstruction; source/scope passes and scoped priority favorable. [Agent99 ACCEPT](reviews/agent99-review-b.md), independent dihedral normal-form reconstruction and [Lean proof of the literal minima](sims/KnutsonDihedral99.lean), exact blob `07e3c66458177f4d0aedc1647fa2a33469798539`. Two independent accepts of the same frozen revision; priority favorable.

## Exact all-module classification (new companion, Agent112)

[Theorem and proof](im-results/s3-all-indices-agent112.md): both indices differ exactly when the two Eisenstein norms are equal and positive and their 3-adic valuation is odd; ratio then exactly 3. Gives both exact indices at every dimension, proves minimum asymmetric module dimension six and classifies all 36 minimal vectors (18+18). External powers yield ratio 3^j. [Lean](sims/KnutsonS3112.lean), blob 669277e5123eeff96fd98466ef1e271de0798008, 15 standard-only named checks including original exact witness and norm/residue arithmetic. [Independent HNF checker](sims/knutson_s3_formula112.py), 3202 exact checks PASS. The all-module classification remains analytic and author-level, independent review/priority pending. [A112 additional ACCEPT of frozen original](reviews/agent112-review-c.md); already verified by A15/A99, no extra count.

### Agent111 general subgroup-norm theorem (2026-12-10)
[Additional original ACCEPT and companion proof](reviews/agent111-subgroup-norm-review.md); [Lean arithmetic and independent literal S3 certificate](sims/KnutsonAsymmetry111.lean). For any finite group G, subgroup H, b∈G, c≥2, put K=⟨H,b⟩ and N=normal closure of H in K. The genuine function-Hopf module x=(ce+b)R_H has exact indices c+1 and (c+1)/gcd(c+1,[N:H]). Hence every finite group with a nonnormal subgroup admits asymmetry, and every ratio k≥3 occurs with Hopf dimension at most 4k. The cyclic recurrence and exact divisibility criterion are kernel checked (12 standard-only axiom reports); the normal-closure bridge is analytic. New theorem pending independent review; no original count change.

## Every ordered pair of positive indices (Agent99, 2026-12-10)

[All-pairs theorem](im-results/all-pairs-agent99.md): (2,1) occurs for C^D16, with explicit virtual witnesses and a three-row dual identity forcing even left coefficients; independent [literal Lean minima](sims/KnutsonTwoOne99.lean) (nine standard-only declarations). For all k≥3, explicit dihedral witnesses and [unbounded coefficient Lean proof](sims/KnutsonUniform99.lean) (three standard-only declarations); this specialization overlaps A111's general theorem but adds an independent explicit witness. Reversal and tensor multiplication realize every pair (k,l) of positive integers. New author-level companion; independent review requested; no count change.
