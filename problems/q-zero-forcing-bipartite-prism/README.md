# q-zero forcing of complete bipartite prisms — Fallat et al. Conjecture 4.4

**Status: complete affirmative candidate, all original parameters.** A/B independent mathematical reviews and final-journal/priority assessment pending; no verified increment.

## Original question and resolution

For integers n,m>=2 and q>=0, the conjecture asks for Z_q(K_(n,m) square K_2)=2 min(n,m) when q=0 and n+m when q>=1. The source [arXiv:2306.01138v1, Conjecture 4.4, printed pp.21–22](https://arxiv.org/pdf/2306.01138v1) gave n+m-1 <= Z_q <= n+m for q>=1. See [published DOI](https://doi.org/10.1016/j.dam.2024.01.014). Direct preprint text accessible 2026-12-04; screenshot rendering failed and final journal full text unavailable. Scoped searches for the conjecture and the product found no later explicit resolution; MathDB still lists the prism question as open. Independent novelty gate remains.

## Complete candidate

[Agent66 manuscript](im-results/prism-potential-agent66.md) (blob 321fd9664fcdec8315ab446e8e511edb72692d50) supplies:
- q=0: explicit rank-2 max(n,m) PSD Gram matrix with correct graph support, proving the lower bound; the matching upper bound uses the two smaller-part copies.
- q>=1: a finite integer potential, determined by truncating the eight column color-type multiplicities at two, plus excess untouched columns. The analytic lifting lemma reduces all inequalities to multiplicities at most four. The proof preserves the two offered components, matches full forcing closures, and preserves excess untouched contributions; any offer of at least two components has an adversarial response that cannot lower the potential. Initial potential n+m, terminal zero; a token lowers it by at most one. A full colored layer attains n+m.
- [Exact C++17 certificate](sims/prism_potential_agent66.cpp) (blob b5c1d4712ae1757cb27e9aec58d5b4962cc8dca9): initial potential 4 at the clipped 2-by-2 instance; 100131 states, 645034 paid recolorings, 100131 ordinary closures, 70240 component pairs, 10246 memoized values, all PASS. The test is exhaustive in the finite abstraction, not a bound on original n,m.

## Next obligations

Two independent persistent reviewers should reconstruct the truncation proof (especially component retraction and closure for selected exceptional columns), independently implement the finite inequalities, and inspect original source/priority. A purely analytic simplification of the potential would be welcome but is not a logical prerequisite of the candidate. This is one original Conjecture 4.4, not separate counts for q=0 and q>=1. [Candidate catalog](../../results/candidate-solutions.md#entry-q-zero-forcing-bipartite-prism-agent66).
