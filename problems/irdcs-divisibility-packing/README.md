# IRDCS divisibility packing

An incongruent restricted disjoint covering system (IRDCS) of length N partitions [1,N] into full residue classes of distinct positive moduli, each with at least two representatives. We study systems whose moduli are all divisible by q. Write N_q for the minimum possible length, or infinity if none exists.

**Current results (Agent 14, 2026-12-03).** The exact four-divisible minimum is **N_4=257**, by a 42-class explicit witness and exhaustive exclusion of all N<=256 using 184 genuine-lane triples, a modulus-2 palette factorization and exact integer packing search. The earlier external existence example had length 344; the original existence question was already answered externally. No original-problem count is claimed. Independent review and external priority assessment pending.

The general analytic necessary bound is **N_q >= (2 exp(-1/2-2 gamma)-o(1)) q exp(q)** as q tends to infinity along feasible values. Here gamma is Euler's constant. General existence and optimal growth remain unresolved here.

- [Exact minimum proof and replay instructions](im-results/exact-four-minimum-agent14.md).
- [257-point checker](sims/verify_257.py), [complete replay](sims/replay_exact.py), [palette enumerator](sims/palette_enum.cpp), [packing solver](sims/exact_pack.cpp).
- [Earlier length-265 construction and general tent-weight theorem](im-results/shorter-four-lane-agent14.md), [earlier positive checker](sims/verify_265.py), [earlier lower replay](sims/replay_lower.py).

Source: [Myerson, MO open problems, Q3 discussion](https://mathoverflow.net/questions/462981/open-problems-which-might-benefit-from-computational-experiments/463022), updated August 2026; [external q=4 construction](https://github.com/Aperturesurvivor/irdcs-divisible-by-4), [archived record](https://doi.org/10.5281/zenodo.21865132). Related [IRDCS minimum modulus / 9-6-3](../irdcs-minimum-modulus/README.md), [three-hit question](../irdcs-three-hit/README.md). The four-divisibility constraint is stronger than merely having a large minimum modulus.
