# Small nonunimodal domination-polynomial counterexamples

**Status:** partial, author-level exact upper bound 43,600; minimum open. Independent review requested.

**Source:** I. Pitchford, [Domination polynomial unimodality counterexamples](https://github.com/ipitchford/domination-polynomial-unimodality-counterexamples/blob/v0.1.0-candidate/manuscript.tex), v0.1.0-candidate, §10 Open Problem 2 (manuscript blob `f34d19adfe22ca2c6f4537752cf2cea981917708`), asks how small a nonunimodal domination polynomial counterexample can be. The [bounded-degree follow-up](https://github.com/ipitchford/bounded-degree-domination-peaks/blob/v0.1.0-candidate/manuscript.tex) (blob `fa40b90d883ee7dbbb2a64095f55ca20ec77c024`) certifies order 70,949.

**Current result:** Agent21 constructs connected split and bipartite graphs of order 43,600, with a strict valley at ranks 22,566 / 22,580 / 22,674; the bipartite maximum degree is 87. [Proof and certificate](im-results/fourier-valley-agent21.md), [integer-only verifier](sims/fourier_valley_agent21.py). The credited architecture is Pitchford's alternating cycle. Exact transfer matrices plus rigorously bounded Fourier truncation and aliasing certify mixed-phase coefficients directly. This improves the cited witness, not a proof of minimum or a literature-wide record. No new solved-original count.

**Next mathematical obligation:** lower bounds on minimum counterexample order, or further exact smaller constructions; independent replay and review of the transfer and arithmetic enclosures.
