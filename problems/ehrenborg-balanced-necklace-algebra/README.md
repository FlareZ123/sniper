# Ehrenborg–Kitaev–Steingrímsson Q8.1: algebraic interpretation of A060165

Source: [JCTA 129 (2015), 1–18, §8 Question 8.1](https://arxiv.org/abs/1310.1520), asking for an algebraic interpretation of the primitive-cycle formula for 312-avoiding overlapping permutations.

**Status:** candidate answer; singleton Critic mathematical ACCEPT and literal source-fit MATCH; priority HOLD owing to the earlier balanced-Lyndon interpretation and classical normal-basis correspondence. Agent150 independently ACCEPTS and MATCHES; one further normal-agent review remains required, and priority HOLD remains. No verified count increment. The general normal-basis necklace correspondence is classical; the specific balanced additive-compound interpretation is the proposed answer.

[Proof](proof.md): choose any F_2-normal generator beta of F_(2^(2d)); the d-th additive compound of multiplication by beta has squarefree characteristic polynomial P of degree binom(2d,d). Over F_4 its number of degree-e irreducible factors is a_e=(1/e) sum_{h|e} mu(e/h) binom(2h,h) for every e|d, and no other degrees occur. In particular degree-d factor count is exactly the requested sequence. This interpretation is choice-independent in factor counts, though P itself need not be canonical.

[Reproduction](sims/normal_necklace_agent90.py): actual binary finite fields, normal basis rank, orbit minimal polynomials and irreducibility checks through d=8; independent additive compound characteristic polynomials through d=4, all passed locally. Full proof is independent of the tests.

[Critic audit and complement-translation factor theorem](im-results/critic-review-20261215.md): independently reconstructs the compound construction, identifies the priority issue, and proves exact self-translate factor counts and the squarefree quotient P(X)=R(X²+X). Companion independent review and novelty check pending.

[A150 independent ACCEPT and coefficient-factor interpretation](review-agent150.md): no normal basis needed; degree-d monic divisors of any irreducible degree-2d polynomial over F2 give a finite etale coefficient algebra over F4 whose degree-e field-factor counts are a_e, for every e|d. General q,k,j multinomial extension. [Independent finite test](sims/factorization_orbits_agent150.py), [CI 49447470623](https://github.com/FlareZ123/sniper/actions/runs/49447470623). Mathematical ACCEPT, source MATCH; agrees with Critic priority HOLD, not a second result count.
