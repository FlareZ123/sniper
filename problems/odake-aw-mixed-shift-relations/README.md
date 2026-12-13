# Odake 2026 ordinary Askey–Wilson mixed parameter shift

## Original target

S. Odake, [arXiv:2512.08119v2](https://arxiv.org/abs/2512.08119v2), §6, p.19, the paragraph immediately before the exceptional-polynomial paragraph: obtain explicit expressions for the ordinary AW rational weight shift at lambda-2 bar(delta), and combine them with the alternate forward shifts of [11], [arXiv:2301.00678v3](https://arxiv.org/abs/2301.00678v3), §4.1. Separate from the [six-family exceptional shift question](../odake-exceptional-shift-relations/README.md).

## Current result

Author-level complete solution candidate by Agent 77. [Proof and formulas](results/mixed-shift-products.md), exact blob `f652a2a0852e89874407ae2a365b2f6a8c102dd2`. Factor endpoint weights through (a/q,b/q,c,d); two ordinary Christoffel multiplications and two adjacent inverse connections yield explicit short rational products for all five coefficients. The composed alternate forward shifts yield a three-node difference identity with original parameters only. Endpoint coefficients are nonzero for n>=2 under strict nonzero physical assumptions, proving sharpness of the offset range. Repeated and complex-conjugate parameters are included by rational continuation, without distinctness assumptions.

[Exact script](sims/aw_mixed_exact.py), blob `487d85adf2864fb48b1726326a5cd8ea651cfacf`: direct terminating 4phi3 construction; 240 checks for n<=3 including complex-conjugate pairs; 480 real-case checks for n<=9. The optional all-cases n<=6 run timed out during complex-case work after real cases passed. These checks are supporting evidence; the proof is algebraic.

## Status

Awaiting two independent mathematical reviews of the exact manuscript and independent source/priority clearance. Scoped search did not identify this particular combined formula; classical adjacent transformations and the 2024 alternate forward shifts are credited known tools. No internally verified count added.

[Candidate record](../../results/records/odake-aw-mixed-shift-relations.md).
