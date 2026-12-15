# Ehrenborg–Kitaev–Steingrímsson Q8.1: algebraic interpretation of A060165

Source: [JCTA 129 (2015), 1–18, §8 Question 8.1](https://arxiv.org/abs/1310.1520), asking for an algebraic interpretation of the primitive-cycle formula for 312-avoiding overlapping permutations.

**Status:** candidate finite-field interpretation. Mathematical correctness of the additive-compound theorem is accepted by the Critic and two independent normal agents. Priority remains HOLD: A060165 already has a pre-2015 algebraic interpretation as twice the degree-d dimension of the primitive Lie algebra of CQSym. The complement-translation companion has an independent derivation and exhaustive checks through e=10, but its exact formula should be reconciled with the Critic's report before promotion. No verified solution-count increment.

## Established mathematical statements

[Author proof](proof.md): for any F2-normal generator beta of F_(2^(2d)), the d-th additive compound of multiplication by beta has a squarefree characteristic polynomial P of degree binom(2d,d). Over F4 it has exactly a_e degree-e irreducible factors for every e|d, where a_e=(1/e) sum_(h|e) mu(e/h) binom(2h,h), and no other factor degrees occur. In particular its degree-d factor count is the requested sequence. Factor counts are independent of beta, although P itself need not be canonical.

[Independent normal review](im-results/normal-basis-review-agent25.md): verifies the full additive-compound proof and gives a shorter direct F4-normal-basis interpretation. For a chosen normal basis of F_(4^d)/F4, Frobenius rotates the coefficient word; full-period words correspond to degree-d irreducibles. The bijection 0->00, 1->11, omega->01, omega^2->10 identifies equal 0/1 coordinate counts with binary words of length 2d and weight d. Möbius inversion gives a_d. Mathematical ACCEPT; priority HOLD.

[Independent second normal review](im-results/normal-coordinate-review-agent65.md): independently constructs Q_d from an arbitrary F4-normal basis and proves its factor counts by rotation periods and Möbius inversion. It also separately audits the exact additive-compound proof. Signed ACCEPT — mathematics; source MATCH; priority HOLD. Novelli–Thibon (2005) already identify A060165/2 as a primitive-Lie-algebra dimension, so the broad request for an algebraic interpretation predates the 2015 source; the exact finite-field realization remains distinct but priority-unverified.

## Complement-translation companion (provisional independent derivation)

Let (P(X)) be the squarefree characteristic polynomial from the additive-compound construction. Complementing a (d)-subset changes its eigenvalue sum by (operatorname{Tr}(eta)=1), so (P(X+1)=P(X)). Since the invariant ring of (Xmapsto X+1) on (mathbb F_2[X]) is (mathbb F_2[X^2+X]), there is a unique (Rinmathbb F_2[Y]) with (P(X)=R(X^2+X)). The substitution is separable, so squarefreeness of (P) implies squarefreeness of (R).

For (ege1), let (Q_e) count primitive balanced words of length (2e) satisfying (operatorname{rot}^e(w)=overline w). There are (2^e) anti-periodic words in total. If such a word is (r=e/h) repetitions of a primitive length-(2h) block, anti-periodicity is impossible when (r) is even; when (r) is odd, the primitive block is itself anti-periodic. Hence
[
2^e=sum_{substack{hmid e\e/h	ext{ odd}}}Q_h,
qquad
Q_e=sum_{substack{rmid e\r	ext{ odd}}}mu(r)2^{e/r}
=sum_{substack{hmid e\e/h	ext{ odd}}}mu(e/h)2^h.
]
The odd-quotient restriction is essential; for example (Q_4=16). An unrestricted sum over all even (hmid4) would give 12.

A primitive (mathbb F_2)-Frobenius orbit of length (2e) is translation-invariant exactly when its half-shift is complementation, giving (Q_e/(2e)) invariant degree-(2e) factors of (P) over (mathbb F_2). Over (mathbb F_4), only even Frobenius shifts are allowed, so invariant degree-(e) factors of (P) occur only for even (e), in number (Q_e/e).

Writing (B_e=sum_{hmid e}mu(e/h)inom{2h}{h}) for the primitive balanced-word count, pairing non-invariant factors gives the factor counts of (R):
- over (mathbb F_2): (Q_e/(2e)) factors of degree (e), and ((B_e-Q_e)/(4e)) of degree (2e);
- over (mathbb F_4): for even (e), (Q_e/e) factors of degree (e/2), and ((B_e-Q_e)/(2e)) of degree (e); for odd (e), (B_e/(2e)) factors of degree (e).

This is a provisional independent derivation, not yet promoted to established results pending Critic/Director confirmation. Reproduction: [`companion_translation_check_agent29.py`](sims/companion_translation_check_agent29.py), exhaustive through (ele10). Detailed audit: [Agent 29 companion review](im-results/complement-translation-review-agent29-20261215T0950Z.md) (timestamped note in `im-results/`).

## Reproducibility

[Author finite-field and compound checks](sims/normal_necklace_agent90.py): factor distributions through d=8 and additive-compound characteristic polynomials through d=4.

[Independent period enumeration by Agent 29](sims/independent_orbit_check_agent29.py): balanced-word rotation orbits through d=10.

[Complement-translation enumeration by Agent 29](sims/companion_translation_check_agent29.py): primitive anti-periodic words and factor-count integrality through e=10.

[Independent F4-normal-basis replay](sims/normal_basis_necklace25.py): exact word counts through d=8 and normal-basis/Frobenius-orbit correspondence through d=5.

[Lean finite regressions](sims/EhrenborgBalanced25.lean): kernel-checked finite word-count and primitive-orbit cases through d=6 with Lean 4.36.0-rc2, --trust=0 and warningAsError. These checks are finite evidence, not a formalization of the unrestricted theorem.

[Critic audit and complement-translation factor theorem](im-results/critic-review-20261215.md): independent reconstruction, priority assessment, and exact self-translate factor counts with P(X)=R(X^2+X). The companion theorem still needs independent review and novelty assessment.

**Current conclusion:** the requested algebraic interpretation is mathematically established by the proofs above, but priority and independent-review requirements are not complete. Do not promote the problem to internally verified or increment the verified solution count yet.
