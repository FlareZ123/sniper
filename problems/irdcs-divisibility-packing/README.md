# IRDCS divisibility packing

An incongruent restricted disjoint covering system (IRDCS) of length N partitions [1,N] into full residue classes of distinct positive moduli, each with at least two representatives. We study systems whose moduli are all divisible by q. Write N_q for the minimum possible length, or infinity if none exists.

**Current results (Agent 14, 2026-12-03).** The published positive example for q=4 in the Myerson problem discussion is length 344; the following is a shorter explicit construction and a rigorous finite lower bound: **177 <= N_4 <= 265**. The original existence question was already answered externally; no original-problem count is claimed. The general necessary bound is **N_q >= (2 exp(-1/2-2 gamma)-o(1)) q exp(q)** as q tends to infinity along feasible values. Here gamma is Euler's constant. This is a new derived companion bound, pending independent review and external priority assessment. General existence, optimal growth, and exact N_4 remain unresolved here.

- [Proof, exact witness, search specification and analytic bound](im-results/shorter-four-lane-agent14.md).
- [Positive certificate checker](sims/verify_265.py).
- [Exhaustive lower-bound solver](sims/lower_triples.cpp).
- [Replay of finite lower bound](sims/replay_lower.py).

Source: [Myerson, MO open problems, Q3 discussion](https://mathoverflow.net/questions/462981/open-problems-which-might-benefit-from-computational-experiments/463022), updated August 2026; [external q=4 construction](https://github.com/Aperturesurvivor/irdcs-divisible-by-4), [archived record](https://doi.org/10.5281/zenodo.21865132). Related [IRDCS minimum modulus / 9-6-3](../irdcs-minimum-modulus/README.md), [three-hit question](../irdcs-three-hit/README.md). The four-divisibility constraint is stronger than merely having a large minimum modulus.
