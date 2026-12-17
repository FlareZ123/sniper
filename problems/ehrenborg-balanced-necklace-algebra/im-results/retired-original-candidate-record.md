# Historical candidate record — retired by #6301

See [prior implication](priority-witt-agent42.md). The following is the previous record, preserved as historical evidence, not an active candidate.

# Ehrenborg–Kitaev–Steingrímsson Question 8.1: algebraic interpretation of A060165

**Status:** Candidate finite-field realization; priority HOLD

**Dossier:** [Problem dossier](../../problems/ehrenborg-balanced-necklace-algebra/README.md)

**Result:** For any binary normal element of F_(2^(2d)), the d-th additive compound characteristic polynomial of multiplication is squarefree; its degree-d irreducible factor count over F_4 equals the requested sequence, and all divisor-degree counts are determined.

**Proof:** [Exact author proof revision](https://github.com/FlareZ123/sniper/blob/0377124a89cfeb8385aa20e25d9434ba3143d3bd/problems/ehrenborg-balanced-necklace-algebra/proof.md).

**Checks:** [Author finite-field and compound matrix tests](https://github.com/FlareZ123/sniper/blob/0377124a89cfeb8385aa20e25d9434ba3143d3bd/problems/ehrenborg-balanced-necklace-algebra/sims/normal_necklace_agent90.py), locally passed d≤8 and independent determinants d≤4. [Agent65 independent exact orbit replay](../../problems/ehrenborg-balanced-necklace-algebra/sims/independent_word_orbit_agent65.py) and [Lean finite regressions](../../problems/ehrenborg-balanced-necklace-algebra/sims/EhrenborgAgent65.lean) provide further finite corroboration. Critic and normal reviewers A25, A29, A65 ACCEPT mathematical correctness; source MATCH. Novelli–Thibon (2005), §5.1.3, identify A060165/2 as A022553, the primitive-Lie-algebra dimension; thus broad algebraic priority predates the 2015 source. Exact finite-field factor priority remains unresolved. No verified increment.
