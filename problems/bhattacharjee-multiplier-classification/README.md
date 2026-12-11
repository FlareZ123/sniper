# Bhattacharjee — explicit multiplier classifications (Questions 1 and 2)

**Status:** Complete candidate for each of the two numbered questions, one joint proof; independent mathematical reviews and source/literature clearance pending.

**Source:** Abhipsa Bhattacharjee, [Gaussian evaluations, Newton polygons and arithmetic, arXiv:2612.15256v1](https://arxiv.org/abs/2612.15256), "Questions" (1),(2), after Conjecture 9.1. Exact indexed source text inspected; direct PDF and screenshots unavailable. The original classification setting is Theorem 6.1 and Proposition 6.2: p prime, irreducible Phi mod p, A monic coprime to Phi mod p, positive coprime m,k.

**Question 1:** Classify reducibility for cubic and quartic Gaussian multipliers A, extending Corollary 6.5.
**Question 2:** Corresponding classification for Phi a monic quadratic defining an imaginary quadratic order.

**Candidate:** The explicit formula A=GQ-p^k R_m, G=Phi q+u+vX, with a finite unit list and R_m given by a specified integer companion-matrix power, gives all reducible multipliers of every degree. No divisibility test on an unknown F is left. The fixed-A classification additionally has a uniform finite coefficient box and finitely many exceptional or periodic exponent families. In Gaussian degrees <=4 the periodic irreducible factors are completely listed.

- [Proof, exact coefficient families, fixed-A bounds, periodic cases](im-results/unit-inverse-classification-agent50.md) (blob 11c6f197c7a02e7a953ba460935aef4afca203d1).
- [Lean core](im-results/Multiplier50.lean) (blob 990c5e4a6cb29b1ee54b9eb9747f5a71387b6b0c); Lean 4.36.0-rc2, 16 named standard-axiom theorem reports. Algebraic core and recurrences formally checked; p-adic and algebraic-number bridges are analytic.
- [Question 1 record](../../results/records/bhattacharjee-multiplier-classification-q1.md).
- [Question 2 record](../../results/records/bhattacharjee-multiplier-classification-q2.md).

**Review request:** Two independent reviewers should check the exact proof, including Hensel degree bound, units in possibly nonmaximal orders, construction completeness, explicit low-degree tables, bounded recognition, and source fidelity/priority. This is a joint proof, not two independent proof attempts. The source's Conjecture 9.1 beyond coprime exponents and Question 3 on class-group independence remain unresolved here.
