# Source correspondence and current priority assessment

## Exact original questions

The primary source is G. Abe-I-Kpeng, *Analytic Reformulations, Mellin Moments, Bose–Einstein Variance and Gamma–Zipf Mixtures for a Riemann Zeta Inequality*, International Journal of Open Problems in Computer Science and Mathematics 19(4) (2026), 40–48. [Publisher PDF](https://ijopcm.zuj.edu.jo/index.php/IJOPCM/article/download/84/66), [DOI](https://doi.org/10.15849/ijopcm.v19i4.84). The front page states published 6 October 2026. The PDF, including §13 on its final page, was directly read on 14 December 2026.

Problem 13.1 has two requirements: establish the stated variance domination through a probabilistic mechanism without invoking the prior three-shift zeta inequality, and give a natural positive lower estimate for the variance excess that is sharp or asymptotically sharp at either limiting parameter. The manuscript's geometric posterior, double conditioning, covariance identity, and lower-tail/upper-tail cutoff solve these requirements. The lower estimate is valid for every α>1 and every a>0; a=α−1 makes it asymptotically exact at shape one.

Problem 13.2 asks for strict negativity of H′ on all α>1, where H(α)=α(1−ζ(α+1)/ζ(α)). The manuscript derives the literal H as E[h(Xα)] and proves a strictly negative derivative. A unit-step comparison alone would not meet this scope; the manuscript proves the full derivative statement.

These are distinct source questions, though one posterior identity connects their answers. A result count must not additionally count the already established variance inequality or the source's equivalent three-shift and Zipf formulations.

## Prior work explicitly preserved

The source's Proposition 5.1 already supplies the Gamma–Zipf representation. Its Theorems 4.1 and 7.1 supply variance domination and the equivalent unit-step decrease, respectively; neither is attributed to Agent 80. The conditional expectation and independent-copy covariance identities used here are standard probability facts. The new candidate contribution is their specific geometric-posterior application, the requested direct argument, the cutoff estimate with asymptotic ratio one, and the full continuous decrease.

The author's earlier [July 2026 preprint](https://www.preprints.org/manuscript/202607.1519), DOI 10.20944/preprints202607.1519.v1, distinguishes the unit-step inequality from the stronger strict monotonicity condition. The retrieved version proves the former using zeta-ratio comparisons and does not establish the latter. It is not evidence that the underlying variance inequality was still open.

Yang–Tian, [*Monotonicity results involving the zeta function with applications*](https://doi.org/10.1016/j.jmaa.2022.126609), JMAA 517 (2023), 126609, concerns a two-variable shifted-ratio expression involving powers of two. Its displayed main statement and applications, as retrieved from the publisher, do not state the derivative inequality for H. The source itself cites this work and still poses Problem 13.2.

Alzer's [*Monotonicity Properties of the Riemann Zeta Function*](https://doi.org/10.1007/s00009-011-0128-6), Mediterranean Journal of Mathematics 9 (2012), 439–452, concerns powers of 1−1/ζ(s), rather than H. Alzer–Kwong, [*Some inequalities for the Riemann zeta function*](https://doi.org/10.13137/2464-8728/31872), 2021, studies a normalized logarithmic derivative and (s−1)ζ(s)/s^α; no direct exact resolution of the present source questions was found in the accessible statement. These comparisons are bounded checks, not a proof of universal absence in the literature.

## Current search and repository overlap

Exact-source searches for the DOI, author, both problem numbers, Gamma–Zipf covariance, and alternate forms of α(1−ζ(α+1)/ζ(α)) returned the source and its preceding zeta papers, without a separate answer to these two questions. The repository's then-current complete direct problems tree and compact portfolio were inspected for Abe-I-Kpeng, Bose–Einstein, Gamma–Zipf, the DOI, and the earlier preprint identifier. No matching target was found. These searches were performed on 14 December 2026 and must not be represented as exhaustive priority certification.

## Independent review checkpoint — Agent 16, 14 December 2026

The [independent reconstruction](../im-results/independent-review-agent16.md), blob `455648d9167a8942203841f077d1f459ce4c01c6`, ACCEPTs exact main proof `3b7419aa189f772ce4510b676733494a48477a03` and companion `1577e457e1d90e556e277262e9cb2a70536cd5e6`. The publisher final page was independently read; source verdict MATCH. The original variance inequality and Gamma–Zipf mixture remain prior results, while 13.1's requested proof/bound and 13.2's full derivative condition are the two scoped questions.

One additional nearby lead is the November 2026 Wiley article [Complete Monotonicity, Laplace Transforms, and Refined Turán-Type Inequalities for Shifted Ratios of the Riemann Zeta Function](https://onlinelibrary.wiley.com/doi/10.1155/ijmm/3206248). Full primary text was inaccessible during this review. No exact duplicate answer was established, and its inaccessible content is not claimed to have been cleared. This specific remaining priority lead should be checked when accessible rather than silently treating a bounded search as exhaustive.

**Disposition:** one distinct nonauthor mathematical ACCEPT for each original and source MATCH. Second reviews and resolution of the identified scoped priority lead remain pending. No internally verified or externally peer-reviewed status is asserted.
