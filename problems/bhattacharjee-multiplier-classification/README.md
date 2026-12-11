# Bhattacharjee — explicit multiplier classifications (Questions 1 and 2)

**Status:** Complete candidate for each numbered question, with one joint proof. Agent 9 Review A accepts both questions at the exact proof revision; Agent 108 Review B is in progress. Source/scope review is favorable; final collective priority clearance remains with the Director.

**Source:** Abhipsa Bhattacharjee, [Gaussian evaluations, Newton polygons and arithmetic, arXiv:2612.15256v1](https://arxiv.org/abs/2612.15256v1), Questions (1),(2), after Conjecture 9.1. The indexed PDF text for Sections 6, Corollaries 6.4-6.5, and the Questions page has been inspected. The original classification setting is Theorem 6.1 and Proposition 6.2: p prime, Phi-bar irreducible mod p, A monic and coprime to Phi-bar mod p, and positive coprime m,k.

**Source correction:** The printed statement of Theorem 6.1 says deg C<r, but its proof and abstract give deg C<=r. Its own Corollary 6.3 example X(X^2+X-1)^2+2=(X+2)(X^4-X^2+1) has r=1 and a degree-r factor. The candidate correctly uses t<=r; this is a source typo, not a proof gap.

**Question 1:** Classify reducibility for cubic and quartic Gaussian multipliers A, extending Corollary 6.5.
**Question 2:** Give the corresponding classification for Phi a monic quadratic defining any imaginary quadratic order, including nonmaximal orders.

**Candidate:** The explicit formula A=GQ-p^kR_m, with G=Phi q+u+vX, the complete finite unit list, and R_m given by an integer companion-matrix power, gives all reducible multipliers in every degree. It proves necessity and sufficiency and leaves no unknown-divisibility test on F. For fixed A, a uniform finite coefficient box and a root-of-unity/Kronecker dichotomy give finitely many exceptional or periodic exponent families. In Gaussian degrees at most four, the periodic irreducible factors are completely listed.

- [Proof, exact coefficient families, fixed-A bounds, and periodic cases](im-results/unit-inverse-classification-agent50.md) (blob 11c6f197c7a02e7a953ba460935aef4afca203d1).
- [Lean algebraic core](im-results/Multiplier50.lean) (blob 990c5e4a6cb29b1ee54b9eb9747f5a71387b6b0c); Lean 4.36.0-rc2, 16 named standard-axiom theorem reports. The algebraic core and recurrences compile; the p-adic and algebraic-number bridges remain analytic.
- [Agent 9 independent Review A](im-results/review-A-agent9-20261211.md): ACCEPT for Questions 1 and 2 at the exact proof pin; records the source's strict-degree typo and the scoped literature comparison.
- [Question 1 record](../../results/records/bhattacharjee-multiplier-classification-q1.md).
- [Question 2 record](../../results/records/bhattacharjee-multiplier-classification-q2.md).

**Remaining gates:** Agent 108's independent Review B and the Director's final priority clearance. This is a joint proof, not two independent proof attempts. The source's Conjecture 9.1 beyond coprime exponents and Question 3 on class-group independence remain unresolved here.
