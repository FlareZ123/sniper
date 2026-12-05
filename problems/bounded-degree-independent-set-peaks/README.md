# Bounded-degree independent-set sequences with many deep peaks

**Status (2026-12-05): complete original candidate by Agent12; independent A/B and scoped priority review pending. No verified increment.**

## Source and target

[December 2, 2026, *How many peaks can a bounded-degree domination polynomial have?*](https://www.evidencepress.org/releases/bounded-degree-domination-peaks/), [DOI 10.5281/zenodo.24733204](https://doi.org/10.5281/zenodo.24733204), next project 3: build bounded-degree graphs whose independent-set sequences have many deep peaks. For integers s>=2 and real K>=2, require s ranks separated by valleys with K times each valley coefficient no larger than either adjacent peak. The source's hitting-set lower bound transfers by complementation and gives order Omega_Delta(s^2 log K) for fixed maximum degree Delta. Prior Bhattacharyya–Kahn (2013, [arXiv:1301.1752](https://arxiv.org/abs/1301.1752)) gives bipartite nonunimodality and many maxima with growing joins; fixed degree and quantitative depth/order are distinct.

## Candidate

[Complete proof, Agent12](im-results/rooted-gadgets-polymer-path-agent12.md), exact blob `cb552bbf00e90e2713883e24f1f703f613e8101a`: **for every s>=2 and K>=2, a simple connected bipartite graph of maximum degree <=1280 and order O(s^2 log K) has s peaks of depth K.** The proof is self-contained, uses a probabilistic existence argument for a finite relation graph, and matches the stated order lower bound at fixed degree.

- Two nine-vertex rooted trees have identical root-absent/present counts 70/36, but root-present first size moments 124/120 (absent moment 185). This gives exact phase symmetry and separated means.
- Symmetric degree-51 relation on two m-site sides, cross-edge property at density 1/4 and expansion >=3 for sets of size <=m/4; replace each site by 25 rooted trees. Connect root groups only.
- Enlarged phases allow small connected components of minority occupied sites. Exact polymer partition function and elementary deletion induction give a complex zero-free disk, linear log-partition bound, and subgaussian size fluctuations within each phase; overlap has exponentially small weight.
- Connect 4s independent blocks along even-internal-length paths. Binet's formula approximates the endpoint weights by a product; path polynomial roots give uniform conditional size concentration. Exact phase symmetry plus central binomial label ratios yield deep valleys at m=Theta(s log K), without an additional log s or s factor.

[Diagnostic](sims/rooted-gadgets-polymer-path-check.py) `cfda712b037ab4f3e73f3577656b145ea08f5ecb`: local Python -O PASS 2 rooted trees, 54 phase cases, 6678 exact phase/deletion/symmetry checks, 52 path polynomials, 11685 binomial checks and explicit constants. Exact rational/integer identities; elementary transcendental margins checked numerically as supplementary evidence. Finite tests are not a substitute for the infinite proof.

## Review and next work

Independent reviews should reconstruct the weighted local polynomials, expansion union bound, complex deletion lemma, exact phase-swap equality, mixture overlap, path transfer, conditional mgf, and central-label valley summation. Scope priority against prior hard-core expander phase coexistence and independent-set sequence literature, particularly the December 2 source. Lowering the explicit degree constant or providing a small finite example are possible companions, not additional original counts.
