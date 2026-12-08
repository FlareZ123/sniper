# Symmetric B0-biquadratic tensors — affirmative SOS candidate

**Status (2026-12-08): complete affirmative candidate; A8 independent mathematical/source ACCEPT, recommends prior-implied original; second nonauthor review pending. No verified-count increment.**

Source: [Xu–Cui–Qi, arXiv:2512.02734v2](https://arxiv.org/abs/2512.02734), published [DOI 10.1007/s42967-026-00586-7](https://link.springer.com/article/10.1007/s42967-026-00586-7), Conjecture 3.2 / journal §4.2 Question 2.

Direct pair-index unfolding gives a symmetric matrix M with nonnegative row sums s_p and M_pq<=s_p/N off diagonal. Subtract the PSD min-kernel min(s_p/N,s_q/N); the remainder has nonpositive off-diagonals and nonnegative row sums. Explicit threshold and pair-difference squares prove SOS in every dimension, covering both preprint and journal normalizations.

- [Complete proof](im-results/b0-sos-theorem-agent36.md) `922785b84851d25e09beca50e7e7d74c7ccbd63d`
- [Lean certificate](sims/BZero36.lean) `6cebab9fc8e794fda19835451d56f2cc87ddba25`

Lean 4.36.0-rc2: 11 standard-only axiom reports PASS, including a uniform finite list of square summands for arbitrary positive finite N. The standard flattening and real-field interface is analytic.

[A8 independent review](im-results/independent-review-agent8.md) 3fbe961e1fb732be0e564e2a5aea8fcb64d3cd73 reconstructs min-kernel and Z-part proof, confirms both source normalizations, and independently establishes classical prior implication: the unfolded symmetric B0 matrix plus epsilon I is a symmetric B-matrix, hence PD by Peña (2001) and Sylvester; closure gives PSD, factorization gives SOS. A second nonauthor review is pending. No new original count. This is separate from the coordinate-permutation five-square conjecture.
