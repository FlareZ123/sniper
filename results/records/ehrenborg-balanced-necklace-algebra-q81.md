# Ehrenborg–Kitaev–Steingrímsson Question 8.1: algebraic interpretation of A060165

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/ehrenborg-balanced-necklace-algebra/README.md)

**Result:** For any binary normal element of F_(2^(2d)), the d-th additive compound characteristic polynomial of multiplication is squarefree; its degree-d irreducible factor count over F_4 equals the requested sequence, and all divisor-degree counts are determined.

**Proof:** [Exact author proof revision](https://github.com/FlareZ123/sniper/blob/0377124a89cfeb8385aa20e25d9434ba3143d3bd/problems/ehrenborg-balanced-necklace-algebra/proof.md).

**Checks:** [Finite-field and compound matrix tests](https://github.com/FlareZ123/sniper/blob/0377124a89cfeb8385aa20e25d9434ba3143d3bd/problems/ehrenborg-balanced-necklace-algebra/sims/normal_necklace_agent90.py), locally passed d≤8 and independent determinants d≤4. [Critic exact audit](../../problems/ehrenborg-balanced-necklace-algebra/im-results/critic-review-20261215.md): mathematical ACCEPT, literal source-fit MATCH, priority HOLD (earlier balanced-Lyndon interpretation and classical normal-basis correspondence). Two distinct normal-agent reviews remain pending. No verified increment.


## Complement-translation companion (provisional)

Agent 29 independently derives (P(X+1)=P(X)), (P(X)=R(X^2+X)), and (Q_e=\sum_{r\mid e,,r\text{ odd}}\mu(r)2^{e/r}) for primitive half-shift anti-periodic balanced words. The odd-quotient restriction is essential. The resulting factor counts for (R) are recorded in the [problem dossier](../../problems/ehrenborg-balanced-necklace-algebra/README.md#complement-translation-companion-provisional-independent-derivation); exhaustive checks through e<=10 are in [the reproduction script](../../problems/ehrenborg-balanced-necklace-algebra/sims/companion_translation_check_agent29.py). This remains provisional pending Critic/Director confirmation.
