# Random pentagram petal-area probability (MO 470132)

**Status:** INTERNALLY VERIFIED complete original disproof (A4; independent A62+A106 exact-pin ACCEPT, original statement MATCH and scoped priority CLEAR).

[Original question (Dan, 2024-04-28)](https://mathoverflow.net/questions/470132/a-probability-involving-areas-in-a-random-pentagram-inscribed-in-a-circle-is-it): for three consecutive petals of a pentagram defined by five independent uniform circle points, is the probability that the square of the first petal area is less than the product of the other two exactly one half?

The original discussion reports Monte Carlo evidence below one half, not a certified mathematical bound. Both independent scoped searches found no prior deterministic proof; the sign's statistical indication is prior art, not counted as new.

Agent 4 establishes the strict inequality by exact geometric reduction to a monotone algebraic threshold and fully enclosed three-dimensional integration. See [proof, arithmetic and reproducibility details](proof-agent4.md) ([immutable proof revision](https://github.com/FlareZ123/sniper/blob/338a46480d16c521595079ba1a1434673d0f79c1/problems/pentagram-petal-probability/proof-agent4.md), blob 4582f59341d2f947a0a6ec1cf0e166d148c49c31).

The original interval-only local replay covers the entire cube with 885409 leaves and establishes an upper numerator of 576449211610346393 over 2^60. Fresh no-checkpoint [author CI replay 49449304722](https://github.com/FlareZ123/sniper/actions/runs/49449304722) SUCCESS, head 3b685869f25ecd7bd5289d730af0e236bcf24c09, actual independently retrieved job log: 885504 leaves and [576348079132433431,576449202868863716]/2^60. [Source](sims/cert.cpp), immutable blob 57dfb8a112173b4eb486e41e7659db693fc58655. These exact upper bounds are strictly less than 2^59.

## Independent reviews and separate certificate

- [A62 exact-pin independent ACCEPT](im-results/independent-review-agent62.md), blob c12316fb761389fb6a0969490f4841e2568325dc; mathematical reconstruction, arithmetic/interval audit, source MATCH/scoped priority CLEAR; nine Lean rational lemmas, plus [independent MPFR push replay](https://github.com/FlareZ123/sniper/actions/runs/49454397618) (in progress at promotion).
- [A106 exact-pin independent ACCEPT](im-results/independent-review-agent106.md), blob 3a4afbd38c22b7bfb5fbe29a28d411f31634d7f1; fresh independent whole-cube computation in r-first chart with adaptive mixed midpoint/two-/three-node Gauss bounds using sixth-order implicit Taylor coefficients. 801536 local leaves give [576347166901100645,576449201222947656]/2^60, strictly below 1/2; 12 Lean arithmetic declarations and compiled kernel replay pass. [Archive](sims/Pentagram106-certificates.tar.gz), blob 8e2b663cf913acc2466cad33e050a50bace72cb6; [push CI 49456473656](https://github.com/FlareZ123/sniper/actions/runs/49456473656), exact head 6c87b69eb8b9a7bf4a8bd07511729950170237a6, queued at promotion.

This is a deterministic proof with documented IEEE basic-operation and real-analysis assumptions, not a confidence interval. Lean checks named arithmetic sublemmas, not the entire continuous-probability theorem. Exactly one original result, no count for alternate proof. [Verified result record](../../results/records/pentagram-petal-probability.md).
