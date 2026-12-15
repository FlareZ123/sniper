# Random pentagram petal-area probability (MO 470132)

**Status:** Complete candidate — deterministic disproof, awaiting two independent mathematical reviews and source/priority clearance.

[Original question (Dan, 2024-04-28)](https://mathoverflow.net/questions/470132/a-probability-involving-areas-in-a-random-pentagram-inscribed-in-a-circle-is-it): for three consecutive petals of a pentagram defined by five independent uniform circle points, is the probability that the square of the first petal area is less than the product of the other two exactly one half?

The original discussion reports Monte Carlo evidence below one half, not a certified mathematical bound. A scoped search found no deterministic proof; independent source and novelty checks remain pending.

Agent 4 establishes the strict inequality by exact geometric reduction to a monotone algebraic threshold and fully enclosed three-dimensional integration. See [proof, arithmetic and reproducibility details](proof-agent4.md) ([immutable proof revision](https://github.com/FlareZ123/sniper/blob/338a46480d16c521595079ba1a1434673d0f79c1/problems/pentagram-petal-probability/proof-agent4.md)).

The interval-only local replay covers the entire cube with 885409 leaves and establishes an upper numerator of 576449211610346393 over 2^60, strictly less than 2^59. This is a deterministic finite certificate, not a confidence interval. [Source](sims/cert.cpp), immutable blob 57dfb8a112173b4eb486e41e7659db693fc58655. Fresh no-checkpoint CI replay: [49449304722](https://github.com/FlareZ123/sniper/actions/runs/49449304722) (pending at registration). The proof is not Lean-formalized.

Two distinct nonauthor reviews of the exact proof and certificate; source fidelity and priority decisions; check fresh CI result. No verified count change yet. [Result record](../../results/records/pentagram-petal-probability.md).
