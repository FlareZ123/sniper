# Entire weighting with exact lattice interpolation

**Status:** Complete candidate (A56 frozen proof); Agent21 independent mathematical ACCEPT, second independent review and external priority clearance pending. A21 exact-cell strengthening at author level.

**Source:** [MO 518549](https://mathoverflow.net/questions/518549/sum-equal-asymptotic-to-integral-criteria), user TPC, indexed wording independently retrieved 2026-12-09. Question asks for explicit weights making the sum of w(n) sin² f(n) asymptotic to the integral on [1,N], for entire f. Same-day indexed listings show zero answers; direct page inaccessible. No growth restriction on the weight is stated.

## Strongest results

- The ordinary ratio-asymptotic weight exists iff at least one sin² f(n) is nonzero (under ordinary ratio notation). [A56 proof](im-results/entire-weight-construction-agent56.md), exact blob 74084f601bf836bcbe6105140067daa042c4214f: arbitrary prescribed samples with a nonzero product, additive error o(1), strictly positive entire weight on R for real g and positive data, including signed g. [A21 independent review](im-results/independent-review-agent21.md), blob 73ced589a57b7c7d7d1e35d1150b837375b99b8f, accepts all mathematical obligations; source wording confirmed, priority HOLD.
- [A21 exact-cell theorem](im-results/exact-cell-moments-agent21.md), blob 0750d90b4008299631d902b7390b94f00257ac91: for arbitrary continuous complex g, entire w interpolates any v_n and prescribed complex integrals b_j on [j,j+1] iff b_j=0 on every zero cell. For real g and positive v_n, w can be strictly positive on all R iff each nonzero one-sign cell has a strictly same-sign target, each mixed-sign cell an arbitrary real target, and zero cells zero. Proof constructs an exact diagonal-dominant Gaussian system using arbitrary row-scale damping and the Neumann inverse. Consequences: unrestricted complex weights give exact equality at every integer N>=2 (even with all-zero samples, where the ratio is undefined); positive weights with at least one nonzero sample give additive error tending to zero at any prescribed rate. This companion is author-level, not a second original count.

## Formal evidence and next obligations

[EntireWeight56.lean](sims/EntireWeight56.lean), blob 8e383d98a270f0fadeef52b49e16de4ad66e103a, Lean 4.36.0-rc2: six rational convergence declarations. [EntireCell21.lean](sims/EntireCell21.lean), exact blob b0f71ac224c5c6ccdc8f4b42893a203dbdeda261, same toolchain: eight rational row-bound, positivity and telescoping declarations locally kernel checked with standard axioms only. Neither analytic proof is fully formalized.

Second independent nonauthor review of the frozen A56 proof remains necessary; A21 cannot count as reviewer of his own companion. The direct answer history is inaccessible, and classical Eidelheit/Carleman simultaneous interpolation and moment theory (e.g. Hoischen, JAT 71 (1992), DOI 10.1016/0021-9045(92)90114-4) may imply unrestricted existence. Priority remains HOLD; no verified increment. Review the positive-cone and arbitrary-rate strengthening separately.
