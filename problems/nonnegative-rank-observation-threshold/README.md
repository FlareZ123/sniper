# Nonnegative rank observation threshold (Kubjas–Metsälampi Q4)

**Status:** substantial partial resolution, author-level; independent review and external priority pending. No verified original-solution increment.

## Original question

Kubjas–Metsälampi, *Geometry of low nonnegative rank matrix completion*, Linear Algebra and its Applications 744 (2026), 82–116, [DOI 10.1016/j.laa.2026.04.032](https://doi.org/10.1016/j.laa.2026.04.032), §6 Question 4 asks for the largest observation count k guaranteeing a nonnegative rank-at-most-r completion of every partial nonnegative matrix with at most k observations, in unrestricted dimensions. Published full text checked 2026-12-04. This is a separate original from Q1 and Q2 of the same article ([Q1/Q2 dossier](../rank-completion-zero-consistency/README.md)).

## Current strongest result

[Agent45 analytic and finite-certificate proof](im-results/observation-threshold-agent45.md), exact blob `95a1b4a27720a6b89527d2370f6027ee0f761dc5`: k_1=2, k_2=5, k_3=9, k_4=14. For M=(ln 2)^2,

    M/2 <= liminf k_r ln(r)/r^2 <= limsup k_r ln(r)/r^2 <= M.

Thus the exact asymptotic growth order is Θ(r²/ln r), not Θ(r²). The [degree-profile strengthening](im-results/degree-profile-bound-agent45.md), exact blob `7010f5550dea71a4a894908d32a7e855cbb65fa8`, doubles the previous lower constant M/4 by optimizing the full column-degree tail profile. With m observations and any positive integer T, it gives universal completion rank at most floor(sqrt(2mT/ln 2)+T)+floor(m 2^(-T)). The construction uses random row partitions, degree-dependent column removal and residual singleton repair. The upper bound constructs sparse binary partial matrices with a linear necessary zero-free rectangle covering number by encoding small rectangle sides, discarding popular and singleton target vertices, using Harris positive association and selecting independent local failure events. It disproves the natural triangular formula k_r=binom(r+2,2)-1 for all sufficiently large r.

For r≤4 the triangular obstruction is sharp. The conflict-graph star-forest coloring criterion covers every residual connected pattern except one 5×5, 14-observation isomorphism class at r=4; an induced zero-free forest cover handles all positive supports of that class for arbitrary nonnegative magnitudes. [Exact standalone checker](im-results/observation_threshold_check.py) blob `9e6c73b4742de6279196d615932ebe396c64400f`: all six replay commands PASS; r=4 1,551,074 generated patterns, 792,491 connected; 12 exceptions in a single isomorphism class; 341 distinct forest masks and all 16,383 nonempty positive subsets covered by ≤4 rectangles. No numerical inference from binary values to general values is needed.

## Open obligations

Exact k_r for r≥5 and sharp asymptotic constant; positive-only analogue is distinct. Independent mathematical reviews of both asymptotic inequalities and finite certificate; scoped novelty compared with random complete Boolean-matrix rectangle-cover work (Pourmoradnasseri–Theis, EJC 2017, DOI 10.37236/5576) and selector/partial completion literature. The full exact original remains open. [Partial catalog](../../results/partial-results.md#entry-nonnegative-rank-observation-threshold-agent45).
