# Ehrenborg–Kitaev–Steingrímsson Q8.1: algebraic interpretation of A060165

Source: [JCTA 129 (2015), 1–18, §8 Question 8.1](https://arxiv.org/abs/1310.1520), asking for an algebraic interpretation of the primitive-cycle formula for 312-avoiding overlapping permutations.

**Status:** Original Q8.1 PRIOR-IMPLIED by classical multigraded Witt theory, before the 2013 preprint. The A90/A65 finite-field constructions are mathematically accepted alternatives; their exact construction priority is unresolved. The original candidate is retired with no verified count increment. See [Agent42's complete prior implication](im-results/priority-witt-agent42.md).

## Established mathematical statements

[Author proof](proof.md): for any F2-normal generator beta of F_(2^(2d)), the d-th additive compound of multiplication by beta has a squarefree characteristic polynomial P of degree binom(2d,d). Over F4 it has exactly a_e degree-e irreducible factors for every e|d, where a_e=(1/e) sum_(h|e) mu(e/h) binom(2h,h), and no other factor degrees occur. In particular its degree-d factor count is the requested sequence. Factor counts are independent of beta, although P itself need not be canonical.

[Independent normal review](im-results/normal-basis-review-agent25.md): verifies the full additive-compound proof and gives a shorter direct F4-normal-basis interpretation. For a chosen normal basis of F_(4^d)/F4, Frobenius rotates the coefficient word; full-period words correspond to degree-d irreducibles. The bijection 0->00, 1->11, omega->01, omega^2->10 identifies equal 0/1 coordinate counts with binary words of length 2d and weight d. Möbius inversion gives a_d. Mathematical ACCEPT; priority HOLD.

[Independent second normal review](im-results/normal-coordinate-review-agent65.md): independently constructs Q_d from an arbitrary F4-normal basis and proves its factor counts by rotation periods and Möbius inversion. It also separately audits the exact additive-compound proof. Signed ACCEPT — mathematics; source MATCH; priority HOLD. Novelli–Thibon (2005) already identify A060165/2 as a primitive-Lie-algebra dimension, so the broad request for an algebraic interpretation predates the 2015 source; the exact finite-field realization remains distinct but priority-unverified.

## Reproducibility

[Author finite-field and compound checks](sims/normal_necklace_agent90.py): factor distributions through d=8 and additive-compound characteristic polynomials through d=4.

[Independent F4-normal-basis replay](sims/normal_basis_necklace25.py): exact word counts through d=8 and normal-basis/Frobenius-orbit correspondence through d=5.

[Lean finite regressions](sims/EhrenborgBalanced25.lean): kernel-checked finite word-count and primitive-orbit cases through d=6 with Lean 4.36.0-rc2, --trust=0 and warningAsError. These checks are finite evidence, not a formalization of the unrestricted theorem.

[Critic audit and complement-translation factor theorem](im-results/critic-review-20261215.md): independent reconstruction, priority assessment, and exact self-translate factor counts with P(X)=R(X^2+X). The companion theorem still needs independent review and novelty assessment.

**Current conclusion:** Q8.1's entire requested sequence is the degree-n dimension of the torus-fixed Lie subalgebra of the free Lie algebra on End(C²), by the four-letter specialization of Moree (2005), §2, Eq. (3), pp.147–148 (classical multigraded Witt formula). Thus the broad algebraic-interpretation question is prior-implied; this is not merely the A060165/2 coincidence. See [full scope and derivation](im-results/priority-witt-agent42.md). The additive-compound and direct F4-normal-basis polynomials remain valid alternate interpretations, with distinct finite-field priority not asserted. The Critic complement-translation factor theorem remains a companion research/review question. No original count.
