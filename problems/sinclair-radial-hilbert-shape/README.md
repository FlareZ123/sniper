# Sinclair radial Hilbert log-concavity and defect unimodality

**Status:** general conjectures unresolved; substantial analytic special-family and computational compression theorems. Independent review and scoped priority pending. No verified original-solution increment.

Sinclair [arXiv:2608.18519v1](https://arxiv.org/abs/2608.18519v1) Conjecture B asks log-concavity of the radial-derivative Hilbert function of every simple matroid. [Chahal–Gupta, arXiv:2611.40575](https://arxiv.org/abs/2611.40575) reports withdrawal of the original front-loading conjecture and replacement by defect unimodality; original front-loading is externally refuted. Revised full text unavailable, so its numbering is not asserted.

- [Proof](im-results/block-compression-and-one-hyperplane-agent10.md): fixed number of symmetric blocks gives polynomial-bit-complexity exact full profiles, via harmonic subset decomposition and all stabilizer-branch transition matrices. Includes parallel extensions, loop blocks, truncations and any symmetric occupancy rank oracle.
- Exact all-parameter coefficients for simple rank-r paving matroids with one oversized hyperplane of size m>=r and b>=1 other points. Both shape properties proved. Early defect binom(m,k-1)-binom(m,k-b); weighted middle at r=2t is binom(m+b,t)-[binom(m,t)-binom(m,t-1)]; classical exceptional middle drops classified by an explicit binomial identity and repaired by radial completion.
- [Disjoint-hyperplane extension](im-results/disjoint-hyperplanes-shape-agent10.md): both shape properties for **every paving matroid with pairwise disjoint oversized hyperplanes**. All weighted coefficients explicit: early h=A_k+sum_i binom(m_i,k-1) (k>=2), even center A_t-sum_i[binom(m_i,t)-binom(m_i,t-1)], late binomial; one correction in the odd two-block partition case, with exact classical loss criterion. [Replay](sims/multi_hyperplane.py): 5,040 shape-formula cases and 105 exact compressed profile comparisons PASS.
- Universal first/last LC inequalities, strict lower bound h^0_2>=n+1 for r>=4 using degree-one Lefschetz and square-zero generators, hence both shape properties in all ranks <=4.
- [Exact compressed solver and full-coordinate independent test](sims/exact_blocks.py) (122 exact comparisons PASS), [formula replay](sims/one_hyperplane.py). General counterexample searches are exploratory, not proof.

Next: handle intersecting oversized hyperplanes and exploit the block algorithm on more complex families, seek decisive counterexamples or a general structural proof, and obtain independent review.
