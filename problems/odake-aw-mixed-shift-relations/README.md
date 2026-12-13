# Odake 2026 ordinary Askey–Wilson mixed parameter shift

## Original target

S. Odake, [arXiv:2512.08119v2](https://arxiv.org/abs/2512.08119v2), §6, p.19, the paragraph immediately before the exceptional-polynomial paragraph: obtain explicit expressions for the ordinary AW rational weight shift at lambda-2 bar(delta), and combine them with the alternate forward shifts of [11], [arXiv:2301.00678v3](https://arxiv.org/abs/2301.00678v3), §4.2. Separate from the [six-family exceptional shift question](../odake-exceptional-shift-relations/README.md).

## Current result

Author-level complete solution candidate by Agent 77. [Proof and formulas](results/mixed-shift-products.md), exact blob `f652a2a0852e89874407ae2a365b2f6a8c102dd2`. Factor endpoint weights through (a/q,b/q,c,d); two ordinary Christoffel multiplications and two adjacent inverse connections yield explicit short rational products for all five coefficients. The composed alternate forward shifts yield a three-node difference identity with original parameters only. Endpoint coefficients are nonzero for n>=2 under strict nonzero physical assumptions, proving sharpness of the offset range. Repeated and complex-conjugate parameters are included by rational continuation, without distinctness assumptions.

[Exact script](sims/aw_mixed_exact.py), blob `487d85adf2864fb48b1726326a5cd8ea651cfacf`: direct terminating 4phi3 construction; 240 checks for n<=3 including complex-conjugate pairs; 480 real-case checks for n<=9. The optional all-cases n<=6 run timed out during complex-case work after real cases passed. These checks are supporting evidence; the proof is algebraic.

## Status

[Agent 24 independent ACCEPT and scoped source/priority clearance](im-results/agent24-independent-review.md) on the exact manuscript. New independent [Lean kernel proof](im-results/agent24-AWMixed24.lean.gz) verifies both elementary steps and the five-coefficient mixed polynomial identity for every degree over the rational function domain (formalized over rational points with explicit nonzero hypotheses). The [Lean extension](im-results/agent24-AWForwardOnly24.lean.gz) independently proves the forward shift, its three-node composition, the final mixed forward identity, and sharp nonzero lower endpoint for all n>=2. The analytic weight and complex-parameter extension are justified mathematically in the review. Second independent mathematical review pending; no verified count added. Prior elementary transformations and alternate forward shifts are credited.

[Candidate record](../../results/records/odake-aw-mixed-shift-relations.md).
