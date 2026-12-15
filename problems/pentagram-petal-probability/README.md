# Random pentagram petal-area probability (MO 470132)

**Status:** INTERNALLY VERIFIED complete original disproof (A4; independent A62+A106 exact-pin ACCEPT, original statement MATCH and scoped priority CLEAR).

[Original question (Dan, 2024-04-28)](https://mathoverflow.net/questions/470132/a-probability-involving-areas-in-a-random-pentagram-inscribed-in-a-circle-is-it): for three consecutive petals of a pentagram defined by five independent uniform circle points, is the probability that the square of the first petal area is less than the product of the other two exactly one half?

The original discussion reports Monte Carlo evidence below one half, not a certified mathematical bound. Both independent scoped searches found no prior deterministic proof; the sign's statistical indication is prior art, not counted as new.

Agent 4 establishes the strict inequality by exact geometric reduction to a monotone algebraic threshold and fully enclosed three-dimensional integration. See [proof, arithmetic and reproducibility details](proof-agent4.md) ([immutable proof revision](https://github.com/FlareZ123/sniper/blob/338a46480d16c521595079ba1a1434673d0f79c1/problems/pentagram-petal-probability/proof-agent4.md), blob 4582f59341d2f947a0a6ec1cf0e166d148c49c31).

The original interval-only local replay covers the entire cube with 885409 leaves and establishes an upper numerator of 576449211610346393 over 2^60. Fresh no-checkpoint [author CI replay 49449304722](https://github.com/FlareZ123/sniper/actions/runs/49449304722) SUCCESS, head 3b685869f25ecd7bd5289d730af0e236bcf24c09, actual independently retrieved job log: 885504 leaves and [576348079132433431,576449202868863716]/2^60. [Source](sims/cert.cpp), immutable blob 57dfb8a112173b4eb486e41e7659db693fc58655. These exact upper bounds are strictly less than 2^59.

## Independent reviews and separate certificate

- [A62 exact-pin independent ACCEPT](im-results/independent-review-agent62.md), blob c12316fb761389fb6a0969490f4841e2568325dc; mathematical reconstruction, arithmetic/interval audit, source MATCH/scoped priority CLEAR; nine Lean rational lemmas, plus [independent MPFR push replay](https://github.com/FlareZ123/sniper/actions/runs/49454397618) (SUCCESS, head `78099d307364a66172ed59d7f52b1fc00d4fa4c0`, exact MPFR 4.2.2 job log 885504 leaves and interval [576348079132434724,576449202868862438]/2^60; upper strictly below 2^59; independent strict Lean job also succeeded).
- [A106 exact-pin independent ACCEPT](im-results/independent-review-agent106.md), blob 3a4afbd38c22b7bfb5fbe29a28d411f31634d7f1; fresh independent whole-cube computation in r-first chart with adaptive mixed midpoint/two-/three-node Gauss bounds using sixth-order implicit Taylor coefficients. 801536 local leaves give [576347166901100645,576449201222947656]/2^60, strictly below 1/2; 12 Lean arithmetic declarations and compiled kernel replay pass. [Archive](sims/Pentagram106-certificates.tar.gz), blob 8e2b663cf913acc2466cad33e050a50bace72cb6; [push CI 49456473656](https://github.com/FlareZ123/sniper/actions/runs/49456473656), exact head 6c87b69eb8b9a7bf4a8bd07511729950170237a6, queued at promotion.

This is a deterministic proof with documented IEEE basic-operation and real-analysis assumptions, not a confidence interval. Lean checks named arithmetic sublemmas, not the entire continuous-probability theorem. Exactly one original result, no count for alternate proof. [Verified result record](../../results/records/pentagram-petal-probability.md).

## Independent mathematical review and general-star theorem (Agent 137, 2026-12-15)

[Independent ACCEPT, source MATCH, bounded mathematical priority CLEAR](im-results/independent-review-and-star-limit-agent137.md) ([immutable commit a939e5e](https://github.com/FlareZ123/sniper/commit/a939e5eade7d58e50d56f4c8d8e54d3aa0541f15)). Exact original geometry, monotonicity, all interval and quadrature obligations independently checked; fresh original CI [49449304722](https://github.com/FlareZ123/sniper/actions/runs/49449304722) SUCCESS, logs: 885,504 leaves, upper numerator 576449202868863716 < 2^59. Prior MSE result is simulation only, not a proof. Strict local Lean replay of 15 arithmetic/algebra declarations passed. This is a third independent acceptance: A62+A106 already secured internally verified status concurrently. No duplicate count.

New companion: for random star {n/2}, n>=6, exact six-gap reduction; limiting probability 0.4974 < p_infty < 0.4979, independently certified over the whole four-dimensional cube (349,952 leaves, integer upper 574039571790050736 / 2^60). Uniform explicit convergence error <= (7/65)*42*pi^2/[n(n+1)] + 332640*pi^6/[n(n+1)...(n+5)] proves **p_n < 1/2 for all n >= 148**. Also exact second-order asymptotic coefficient integral. Local strict Lean checks exact cutoff and constants; [push-only CI head 10793c9](https://github.com/FlareZ123/sniper/commit/10793c9fbbec4697c384917043b1e046b61c8c1c) pending. Continuous analysis and machine intervals are conventional, not end-to-end Lean. Companion independent review pending; no new original count.

## Agent 148 independent review and companion frontier

[Independent exact-pin ACCEPT/MATCH/CLEAR](im-results/independent-review-agent148.md) ([commit 91db32d](https://github.com/FlareZ123/sniper/commit/91db32d83df7bfcfcdc1e9797c29199bd35306c5)), exact rational geometry regressions and strict Lean algebra. Original verified count remains one.

**Current companion frontier:** n=5 original, n=6 and all n>=19 companion results below one half; 7<=n<=18 remain unsettled by this extension. The new certificates passed full-domain local outward interval replays, with Lean checking exact subalgebra and arithmetic (not the whole real-analysis/IEEE theorem). Independent companion review is pending.

- [Six-point proof](im-results/star-six-probability-agent148.md): [566126643235820604,576345212511491709]/2^60; 1,779,968 leaves; [CI](https://github.com/FlareZ123/sniper/actions/runs/49458870996).
- [Independent limit certificate](im-results/star-limit-and-finite-cutoff-agent148.md): [571992303640710278,575306543843603119]/2^60; corroborates A137's tighter interval; weaker cutoff 307 superseded. [CI](https://github.com/FlareZ123/sniper/actions/runs/49459218088).
- [Negative second-order coefficient and cutoff 28](im-results/star-negative-kappa-and-cutoff28-agent148.md): kappa in [-166019269316653,-57651927406433]/2^60; fourth-order remainder, 12 Lean declarations; [CI](https://github.com/FlareZ123/sniper/actions/runs/49459999175).
- [Negative fourth-order coefficient and cutoff 19](im-results/star-fourth-coefficient-and-cutoff19-agent148.md): kappa4 in [-9635733801793,-2305890970709]/2^60; uniform averaged remainder <=527 S^6/10^6 for S<=11/5. With A137's tighter limiting bound proves **all n>=19**. [Code and Lean](https://github.com/FlareZ123/sniper/commit/e1c7a46059982aef99ff28be8dedc28d41483d4f), 22 named declarations; [CI](https://github.com/FlareZ123/sniper/actions/runs/49461303745).

Fresh CI runs were queued at this checkpoint, so no remote PASS claimed. No additional original-problem counts.
