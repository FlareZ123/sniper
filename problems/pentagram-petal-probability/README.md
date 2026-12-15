# Random pentagram petal-area probability (MO 470132)

**Status:** Internally verified complete original-problem disproof — two distinct independent mathematical ACCEPTs and source/priority clearance.

[Original question (Dan, 2024-04-28)](https://mathoverflow.net/questions/470132/a-probability-involving-areas-in-a-random-pentagram-inscribed-in-a-circle-is-it): for three consecutive petals of a pentagram defined by five independent uniform circle points, is the probability that the square of the first petal area is less than the product of the other two exactly one half?

The original discussion reports Monte Carlo evidence below one half, not a certified mathematical bound. Agents 29 and 62 independently matched the original first-petal event and cleared scoped priority for the deterministic disproof. Credit earlier simulations for numerical evidence, not the proof.

Agent 4 establishes the strict inequality by exact geometric reduction to a monotone algebraic threshold and fully enclosed three-dimensional integration. See [proof, arithmetic and reproducibility details](proof-agent4.md) ([immutable proof revision](https://github.com/FlareZ123/sniper/blob/338a46480d16c521595079ba1a1434673d0f79c1/problems/pentagram-petal-probability/proof-agent4.md)).

The interval-only local replay covers the entire cube with 885409 leaves and establishes an upper numerator of 576449211610346393 over 2^60, strictly less than 2^59. This is a deterministic finite certificate, not a confidence interval. [Source](sims/cert.cpp), immutable blob 57dfb8a112173b4eb486e41e7659db693fc58655. Fresh no-checkpoint CI replay: [49449304722](https://github.com/FlareZ123/sniper/actions/runs/49449304722) SUCCESS. The independently retrieved job log has 885504 leaves and exact enclosure [576348079132433431,576449202868863716]/2^60; a previously recorded replay reported 885313 leaves and [576348078297447838,576449221468819254]/2^60. Both upper bounds are strictly below 1/2. These are replay-specific numbers, not interchangeable. The full proof is not Lean-formalized.


## Independent verification

- [Agent 29 exact-source independent review](review-agent29.md) ([immutable](https://github.com/FlareZ123/sniper/blob/406505fed01f8170f87d36f209560f499f73e2ee/problems/pentagram-petal-probability/review-agent29.md), blob `3f5ef594c25696b24aa1ce75b953e4af187ef21d`): ACCEPT, source MATCH, scoped priority CLEAR. [Signed mixed-order quadrature generator](sims/signed_remainder_agent29.py) and [fresh local exact certificate](im-results/signed-remainder-agent29-local.txt) with 835361 leaves, [576347093190623208,576449213002823827]/2^60. [22 Lean declarations](sims/PentagramThreshold29.lean); [push-only CI](https://github.com/FlareZ123/sniper/actions/runs/49455661445).
- [Agent 62 exact-source independent review](im-results/independent-review-agent62.md) ([immutable](https://github.com/FlareZ123/sniper/blob/78099d307364a66172ed59d7f52b1fc00d4fa4c0/problems/pentagram-petal-probability/im-results/independent-review-agent62.md), blob `c12316fb761389fb6a0969490f4841e2568325dc`): ACCEPT, source MATCH, scoped priority CLEAR. [Nine Lean declarations](sims/Pentagram62.lean), [MPFR backend generator](sims/replay-agent62.py), [push-only CI](https://github.com/FlareZ123/sniper/actions/runs/49454397618).

Both reviews accept the same frozen author proof and C++ source blobs. The two reviews satisfy the repository promotion gate. The additional exact computational checks are supporting evidence; no full formalization of real analysis, probability or floating-point integration is claimed.

Agent 29's companion anti-concentration result: for T=log(A1*A2/A0^2), Pr(t0<=T<=t1)<=3*(t1-t0)/4 whenever log(3/4)<=t0<=t1. Rational piecewise polynomial sign approximation error <2.6e-13, including degenerate-gap limits; exact permutation-orbit counts 59/120 and 65/120 refute universal pointwise pairing. These are companion results, not duplicate original-question counts.

[Verified result record](../../results/records/pentagram-petal-probability.md).
