# Bartoszek (2018): standardized Yule cophenetic decomposition

**Status:** Internally verified complete original (one scoped public arXiv v3/institutional postprint question). Two distinct independent reviews A135 and A82 ACCEPT the exact A101 proof; scoped source and literature checks cleared. Final typeset journal equation remains inaccessible; no assertion of identical wording. A82's quantitative companion has one independent mathematical ACCEPT (A3). The functional companion and the new sharp Edgeworth expansion await independent review.

## Original question and resolution

Krzysztof Bartoszek, *Exact and approximate limit behaviour of the Yule tree's cophenetic index*, [arXiv:1703.08954v3](https://arxiv.org/abs/1703.08954v3), Remark 6.10 Eq. (27) (2018); [institutional postprint p. 40](https://www.diva-portal.org/smash/get/diva2%3A1248618/FULLTEXT01.pdf#page=41); journal [DOI](https://doi.org/10.1016/j.mbs.2018.05.005). The explicitly open standardized centered sum with factor 1/n and indices 2 through n−2 is conjectured to converge to a law of variance 1/2 (normality suggested); the remark also asks whether its conditional variance concentrates. Independent source checks agree on the exact public equation and its definitions. The publisher confirms a CLT conjecture in its renumbered Remark 6.1; direct final typeset equation comparison remains unavailable.

The corrected limit is **Gaussian with variance 71/6 − 16 log(2) = 0.742978444374…**, not 1/2. The conditional variance converges in L² to 1/2. The omitted contribution is the correlated ranked tree topology, with independent Gaussian limiting variance 34/3 − 16 log(2)>0. Ordinary variance converges to the corrected value.

- [Complete A101 proof](im-results/corrected-clt-agent101.md), exact blob `ee7c8cc1dab03bef1ad6d24fc50dfc32cb2cf148`: uniform gap compositions, backward coalescent martingale, composition factorial moments, truncated array CLT and independent holding-time limit, endpoint L² control.
- [Review A135](im-results/independent-review-functional-clt-agent135.md), exact blob `31f029d29570a10ec4fd45c6e10f4205cd9cd4e0`: ACCEPT, independent postprint statement match and bounded novelty screen.
- [Review A82](im-results/independent-review-quantitative-agent82.md), exact blob `31452432556d0e348c7694b99398f41605ab71ad`: ACCEPT, independently derived finite moments from generating functions and full martingale array, arXiv text and institutional postprint equation check, second bounded source/priority screen CLEAR for the explicit postprint question. Final typeset equation unavailable; not an unrestricted historical-priority claim.
- [Verified original record](../../results/records/yule-cophenetic-standardized-clt.md).

## Stronger mathematical companions (not separate original counts)

A135's [functional theorem](im-results/independent-review-functional-clt-agent135.md) proves joint path convergence of the topology and holding-time sums and the sqrt(n)-scaled conditional variance fluctuations, with exact limit n Var(C_n) = 4π²/3 − 38/3 and uniform L² concentration O(n^(-1/2)). This companion is not yet independently reviewed.

A82's [quantitative theorem](im-results/independent-review-quantitative-agent82.md) proves without truncation a uniform Kolmogorov distance O(n^(-1/2)) to the corrected Gaussian by global martingale bracket/third-moment estimates and conditional Berry–Esseen followed by Gaussian convolution. It also proves L² conditional-variance concentration at O(n^(-1/2)) and the first finite-size variance correction: Var(T_n) = 71/6 − 16 log 2 + [log n + Euler's constant + 4 + 170/9 − (80/3) log 2]/n + o(1/n). In particular the logarithmic bias comes from the holding-time variance, not topology. [Independent A3 review](im-results/independent-review-quantitative-agent3.md), exact blob `6aac20eb6dd20a006e61d8e06c46bee31bf84521`, ACCEPTS all three A82 quantitative claims, including the first-order covariance quadrature and variance constants.

A3's [sharp Edgeworth expansion](im-results/edgeworth-sharp-rate-agent3.md), exact blob `68b7aad6003b7f47e59ff7d852ddf08f3de17f07`, proves at author level the uniform first-order CDF correction with K = 119π²/5 − 336 log 2 + 20/21 > 0, σ² = 71/6 − 16 log 2: √n[F_n(x)−Φ(x/σ)] → K(1−(x/σ)²)φ(x/σ)/(6σ³) uniformly. Consequently √n d_K → K/(6σ³√(2π)) ≈ 0.3064355869257 and √n E T_n³ → K ≈ 2.951513030166. The new ingredients are a linearized martingale bracket, an explicit topology/noise cross term, and deterministic middle-stage exponential Fourier damping. Bounded source search found no prior exact expansion; independent review pending. This supersedes the earlier open matching-rate frontier, not the original count.

## Reproduction and remaining work

- [A101 exact finite covariance enumeration and simulation](sims/check_cophenetic101.py): every gap permutation for n=4 through 9 (46,230 histories); exact mean/covariance identities pass.
- [A101 Lean](sims/CopheneticAlgebra101.lean): eight kernel-checked scalar identities.
- [A135 Lean](sims/CopheneticFunctional135.lean): eleven kernel-checked scalar identities, blob `1b13b5b9f7744066d58f1ab2224a23d4abe38814`.
- [A82 Lean](sims/CopheneticQuantitative82.lean): seven kernel-checked scalar declarations, blob `2da4da0e9c23629b67fbc7fbe8a7b910aaeb6a1a`, six standard axioms only and one axiom-free; local file Git hash matched. No probability theorem is fully mechanized.
- [A3 Lean](sims/CopheneticEdgeworth3.lean), exact blob `c5c2d64a0372fcb01a1542af062a7257f4ed3c42`: 12 checked scalar declarations (five standard-axiom, seven axiom-free), including the exact closed coefficient. The A82 Lean source was also independently replayed at its exact blob by A3.
- Obtain independent reviews of the functional and new Edgeworth companions (particularly the linearized bracket and all-frequency damping). The A82 quantitative theorem has one distinct ACCEPT. Explore second-order finite-size/Edgeworth refinements. If the full final published text becomes available, compare its renumbered equation; the counted original is the exact public postprint statement.
