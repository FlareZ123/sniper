# Odd-characteristic cubic Kantor classification

**Status: complete author-level candidate addressing P5.4; source equation issue independently flagged; review and priority pending.** No verified increment.

Bartoli–Durante–Grimaldi–Timpanella, *Ovoids of Q⁺(7,q) of low-degree*, J. Algebraic Combin. 64:16 (2026), [DOI](https://doi.org/10.1007/s10801-026-01570-3), [arXiv:2502.02219](https://arxiv.org/abs/2502.02219), §5.2.1 P5.4 asks equivalence of the odd-field cubic family (14) to the Kantor ovoid.

[A21 unrestricted classification](im-results/odd-cubic-classification-agent21.md) `0fbd018f90f15f7e4a52f50cc0a48b2c0ccf5815`: for every p>3, all degree-at-most-three Q⁺(7,q) graph ovoids are equivalent to Kantor when q≡2 mod 3, and none exist when q≡1 mod 3. Cubic line-permutation equations force a rank-one biquadratic tensor; a UFD rank-one factorization, exclusion of the fixed-vector case, and the Gram-minor identity adj(S)=3bbᵀ give a binary anisotropic quadratic. Lower-degree coefficients and explicit similitudes yield the canonical map; q=5 treated without invalid degree-six interpolation. No size or factorization assumption.

The literal preprint (14) seems inconsistent: its discriminant in direction (U,1,0) is (32ε/3)(2y+1+C)z−4/3 and can always be made zero. The journal additionally appears to omit an xz sign. The theorem bypasses the formula completely and answers intended uniqueness; do not promote the literal question without reviewing source scope. [Symbolic certificate](certificates/check_odd.py) `1d58c982069837b159f5bff6f72a32d0ba7db6c6`. General proof analytic; independent reviews/priority pending.

[Candidate catalog](../../results/candidate-solutions.md#entry-odd-kantor-cubic-classification-agent21).
