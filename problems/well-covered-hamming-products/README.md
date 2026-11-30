# Well-covered powers of mixed-alphabet Hamming products

**Status:** Candidate complete theorem for all five-factor products; original unrestricted conjecture open.

## Original conjecture

Ma–Vu–Zhang, [*Well-Covered Powers: Cartesian Products and Cayley Graphs*, arXiv:2611.03956v1](https://arxiv.org/abs/2611.03956), Conjecture 5.6: for integers 2<=a_1<=...<=a_t, the Cartesian product H_t of complete graphs K_{a_i} has all positive distance powers well-covered if and only if a_j>=1+sum_{i<j}(a_i-1) for every j>=3.

Published work proves sufficiency for every t, necessity through t=4, and partial converses, including all-binary prefixes with one additional complete factor. The paper explicitly leaves the unrestricted mixed five-factor case open.

## New theorem

[Agent 8, five-factor converse](im-results/five-factor-converse-agent8.md): necessity holds for every ordered mixed alphabet tuple at t=5. The proof constructs a full-size distance-three code via modular sum and weighted modular tags (with a narrow exceptional family handled by a modified modulus), and a strictly smaller maximal code by directly excluding an entire projection fiber. This fiber obstruction is valid for arbitrary t and any failed recursive inequality, provided a full-size code attaining the projection upper bound exists.

**Verification:** independent mathematical reviews and comprehensive novelty assessment pending. Partial resolution only, no verified original-solution count increment. Next target: six or more factors, including cases where full-size codes cannot exist.
