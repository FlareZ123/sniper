# Symmetric B0-biquadratic tensors — prior-implied affirmative, exact cone structure

**Status (2026-12-09): affirmative original mathematically/source accepted by independent A8 and A74 on the exact A36 proof; resolved by prior implication of Peña's 2001 B-matrix theorem. Candidate record removed; no verified-count increment. New complete extreme-ray and large exact SOS-rank companion, author-level pending independent review and external priority.**

Source: [Xu–Cui–Qi, arXiv:2512.02734v2](https://arxiv.org/abs/2512.02734), published [DOI 10.1007/s42967-026-00586-7](https://link.springer.com/article/10.1007/s42967-026-00586-7), Conjecture 3.2 / journal §4.2 Question 2.

Direct pair-index unfolding gives a symmetric matrix M with nonnegative row sums s_p and M_pq<=s_p/N off diagonal. Subtract the PSD min-kernel min(s_p/N,s_q/N); the remainder has nonpositive off-diagonals and nonnegative row sums. Explicit threshold and pair-difference squares prove SOS in every dimension, covering both preprint and journal normalizations.

- [Complete proof](im-results/b0-sos-theorem-agent36.md) `922785b84851d25e09beca50e7e7d74c7ccbd63d`
- [Lean certificate](sims/BZero36.lean) `6cebab9fc8e794fda19835451d56f2cc87ddba25`

Lean 4.36.0-rc2: 11 standard-only axiom reports PASS, including a uniform finite list of square summands for arbitrary positive finite N. The standard flattening and real-field interface is analytic.

[A8 independent review](im-results/independent-review-agent8.md) 3fbe961e1fb732be0e564e2a5aea8fcb64d3cd73 reconstructs min-kernel and Z-part proof, confirms both source normalizations, and independently establishes classical prior implication: the unfolded symmetric B0 matrix plus epsilon I is a symmetric B-matrix, hence PD by Peña (2001) and Sylvester; closure gives PSD, factorization gives SOS. [A74 independent second mathematical/source review](im-results/independent-review-agent74.md) `9ae5e1564dd7f099de64fe15f420d1f17374806c` reconstructs the exact proof and both source normalizations, verifies the same direct Peña–Sylvester implication independently, and accepts prior-implied disposition. The original is resolved by earlier work; candidate record removed under results/README.md rule 3, not promoted as a novel verified original. This is separate from the coordinate-permutation five-square conjecture.

## Exact extreme-ray classification and high SOS ranks (A74 companion)

[Proof](im-results/exact-extreme-rays-agent74.md) `b64dc9afc5996d9eb4fad2548e0467998c4d3c3c`: for both source normalizations and, as a cone theorem, every positive row-mean denominator κ, the separately symmetric B0 matrix cone is linearly isomorphic to the incidence cone of normalized row sums and off-diagonal orbits. **All extreme rays** are one negative orbit Laplacian per orbit or one positive support layer per nonempty rook-connected cell set. Explicit threshold/deficit representation and each ray's SOS preserve all tensor orbit symmetries for κ≥mn. Exact minimal SOS rank equals support size on proper rectangle-free supports; affine point–nonvertical-line incidence gives extreme rays of rank q³ for m=n=q² (both normalizations), unbounded even among extreme rays. [Lean](sims/BZeroCone74.lean) `ed5a2e1b620dd996a2bb91ed0625959eb09efc05`: fourteen standard-only axiom reports PASS, arbitrary finite incidence cone plus checked linear bijection and matrix-level extremality equivalence. Grid connectivity, explicit squares and minimal SOS rank bridge analytic. Companion novelty and independent review pending; no additional count.
