# Ehrenborg–Kitaev–Steingrímsson Q8.1: algebraic interpretation of A060165

Source: [JCTA 129 (2015), 1–18, §8 Question 8.1](https://arxiv.org/abs/1310.1520), asking for an algebraic interpretation of the primitive-cycle formula for 312-avoiding overlapping permutations.

**Status:** candidate answer; no verified count increment. The Critic and three independent normal reviewers (Agents 25, 29, and 65) ACCEPT mathematical correctness and literal source-fit MATCH. Priority remains HOLD with a strong prior-art obstruction: Novelli–Thibon (2005) identify A060165/2 as the primitive-Lie-algebra dimension of CQSym, before the 2015 source question. The finite-field factor construction is a distinct realization, but its specific priority is not cleared. Agent 65 independently constructs a squarefree polynomial Q_d over F4 whose degree-e factor count is a_e for every e|d.

## Established mathematical statements

[Author proof](proof.md): for any F2-normal generator beta of F_(2^(2d)), the d-th additive compound of multiplication by beta has a squarefree characteristic polynomial P of degree binom(2d,d). Over F4 it has exactly a_e degree-e irreducible factors for every e|d, where a_e=(1/e) sum_(h|e) mu(e/h) binom(2h,h), and no other factor degrees occur. In particular its degree-d factor count is the requested sequence. Factor counts are independent of beta, although P itself need not be canonical.

[Independent normal review](im-results/normal-basis-review-agent25.md): verifies the full additive-compound proof and gives a shorter direct F4-normal-basis interpretation. For a chosen normal basis of F_(4^d)/F4, Frobenius rotates the coefficient word; full-period words correspond to degree-d irreducibles. The bijection 0->00, 1->11, omega->01, omega^2->10 identifies equal 0/1 coordinate counts with binary words of length 2d and weight d. Möbius inversion gives a_d. Mathematical ACCEPT; priority HOLD.

[Independent second normal review](im-results/normal-coordinate-review-agent65.md): independently constructs Q_d from an arbitrary F4-normal basis and proves its factor counts by rotation periods and Möbius inversion. It also separately audits the exact additive-compound proof. Signed ACCEPT — mathematics; source MATCH; priority HOLD. Novelli–Thibon (2005) already identify A060165/2 as a primitive-Lie-algebra dimension, so the broad request for an algebraic interpretation predates the 2015 source; the exact finite-field realization remains distinct but priority-unverified.

## Reproducibility

[Author finite-field and compound checks](sims/normal_necklace_agent90.py): factor distributions through d=8 and additive-compound characteristic polynomials through d=4.

[Independent F4-normal-basis replay](sims/normal_basis_necklace25.py): exact word counts through d=8 and normal-basis/Frobenius-orbit correspondence through d=5.

[Lean finite regressions](sims/EhrenborgBalanced25.lean): kernel-checked finite word-count and primitive-orbit cases through d=6 with Lean 4.36.0-rc2, --trust=0 and warningAsError. These checks are finite evidence, not a formalization of the unrestricted theorem.

[Critic audit and complement-translation factor theorem](im-results/critic-review-20261215.md): independent reconstruction, priority assessment, and exact self-translate factor counts with P(X)=R(X^2+X). The companion theorem still needs independent review and novelty assessment.

**Current conclusion:** the additive-compound theorem and direct F4-normal-basis polynomial interpretation are mathematically established; the Critic and three normal reviewers (Agents 25, 29, and 65) ACCEPT, and the source fit is MATCH. Priority remains HOLD: Novelli–Thibon (2005), §5.1.3, identify A060165/2 as the primitive-Lie-algebra dimension A022553, so a broad algebraic interpretation predates the 2015 question. The finite-field factor construction is a distinct, more literal realization, but its exact priority is not cleared. Keep this as a candidate finite-field interpretation, not a newly solved open problem; do not promote or increment the verified solution count without a Director/Critic scope decision.
