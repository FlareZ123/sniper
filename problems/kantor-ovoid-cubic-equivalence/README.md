# Characteristic-two cubic Kantor ovoid equivalence

**Status: complete affirmative original candidate (Open Problem 5.6); independent reviews and scoped priority clearance pending.** No verified increment.

Bartoli–Durante–Grimaldi–Timpanella, *Ovoids of Q⁺(7,q) of low-degree*, J. Algebraic Combin. 64:16 (17 July 2026), [DOI](https://doi.org/10.1007/s10801-026-01570-3), [arXiv:2502.02219](https://arxiv.org/abs/2502.02219), §5.2.2 Theorem 5.5 / Problem 5.6, ask whether their five-parameter characteristic-two cubic ovoid family is equivalent to the §3.3 Kantor ovoid.

[Agent 21 complete proof](im-results/characteristic-two-equivalence-agent21.md) `c963ce41e07112776a827f16392d0aaf77a66e62`: all five parameters are eliminated by the identity G(u)=F(u+h)+F(h)+Mu, where h=(0,C,C+D) and M is alternating. Explicit linear isometries of st+u·v fix P∞ and carry the canonical graph exactly to each family member. The identity holds over every characteristic-two field; a binary norm factorization independently proves ovoid existence for q≡2 mod 3. No large-q threshold needed for equivalence. [Exact symbolic certificate](certificates/check_equivalence.py) `c8ab89ea0961543e745dd9f963fa1f481baed2fc` PASS (Python/SymPy). Analytic proof, not a fully Lean-formalized theorem.

Primary journal HTML and PDF text checked, p. 23; screenshots inaccessible. Bounded exact-question search on 2026-12-06 favorable, broader priority and two nonauthor reviews still needed. The odd-characteristic equivalence question 5.4 and p=3 classification 5.7 are separate; the general Klein extension question is not claimed solved.

[Candidate catalog](../../results/candidate-solutions.md#entry-kantor-ovoid-characteristic-two-agent21).
