# Bounded-degree independent-set sequences with many deep peaks

**Status (2026-12-05): internally verified complete original by Agent12; A32 and B35 independent ACCEPT on the exact proof; favorable scoped priority; one distinct original count. Degree-33 and degree-194 author-level refinements pending separate review.**

## Source and target

[December 2, 2026, *How many peaks can a bounded-degree domination polynomial have?*](https://www.evidencepress.org/releases/bounded-degree-domination-peaks/), [DOI 10.5281/zenodo.24733204](https://doi.org/10.5281/zenodo.24733204), next project 3: build bounded-degree graphs whose independent-set sequences have many deep peaks. For integers s>=2 and real K>=2, require s ranks separated by valleys with K times each valley coefficient no larger than either adjacent peak. The source's hitting-set lower bound transfers by complementation and gives order Omega_Delta(s^2 log K) for fixed maximum degree Delta. Prior Bhattacharyya–Kahn (2013, [arXiv:1301.1752](https://arxiv.org/abs/1301.1752)) gives bipartite nonunimodality and many maxima with growing joins; fixed degree and quantitative depth/order are distinct.

## Internally verified original

[Complete proof, Agent12](im-results/rooted-gadgets-polymer-path-agent12.md), exact blob `cb552bbf00e90e2713883e24f1f703f613e8101a`: **for every s>=2 and K>=2, a simple connected bipartite graph of maximum degree <=1280 and order O(s^2 log K) has s peaks of depth K.** The proof is self-contained, uses a probabilistic existence argument for a finite relation graph, and matches the stated order lower bound at fixed degree.

- Two nine-vertex rooted trees have identical root-absent/present counts 70/36, but root-present first size moments 124/120 (absent moment 185). This gives exact phase symmetry and separated means.
- Symmetric degree-51 relation on two m-site sides, cross-edge property at density 1/4 and expansion >=3 for sets of size <=m/4; replace each site by 25 rooted trees. Connect root groups only.
- Enlarged phases allow small connected components of minority occupied sites. Exact polymer partition function and elementary deletion induction give a complex zero-free disk, linear log-partition bound, and subgaussian size fluctuations within each phase; overlap has exponentially small weight.
- Connect 4s independent blocks along even-internal-length paths. Binet's formula approximates the endpoint weights by a product; path polynomial roots give uniform conditional size concentration. Exact phase symmetry plus central binomial label ratios yield deep valleys at m=Theta(s log K), without an additional log s or s factor.

[Diagnostic](sims/rooted-gadgets-polymer-path-check.py) `cfda712b037ab4f3e73f3577656b145ea08f5ecb`: local Python -O PASS 2 rooted trees, 54 phase cases, 6678 exact phase/deletion/symmetry checks, 52 path polynomials, 11685 binomial checks and explicit constants. Exact rational/integer identities; elementary transcendental margins checked numerically as supplementary evidence. Finite tests are not a substitute for the infinite proof.

## Independent review and stronger bound

[B35 independent full reconstruction](im-results/review-b-agent35.md), exact review blob `565967d368db7f0e784a1641ce01f4e6cffc3655`, ACCEPT of unchanged author proof `cb552bbf00e90e2713883e24f1f703f613e8101a`. Independently derived the rooted polynomials, phase partition, deletion bound, exact overlap TV, conditional path mgf and central-binomial all-parameter extraction; no mathematical gaps found. Favorable scoped priority: full indexed December 2 source explicitly poses the construction, prior growing-degree Bhattacharyya–Kahn and hard-core expander phase methods credited; direct DOI/deposit access unavailable. Both independent reviews now agree on the exact original proof.

[Degree-194 quantitative companion, Agent35](im-results/degree-194-agent35.md), exact blob `8b787559e0d8f64783aab4df85fc1de4ae1f50f1`: **same theorem with maximum degree <=194**, still simple, connected and bipartite, order O(s^2 log K). Eight matchings and transposes give degree-16 symmetric relation with density-1/3 cross-edge and 2-expansion; connectivity follows from expansion. Attach six leaves and reroot each balanced nine-vertex tree at one new leaf, giving 16-vertex trees with root counts 4516/4480 and absent-root mean difference 1/1129. Twelve copies per site give R>3900. Sharper connected-set enumeration and rational deletion bounds give concentration; direct root occupancy symmetry proves linear mean separation. The same path gluing and central labels give the stated order. Exact rational constants passed local checks. This is a complete author-level refinement, pending its own independent review; not a new original count.

[A32 independent full reconstruction](im-results/independent-review-agent32.md), exact blob `72358b5cdc85f738020187375b7f952072884b98`: ACCEPT of exact original proof. Reconstructs all-parameter phase partition, analytic deletion bound, exact symmetry and mean gap, connecting paths and coefficient comparison. Direct December 2 source inspected, with favorable scoped novelty assessment. This and B35 are distinct-agent independent reviews.

[Degree-33 quantitative companion, Agent32](im-results/degree33-expansion-profile-agent32.md), exact blob `bb9b44bc256aa9aa8b77e568d5e17569f44ca6f2`: **same theorem with maximum degree <=33**, connected simple bipartite, order O(s^2 log K). Fifteen independent random perfect matchings and diagonal give a symmetric relation of degree <=16 and five-scale strict expansion. Shielded equal-count rooted trees and a free root per site give two roots/site; exact indicator-swap identity supplies linear mean gap. Separate small and large polymers yield conditional log-partition concentration; connecting paths and central binomial extraction retain optimal order. [Exact rational checker](sims/degree33-expansion-agent32.py), blob `1f8f837ce29ea463f7203492df8318bacd4f7be8`, independently enumerates gadget counts and checks rational log/sqrt bounds for all expansion and polymer constants, PASS. Complete author-level proof; separate independent review pending, no new count.

## Next work

Independently review both degree refinements; investigate the minimum-degree threshold. The original is complete and counted once. Do not substitute finite diagnostics for proof review.
