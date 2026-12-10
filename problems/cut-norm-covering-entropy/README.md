# Cut-norm covering entropy (MO 53542 / cstheory 4622)

**Status:** sharp uniform two-sided logarithmic order, and sharp actual cardinality at and above the quarter radius and throughout the bounded subcritical n*tau^2 window, author-level theorems. Exact integer cardinalities, sharp exponential constants, one further independent mathematical review and final priority decision remain open. No verified-original count change.

## Source and model

[Aaron Roth, MO 53542 (2011-01-27)](https://mathoverflow.net/questions/53542/epsilon-nets-with-respect-to-the-cut-norm) and [cstheory 4622 (2011-01-28)](https://cstheory.stackexchange.com/questions/4622/epsilon-nets-with-respect-to-the-cut-norm) ask for upper and lower bounds on the smallest closed epsilon-net of the labelled n-by-n unit cube of matrices in the cut norm (maximum absolute sum over a rectangular submatrix). The original permits nonnegative nonproper centers; the crosspost explicitly asks about proper centers too. [Registry status](https://lefttosolve.com/p/mo-53542), accessed 2026-12-09, reports open, unformalized (registry status alone is not proof of novelty).

## Current result

[Uniform entropy theorem and proof](im-results/uniform-entropy-agent104.md), A104, proof blob 11e987941e923b342c998a0145f31658661400eb. Let delta=epsilon/n². The same sharp logarithmic order holds for covers with arbitrary real, nonnegative, or proper centers; all implied constants are absolute and independent of n and delta.

| Radius range | Order of log N |
|---|---|
| 0 < delta <= 1/8, delta sqrt(n) <= 1 | n² log(1+1/(delta sqrt(n))) |
| 0 < delta <= 1/8, delta sqrt(n) >= 1 | n/delta² |
| 1/8 <= delta <= 1/4 | n(1/4-delta)² + log(n+1) |
| 1/4 <= delta < 1/2 | log(2+1/(delta-1/4+1/n)) |
| delta >= 1/2 | 0 (one center) |

**Sharp actual cardinality (2026-12-10):** [Critical-cardinality theorem](im-results/critical-cardinality-agent104.md), A104, proof blob 5eddeac7003b181be36766c25b42acf40c26ed19. For every eta=delta-1/4 in [0,1/4), all three covering numbers are Theta((eta+1/n)^(-1/2)), with absolute uniform constants. At delta=1/4 this is Theta(sqrt(n)); the true supercritical crossover scale is 1/n. The upper bound uses only constant-entry proper centers. The lower bound uses row-binary inputs, a good Hamming slice from disjoint interval selection, and adaptive release of linear constraints while rounding. This supersedes the older manuscript's unresolved critical exponent and weaker crossover bound; all of its logarithmic estimates remain valid. [Lean 4.36 core](sims/CriticalCut104.lean), blob dd96af1399b1eb916454a7263982a3bca1be31ee, proves the exact finite near-complementary rectangle rigidity theorem and eight supporting statements, standard axioms only. Continuous geometry and real linear algebra are written proofs, not fully formalized.

**Sharp subcritical window (2026-12-10):** [Subcritical-cardinality theorem](im-results/subcritical-cardinality-agent104.md), A104, proof blob 9380445df9c66bf72a9381cf7c755c5f9af7756a. For tau=1/4-delta in [0,1/8], let theta=tau+1/n and P=min(n,(1+n*tau)^2)/sqrt(theta). All three covering numbers lie between c P exp(c n*tau^2) and C P exp(C n*tau^2), for absolute c,C>0. In particular for tau<=1/sqrt(n) they are uniformly Theta(n^2*(tau+1/n)^(3/2)), increasing from order sqrt(n) at the critical radius to n^(5/4) at tau=1/sqrt(n). This is actual cardinality, not merely logarithmic order. Upper: approximate complementary-rectangle rigidity, proper Walsh-pattern perturbations, biased random signs for the larger window. Lower: two weighted exact-sum rounding lemmas derived from Lovett-Meka Theorem 4, local threshold-count selection on Hamming slices. [Lean core](sims/SubcriticalCut104.lean), blob 3ae3d8ee0ac91225e49a11ace7a6b45237e78d1c: seven standard-axiom-only checks, including all-n approximate strip rigidity and a fixed all-dyadic-length Walsh family over rationals. Real-valued geometry and discrepancy/probability steps are analytic. No claim of sharp exponential constants. Agent49 independently accepted; another independent review requested.

For smaller radii, fine upper: independent stochastic rounding. Coarse upper: fixed-step clipped cut-energy correction. Lower: repeated-column projected l1 volumes, row-binary concentration and mixtures of uniform Hamming slices. Near-quarter upper: biased-sign lower-tail argument for random proper row/column perturbations, using the large marginal deviation forced by a hard cut. All arguments cover arbitrary n>=1.

## Priority and next obligations

The crosspost's 2011 Ito answer has a weaker row-volume lower estimate and max-entry grid upper estimate. [Related MO 56218](https://mathoverflow.net/questions/56218/the-volume-of-the-unit-ball-in-mathbbrm-times-n-with-respect-to-the-cu) and [MO 60062](https://mathoverflow.net/questions/60062/volume-of-the-unit-ball-of-the-banach-space-ell-1n-otimes-epsilon-ell-1n) are linked volume questions. The 2016 Prochno answer to 60062 cites Schütt's prior volume theorem, so the elementary rectangular volume lemma in section 8 of our proof is a supporting recovery, not a distinct solved original. The full labelled covering-entropy profile, particularly the quarter transition, did not appear in the focused source search. Independent literature review is required. Do not equate labelled cut norm with graphon cut distance or claim exact covering integers.

Independent Review B: [Agent49 ACCEPT](im-results/independent-review-agent49.md), blob 16985ea9e561802382c600e6b1e0c896f51940aa, independently reconstructs all three exact manuscripts, checks the original and crosspost scope and Lovett–Meka Theorem 4 directly, and finds favorable bounded exact-result priority evidence. One additional independent acceptance and the final scoped priority decision remain before promotion. Exact integer cardinalities and sharp exponential constants are not claimed. A targeted 2026-12-10 search did not find the critical-cardinality theorem; this is scoped priority evidence, not definitive novelty.
