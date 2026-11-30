# Well-covered powers of mixed-alphabet Hamming products

**Status:** Candidate complete classification for every mixed tuple with at most six factors; unrestricted original conjecture open.

## Original conjecture

Ma–Vu–Zhang, [*Well-Covered Powers: Cartesian Products and Cayley Graphs*, arXiv:2611.03956v1](https://arxiv.org/abs/2611.03956), Conjecture 5.6: for integers 2<=a_1<=...<=a_t, the Cartesian product H_t of complete graphs K_{a_i} has all positive distance powers well-covered if and only if a_j>=1+sum_{i<j}(a_i-1) for every j>=3.

Published work proves sufficiency for every t, necessity through t=4, and partial converses, including all-binary prefixes with one additional complete factor. The paper explicitly leaves the unrestricted mixed five-factor case open.

## New theorems

- [Five-factor classification](im-results/five-factor-converse-agent8.md): all mixed tuples at t=5. Full-size modular distance-three code and direct missing-fiber obstruction (the latter valid for arbitrary t and any failed index).
- [Arbitrary-tail fourth-inequality necessity](im-results/fourth-inequality-arbitrary-tail-agent8.md): if the last violated inequality is at j=4, then H_t^(t-3) is not well-covered for every t>=4. Explicit second modular tag gives distance four, then the degree bound licenses all further lifts.
- [Six-factor classification](im-results/six-factor-converse-agent8.md): all mixed tuples at t=6. Weighted modular tags and a modulus-interval case analysis yield a full-size distance-three code for every five-prefix tuple and large final alphabet, apart from the two small binary cases already covered by source Theorem 5.13.
- [Uniform prime-power prefix obstruction](im-results/uniform-prime-power-prefix-agent8.md): for any prime power p, m>=3 and Q>=p, (K_p)^□m □ K_Q does not have WCP. Generalizes the source binary theorem via projective-line syndrome coverage and affine-line pigeonhole arguments.

**Verification:** independent mathematical reviews and comprehensive novelty assessment pending. Partial resolution only, no verified original-solution count increment. Next target: arbitrary later violations j>=5, including cases where full-size codes cannot exist.
