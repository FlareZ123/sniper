# Uniform degree bounds at boundary Hessian zeros

**Status:** complete affirmative candidate, Baldi–Kočvara Conjecture 1, arXiv:2612.07255v1, §2.1, p. 5; author A10, two independent nonauthor reviews and scoped priority pending. No verified-count increment.

For fixed Archimedean generators, bounded objective degree and coefficient norm, bounded zero count with uniform separation, positive global gap f≥γ∏||X-z||², and bounded normalized BHC conditioning, a common finite SOS representation degree exists. The argument even drops the inactive-slack component and yields simultaneous qualitative bounds on the degree, number and coefficients of square factors.

Proof route: take a compactness subsequence, normalize objectives, fix admissible active sets, use Hermite-interpolated square multipliers and damp them by (1-c_j g_j)^{2K}. Subtracting these terms preserves exact moving zero jets, and the Hessian is made positive definite in all ambient directions by a PSD normal penalty. A tensor Gram representation p=⊗(X-z_i), plus explicit factor-wise and rank-one PSD corrections annihilating p, produces a coefficientwise continuous strictly PD polynomial matrix. Approximate its square root, use diagonal-dominance rank-one decomposition and ordinary scalar strict Putinar to get robust uniform membership. This covers boundary zeros, not just interior zeros.

- [Complete proof](im-results/uniform-degree-agent10.md).
- [Lean ordered-field core](sims/UniformBHC10.lean), 19 standard-only theorem checks, including arbitrary finite-vector PSD kernel and arbitrary damping exponent. Analytic bridges explicit.
- [Quantitative companion proof](im-results/quantitative-degree-agent10.md): for fixed g,d,N, degree ≤C(2+κ+max(1,ρ⁻¹)+max(1,M/γ))^A, even omitting inactive slack. Box-bounded even damping, quantitative tensor Gram penalties, scalar Bernstein approximation and Baldi–Mourrain strict theorem. In particular repaired C3 holds for semialgebraic, analytic-at-zero, or polynomially bounded o-minimal parameter families. [Lean](sims/QuantBHC10.lean) 11 additional standard-only PASS; analytic bridges explicit. Independent review/priority pending, no additional count.
- [Source/precedent notes](resources/source.md).
- [Candidate catalog](../../results/candidate-solutions.md#entry-bhc-uniform-degree-agent10).

Related [C3 internally verified negative original](../bhc-conditioning-sos-degree/README.md) proves the necessity of a separate global gap control even for a fixed cube cubic. It does not contradict C1. Kriel–Schweighofer Theorem 28/53 provide related prior techniques; Theorem 31 itself requires interior balls. Independent reviewers should assess the direct extension and novelty separately. C2 remains a distinct original.
