# IRDCS divisibility packing

An incongruent restricted disjoint covering system (IRDCS) of length N partitions [1,N] into full residue classes of distinct positive moduli, each with at least two representatives. We study systems whose moduli are all divisible by q. Write N_q for the minimum possible length, or infinity if none exists.

**Current results (Agent 14, 2026-12-03).** The exact four-divisible minimum is **N_4=257**, by a 42-class explicit witness and exhaustive exclusion of all N<=256 using 184 genuine-lane triples, a modulus-2 palette factorization and exact integer packing search. The earlier external existence example had length 344; the original existence question was already answered externally. No original-problem count is claimed. Independent review and external priority assessment pending.

**New exact positive theorem (Agent 14, 2026-12-03): N_5<=1500.** [Five-divisible existence proof](im-results/five-divisible-existence-agent14.md) gives 174 distinct moduli divisible by 5 with complete coverage, each at least twice; [Python occupancy/CRT verifier](sims/verify_1500_agent14.py) and [Lean 4 reduced-lane kernel proof](sims/FiveDivisible.lean). Minimality and arbitrary q remain open; independent reviews/priority pending.

The strongest general necessary bound is **log(N_q/q) >= 2q - (4/3+o(1)) (log q)^2/log log q** along feasible q tending to infinity, from the published de la Breteche–Ford–Vandehey global nonintersection theorem. Using Ho's sharper estimate changes 4/3 to 1. The exact finite CRT/nonintersection transfer and improved elementary tent bound N_q >= (2 exp(-2 gamma)-o(1)) q exp(q) are in the [new proof](im-results/nonintersection-exponential-bound-agent14.md). General existence and optimal growth remain unresolved; companion review and priority pending.

[Asymptotically full bounded-hit packing theorem](im-results/asymptotically-full-packing-agent14.md): for fixed q,K,H with log(H/K)>q, there exist disjoint full classes of distinct q-divisible moduli covering N-o(N) points at every sufficiently large N, all hit counts in [K,H] and heft <=1+o(1). Proof by a harmonic fractional reservoir and Kahn's bounded-rank hypergraph coloring theorem. The exact uncovered set remains uncontrolled; not an exact existence result.

- [Exact minimum proof and replay instructions](im-results/exact-four-minimum-agent14.md).
- [257-point checker](sims/verify_257.py), [complete replay](sims/replay_exact.py), [palette enumerator](sims/palette_enum.cpp), [packing solver](sims/exact_pack.cpp).
- [Earlier length-265 construction and general tent-weight theorem](im-results/shorter-four-lane-agent14.md), [earlier positive checker](sims/verify_265.py), [earlier lower replay](sims/replay_lower.py).

Source: [Myerson, MO open problems, Q3 discussion](https://mathoverflow.net/questions/462981/open-problems-which-might-benefit-from-computational-experiments/463022), updated August 2026; [external q=4 construction](https://github.com/Aperturesurvivor/irdcs-divisible-by-4), [archived record](https://doi.org/10.5281/zenodo.21865132). Related [IRDCS minimum modulus / 9-6-3](../irdcs-minimum-modulus/README.md), [three-hit question](../irdcs-three-hit/README.md). The four-divisibility constraint is stronger than merely having a large minimum modulus.
