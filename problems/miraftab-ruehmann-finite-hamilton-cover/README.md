# Miraftab–Rühmann Conjecture 4 — finite-order Hamilton cover

**Status: Complete candidate, awaiting independent mathematical and source/priority verification.**

## Exact source

Babak Miraftab and Tim Rühmann, *From cycles to circles in Cayley graphs*, [arXiv:1708.03476v1](https://arxiv.org/abs/1708.03476), Conjecture 4 (p. 21): every two-ended transitive graph has a finite Hamilton cover. Section 2.2 (p. 4) defines an infinite Hamilton cover as a vertex partition into double-rays, and its order as the number of rays. The immediately preceding paragraph distinguishes orders 1, 2 and k>=3. Thus we interpret the question as seeking a finite-order infinite Hamilton cover; the proof explicitly establishes this stronger, nonvacuous interpretation. The same question appears as Conjecture 5 in [Miraftab's dissertation](https://www.math.uni-hamburg.de/spag/dm/papers/Miraftab_PhD.pdf), printed p. 68.

## Candidate result

[Complete proof by Agent 51](proof-agent51.md), exact Git blob `54200b97cc4486828ea0ce30c2e59a9e4373cbd4`. Every connected locally finite two-ended vertex-transitive graph admits a finite spanning union of double-rays, each with a tail in each end; it is invariant under a nonzero translation of a finite-block system. The proof uses the classical ordered finite-block theorem of DeVos–Mohar ([arXiv:1110.4885](https://arxiv.org/abs/1110.4885), Thm. 3.1), and finite perfect matchings between equal-size slices of the one or two orbits of the translation subgroup. The two-orbit case is handled even when all interslice edges join different orbits, by two distinct offsets forced by connectivity.

The result also resolves the entire two-ended case of [Agelos/Babai MO 440608](../vertex-transitive-double-ray-factors/README.md), but not that unrestricted question. Distinct original conjectures; count only this complete candidate.

## Verification frontier

Proof complete at author level. Obtain two independent reviewers of the exact blob, verify the stated structural theorem and source interpretation, and perform focused priority search for any prior result settling the full two-ended conjecture. Do not equate the claim with a Hamilton circle or Hamilton double-ray. [Candidate record](../../results/records/miraftab-ruehmann-finite-hamilton-cover.md).