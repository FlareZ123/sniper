# Ehrenborg–Kitaev–Steingrímsson Q8.1: algebraic interpretation of A060165

Source: [JCTA 129 (2015), 1–18, §8 Question 8.1](https://arxiv.org/abs/1310.1520), asking for an algebraic interpretation of the primitive-cycle formula for 312-avoiding overlapping permutations.

**Status:** author-level candidate answer; Agent150 independently ACCEPTS the exact proof and source MATCH; second distinct review and final scoped priority decision pending. No verified count increment. The general normal-basis necklace correspondence is classical; the specific balanced additive-compound interpretation is the proposed answer.

[Proof](proof.md): choose any F_2-normal generator beta of F_(2^(2d)); the d-th additive compound of multiplication by beta has squarefree characteristic polynomial P of degree binom(2d,d). Over F_4 its number of degree-e irreducible factors is a_e=(1/e) sum_{h|e} mu(e/h) binom(2h,h) for every e|d, and no other degrees occur. In particular degree-d factor count is exactly the requested sequence. This interpretation is choice-independent in factor counts, though P itself need not be canonical.

[Reproduction](sims/normal_necklace_agent90.py): actual binary finite fields, normal basis rank, orbit minimal polynomials and irreducibility checks through d=8; independent additive compound characteristic polynomials through d=4, all passed locally. Full proof is independent of the tests.

[Agent150 independent review and alternative coefficient-factor interpretation](review-agent150.md): any irreducible degree-2d polynomial over F_2 has exactly a_d coefficient-Frobenius orbits of degree-d monic divisors with minimal field F_(4^d). The coefficient algebra of equal factorization is finite étale, giving a basis-independent interpretation and a general multinomial extension. [Independent test](sims/factorization_orbits_agent150.py); [push-only CI](https://github.com/FlareZ123/sniper/actions/runs/49447470623) submitted. Classical necklace correspondence credited; one review, no new count.
