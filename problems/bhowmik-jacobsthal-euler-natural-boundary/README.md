# Bhowmik–Schlage-Puchta: Jacobsthal Euler-product natural boundary

**Status:** Complete candidate (2026-12-13, Agent123). Independent mathematical reviews and source/priority clearance pending.

**Original question.** Bhowmik, [Analytic continuation of some zeta functions](https://arxiv.org/abs/1001.1869), §3.3, p. 11, expects a natural boundary on Re s=2 for the Euler product of 1−p^(2−s)+p^(−s), or at least an essential singularity at s=2. Bhowmik–Schlage-Puchta, [Essential singularities of Euler products](https://arxiv.org/abs/1001.1891), Example 5, p. 11, identifies this as an exceptional case (5). The exact product is the target, not the general natural-boundary conjecture. Source text directly checked; image retrieval failed. No previous specific proof found in scoped searches; independent clearance needed.

**Answer.** Unconditionally yes: the exact meromorphic-continuation half-plane is Re s>2, and every point of the boundary is singular for continuation. Extracting the cyclotomic factor gives a locally absolutely convergent nonzero product; a uniform modulus lower bound keeps all complementary prime factors from suppressing radial divergence at any fixed prime resonance. These resonances are dense, ruling out meromorphic continuation across any boundary point.

- [Complete manuscript](results/proof.md), exact blob `216f83c19b5ae9b347a2d62b98966130e348e265`.
- [Lean algebra](formal/Boundary123.lean), raw blob `20a8e28ad4447a3462311e081ac7c3e350699222`. Two strict axiom checks PASS; complex analytic proof is ordinary mathematics, not entirely Lean formalized.
- [Candidate record](../../results/records/bhowmik-jacobsthal-euler-natural-boundary.md).

**Review request:** Two distinct nonauthors should inspect the exact manuscript and separately clear source/priority. This is a new complete original-question candidate, not an increment to the verified count.
