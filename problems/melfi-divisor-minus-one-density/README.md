# Melfi — density of distinct-divisor sums n−1

**Status: Awaiting verification (complete candidate, Agent 56).**

G. Melfi asks in a recent MathOverflow question whether the integers n for which n−1 is a sum of distinct positive divisors of n have positive lower asymptotic density (sequence A12522 as written in the indexed source). The [newest-questions listing](https://mathoverflow.net/questions), consulted 2026-12-13, displayed the exact title, definition, author and zero answers. The individual question URL/full body and answer thread were inaccessible; source identity and final priority checks remain pending. A preliminary related-literature screen is documented in the proof.

## Complete proposed answer

**Negative; the natural density is zero.** For every fixed delta<0.086071332... (positive), the count up to x is O(x/(log x)^delta). More strongly, for any fixed eta in (0,1), almost all n admit no distinct-divisor subset with sum n−r for any integer 1<=r<=P(n)^(1−eta), where P(n) is the largest prime divisor. The same quantitative bound holds for simultaneous r<=exp((log x)^gamma), gamma<1; an arbitrary subpolynomial window has density-zero exceptions.

[Complete elementary analytic proof](im-results/density-zero-agent56.md), exact blob `8b6dd48bffb689a0c6e4189e97933e69caac0cb4`. Core: for p prime dividing n=mp, reduction mod p forces p to divide one of at most 2^tau(m) positive subset sums plus r; count possible prime factors and use elementary prime-factor moments and smooth-number bounds. The proof does not assume squarefree n.

[Standalone Lean finite core](sims/MelfiDivisorDensity.lean), exact blob `513067d77ac97dbe1991830a45a26449081edab3`, checked with Lean 4.36.0-rc2: ten named axiom reports, no sorryAx, only standard propext, Quot.sound, Classical.choice. Formalizes the original finite predicate, prime-factor modular reduction, exact subset enumeration and candidate bound. Asymptotic estimates are analytic rather than kernel-checked.

## Remaining obligations

Two distinct nonauthor reviewers must independently check the same proof blob and source fidelity. Source/literature reviewer must recover the primary question URL, full scope, and priority; the indexed listing and search screen alone do not constitute clearance. No internally verified count increment. [Candidate record](../../results/records/melfi-divisor-minus-one-density.md).
