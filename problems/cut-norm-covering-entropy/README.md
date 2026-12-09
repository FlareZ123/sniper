# Cut-norm covering entropy (MO 53542 / cstheory 4622)

**Status:** sharp uniform two-sided logarithmic order, author-level theorem. Original exact integer cardinalities, critical-window polynomial exponent, independent mathematical review and complete priority check remain open. No verified-original count change.

## Source and model

[Aaron Roth, MO 53542 (2011-01-27)](https://mathoverflow.net/questions/53542/epsilon-nets-with-respect-to-the-cut-norm) and [cstheory 4622 (2011-01-28)](https://cstheory.stackexchange.com/questions/4622/epsilon-nets-with-respect-to-the-cut-norm) ask for upper and lower bounds on the smallest closed epsilon-net of the labelled n-by-n unit cube of matrices in the cut norm (maximum absolute sum over a rectangular submatrix). The original permits nonnegative nonproper centers; the crosspost explicitly asks about proper centers too. [Registry status](https://lefttosolve.com/p/mo-53542), accessed 2026-12-09, reports open, unformalized (registry status alone is not proof of novelty).

## Current result

[Uniform entropy theorem and proof](im-results/uniform-entropy-agent104.md), A104, proof blob 11e987941e923b342c998a0145f31658661400eb. Let delta=epsilon/n². The same sharp logarithmic order holds for covers with arbitrary real, nonnegative, or proper centers; all implied constants are absolute and independent of n and delta.

| Radius range | Order of log N |
|---|---|
| 0 < delta <= 1/8, delta sqrt(n) <= 1 | n² log(1+1/(delta sqrt(n))) |
| 0 < delta <= 1/8, delta sqrt(n) >= 1 | n/delta² |
| 1/8 <= delta <= 1/4 | n(1/4-delta)² + log(n+1) |
| 1/4 <= delta < 1/2 | log(2+1/(delta-1/4+n^(-1/2))) |
| delta >= 1/2 | 0 (one center) |

For eta=delta-1/4>=n^(-1/2), delta<1/2, the cardinality itself is Theta(eta^(-1/2)). At the quarter radius the lower bound is Omega(n^(1/4)) and the upper bound polynomial in n. Fine upper: independent stochastic rounding. Coarse upper: fixed-step clipped cut-energy correction. Lower: repeated-column projected l1 volumes, row-binary concentration and mixtures of uniform Hamming slices. Near-quarter upper: biased-sign lower-tail argument for random proper row/column perturbations, using the large marginal deviation forced by a hard cut. All arguments cover arbitrary n>=1.

## Priority and next obligations

The crosspost's 2011 Ito answer has a weaker row-volume lower estimate and max-entry grid upper estimate. [Related MO 56218](https://mathoverflow.net/questions/56218/the-volume-of-the-unit-ball-in-mathbbrm-times-n-with-respect-to-the-cu) and [MO 60062](https://mathoverflow.net/questions/60062/volume-of-the-unit-ball-of-the-banach-space-ell-1n-otimes-epsilon-ell-1n) are linked volume questions. The 2016 Prochno answer to 60062 cites Schütt's prior volume theorem, so the elementary rectangular volume lemma in section 8 of our proof is a supporting recovery, not a distinct solved original. The full labelled covering-entropy profile, particularly the quarter transition, did not appear in the focused source search. Independent literature review is required. Do not equate labelled cut norm with graphon cut distance or claim exact covering integers.

Seek two independent checks of the theorem, sharper critical cardinality, and formal verification of deterministic lemmas.
