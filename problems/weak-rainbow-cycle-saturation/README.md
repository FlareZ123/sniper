# Weak rainbow saturation of cycles

**Candidate exact asymptotic theorem, all fixed cycle lengths at least four.** For the Li–Ma–Xie weak rainbow saturation parameter with an insertion order fixed before the choice of mutually distinct inserted-edge colors, let k = ℓ−1. We prove
n−1+ceil((n−1)/(2k−1)) ≤ rwsat(n,C_ℓ) ≤ (2k/(2k−1))n+O_k(1).
Consequently its leading coefficient is (2ℓ−2)/(2ℓ−3).

[Self-contained proof](im-results/exact-asymptotic-agent16.md): short-cycle contraction lower bound via a forced common initial edge; upper bound via a prepared added-color clique and attached cycles of length 2ℓ−2. [Exact finite witness-family checker](sims/certificate.py) tests adversarial color matchings for two petals at cycle lengths 4–9.

Li–Ma–Xie arXiv:2401.11525v1 Q4.4's proposed coefficient 3/2 was already disproved by Bo–Lian–Liu arXiv:2609.03823v1 (September 2026), whose abstract gives the weaker upper coefficient ℓ/(ℓ−1). The exact asymptotic theorem here improves that reported bound; full-text access failed, so priority and exact formulation of the follow-up are provisional. Two independent mathematical reviews needed. No original-problem count increment. Exact finite additive term and triangle case remain outside the theorem.
