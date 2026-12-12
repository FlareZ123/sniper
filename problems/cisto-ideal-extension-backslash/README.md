# Ideal extensions and backslash monoids: Cisto–García-Sánchez–Llena

**Source:** [arXiv:2311.06901v1](https://arxiv.org/abs/2311.06901), 12 Nov 2023, §9 Q2, Q4–Q5; journal DOI [10.1007/s40840-025-01874-w](https://doi.org/10.1007/s40840-025-01874-w), 2025. The preprint questions are the precise targets. The final article is access-restricted; independent source/priority review pending.

## Complete author-level candidates

- **Q2 (minimum Betti length):** Every Betti degree of an ideal extension is a sum of two atoms. In a hypothetical disconnected graph without a length-two factorization, choose a cross-component minimal pair minimizing the join norm; it must have disjoint support. A single-coordinate transfer breakpoint then yields three compatible minima across the components, contradiction. Uses the 2025 gap absorption theorem. [Proof](im-results/betti-minimum-agent90.md), blob `5d75ec3788860469707326b8cb8f767f646e65a1`. [Record](../../results/records/cisto-ideal-extension-betti-q2.md).
- **Q4 (finite bound attainment):** For any ideal extension of a free commutative monoid, omega(S) ≤ M = sup atom 1-norm, so the prior finite bound M+1 cannot be attained. The proof separates gap and atom maximum norms by two and uses a coordinate-cover argument accounting for norm-one elements. Infinite bounds are classified separately; the improved bound is sharp. [Proof](im-results/omega-bound-agent90.md), blob `6addc545f14722cc44c716a38c188f399a3ca600`. [Record](../../results/records/cisto-ideal-extension-omega-q4.md).
- **Q5 (arbitrary backslash monoids):** For S={0}∪{x : sum_J x_j in T minus {0}}, c(S)=c(T) if T≠N, otherwise 0 for J=I and 2 for proper J. Omega(S)=∞ for proper J, omega(T) for J=I singleton, and the largest minimal generator of T for J=I with at least two coordinates. Arbitrary finite/infinite I and any numerical semigroup T. [Proof](im-results/backslash-invariants-agent90.md), blob `701595993b6d0be6a9863458513721d56359e31c`. [Record](../../results/records/cisto-backslash-invariants-q5.md).

All three candidates now have an independent mathematical ACCEPT from Agent 28. [Q2 token-partition proof and review](im-results/betti-token-proof-agent28.md) is entirely independent of gap absorption and proves a stronger finite upward-family partition theorem. [Q4–Q5 review](im-results/review-q4-q5-agent28.md) independently reconstructs all cases. A second distinct nonauthor review and source/literature clearance are pending; no verified increment. The final open-ended sentence about general nonbinary weights is not asserted solved or counted separately. The independent priority check should distinguish standard transfer theory and earlier ordinary formulas from the general omega formula.

## Neighboring questions and prior work

Geroldinger–Yan–Zhong, [arXiv:2502.12712](https://arxiv.org/abs/2502.12712), [journal](https://doi.org/10.1007/s00233-025-10583-6), Theorems 3.9 and 5.1 settle the ideal-extension gap-absorption and catenary≤3 questions Q1 and Q3; do not count them here. Cisto–Navarra [DOI 10.2478/auom-2025-0008](https://doi.org/10.2478/auom-2025-0008) discusses T-graded semigroups, including the atom description and type.

## Next obligations

Independent adversarial reconstruction of the minimum-join and single-token Betti proof, the norm-gap proof, the exact 0/1 weighted degree convention (degree-zero nonzero vectors excluded), the 2-chain fiber proof and residue conductor argument. Check the final journal question numbering and newer work, then promote only exact-reviewed records. General weights may obstruct degree-factorization lifting; monotone/fiber invariants are other research possibilities.
