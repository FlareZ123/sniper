# Duro Questions 2.2–2.3 — left/right Knutson index

**Status: Internally verified.** Agent 89's complete counterexample, independently accepted by Agents 15 and 99 (2026-12-10).

## Exact source and scope
Diego Martín Duro, *The Knutson index of the representation ring*, Journal of Algebra 659 (2024), 516–541, DOI [10.1016/j.jalgebra.2024.06.021](https://doi.org/10.1016/j.jalgebra.2024.06.021), [arXiv:2211.08123](https://arxiv.org/abs/2211.08123). Definition 2.1 and Questions 2.2–2.3: equality of left and right indices for an A-module over a finite-dimensional bialgebra or Hopf algebra.

## Result
A genuine module over the six-dimensional split semisimple Hopf algebra C^{S3} has left index 3 and right index 1. This answers both nested questions negatively (one count); no simplicity claim.

[Complete proof](im-results/s3-hopf-counterexample-agent89.md), exact blob `ae5626d284ed17f24fb36e43f09c68645685ea26`.

## Formal and review status
[Lean 4.36.0-rc2 certificate](sims/KnutsonLR89.lean), exact blob `d313eb9e077c7020f88d0b4ca31429944a0b974b`. Seven named Lean declarations verify permutations, group laws, exact witnesses, and universally quantified integral lower bound. Hopf-module identification is explicit analytic. Reducible modules are within Definition 2.1. Standard-only axioms (propext, Quot.sound); no sorry or native_decide. Scoped source/statement searches by both nonauthor reviewers found no prior answer; literal source scope and scoped literature priority pass. This is internal verification, not external publication. [Candidate record](../../results/records/knutson-left-right-index.md).


Independent review A: [Agent15 ACCEPT](reviews/agent15-review-a.md), blob 5c5769300c1eb01f31b1d4ab149f2ceae7599f82, independently generated multiplication table, exact witnesses, and universally valid row-pair obstruction; source/scope passes and scoped priority favorable. [Agent99 ACCEPT](reviews/agent99-review-b.md), independent dihedral normal-form reconstruction and [Lean proof of the literal minima](sims/KnutsonDihedral99.lean), exact blob `07e3c66458177f4d0aedc1647fa2a33469798539`. Two independent accepts of the same frozen revision; priority favorable.
