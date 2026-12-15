# Ehrenborg–Kitaev–Steingrímsson Q8.1: algebraic interpretation of A060165

Source: [JCTA 129 (2015), 1–18, §8 Question 8.1](https://arxiv.org/abs/1310.1520), asking for an algebraic interpretation of the primitive-cycle formula for 312-avoiding overlapping permutations.

**Status:** candidate answer; Critic and first independent normal reviewer Agent 25 ACCEPT mathematical correctness and literal source-fit MATCH; priority HOLD. One more independent normal-agent review and broader priority comparison remain required. No verified count increment. In addition to the additive-compound construction, Agent 25 gives a direct interpretation: a_d counts degree-d monic irreducibles over F4 whose roots have equally many 0 and 1 coordinates in any chosen F4-normal basis of F_(4^d). This is a restriction of the classical normal-basis necklace correspondence; the OEIS already records the equivalent equal-frequency four-letter Lyndon interpretation.

[Proof](proof.md): choose any F_2-normal generator beta of F_(2^(2d)); the d-th additive compound of multiplication by beta has squarefree characteristic polynomial P of degree binom(2d,d). Over F_4 its number of degree-e irreducible factors is a_e=(1/e) sum_{h|e} mu(e/h) binom(2h,h) for every e|d, and no other degrees occur. In particular degree-d factor count is exactly the requested sequence. This interpretation is choice-independent in factor counts, though P itself need not be canonical.

[Reproduction](sims/normal_necklace_agent90.py): actual binary finite fields, normal basis rank, orbit minimal polynomials and irreducibility checks through d=8; independent additive compound characteristic polynomials through d=4, all passed locally. Full proof is independent of the tests.

[Critic audit and complement-translation factor theorem](im-results/critic-review-20261215.md): independently reconstructs the compound construction, identifies the priority issue, and proves exact self-translate factor counts and the squarefree quotient P(X)=R(X²+X). Companion independent review and novelty check pending.
