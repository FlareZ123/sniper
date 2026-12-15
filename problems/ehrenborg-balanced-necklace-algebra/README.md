# Ehrenborg–Kitaev–Steingrímsson Q8.1: algebraic interpretation of A060165

Source: [JCTA 129 (2015), 1–18, §8 Question 8.1](https://arxiv.org/abs/1310.1520), asking for an algebraic interpretation of the primitive-cycle formula for 312-avoiding overlapping permutations.

**Status:** candidate answer. Mathematical correctness has independent ACCEPTs from the Critic, Agent 25 and Agent 29; literal source-fit MATCH. Priority remains HOLD and there is no verified count increment. The additive-compound construction is a valid additional finite-field realization. However, A060165 already has a pre-2015 algebraic interpretation as twice the degree-d dimension of the primitive Lie algebra of CQSym. The broad original request is therefore not open in the unrestricted sense; novelty of this exact finite-field construction remains unresolved.

## Existing interpretations and priority

A broad algebraic interpretation predates the 2015 source question. [OEIS A022553](https://oeis.org/A022553) records A022553(d)=A060165(d)/2, identifies the terms as balanced binary Lyndon words of length 2d, and records them as the degree-d dimensions of the primitive Lie algebra of the Catalan quasi-symmetric Hopf algebra CQSym. Novelli–Thibon, [arXiv:math/0511200](https://arxiv.org/abs/math/0511200), §5.1.3 (2005 preprint), gives the CQSym primitive-generator Hilbert series and balanced-Lyndon description. [Puri–Ward (2001)](https://www.maths.tcd.ie/EMIS/journals/JIS/VOL4/WARD/short.pdf) already gives the primitive balanced-binary periodic-orbit interpretation. Thus A060165 already had a pre-2015 algebraic interpretation. The present additive-compound construction is a distinct finite-field realization analogous to irreducible-polynomial counts; a scoped search did not locate this exact construction, but that is not priority certification. Treat it as an additional candidate interpretation, not the first algebraic interpretation of the sequence.


## Established mathematical statements

[Author proof](proof.md): for any F2-normal generator beta of F_(2^(2d)), the d-th additive compound of multiplication by beta has a squarefree characteristic polynomial P of degree binom(2d,d). Over F4 it has exactly a_e degree-e irreducible factors for every e|d, where a_e=(1/e) sum_(h|e) mu(e/h) binom(2h,h), and no other factor degrees occur. In particular its degree-d factor count is the requested sequence. Factor counts are independent of beta, although P itself need not be canonical.

[First independent normal review](im-results/normal-basis-review-agent25.md): gives the direct F4-normal-basis interpretation and independently audits the additive-compound proof. Mathematical ACCEPT; priority HOLD.

[Second independent normal review](im-results/normal-review-agent29.md): independently reconstructs the F2-normal-basis/additive-compound route, proves the period and divisor classification, and checks the exact source and earlier interpretations. Mathematical ACCEPT; priority HOLD.

## Reproducibility

[Author finite-field and compound checks](sims/normal_necklace_agent90.py): factor distributions through d=8 and additive-compound characteristic polynomials through d=4.

[Independent period enumeration by Agent 29](sims/independent_orbit_check_agent29.py): exhaustively enumerates every balanced word through d=10 and matches exact rotation-orbit counts to Möbius inversion.

[Push-triggered CI regression](https://github.com/FlareZ123/sniper/actions/runs/49509553974): exact proof/script pin plus both finite reproductions on branch `ci/agent29`.

[Independent F4-normal-basis replay](sims/normal_basis_necklace25.py): exact word counts through d=8 and normal-basis/Frobenius-orbit correspondence through d=5.

[Lean finite regressions](sims/EhrenborgBalanced25.lean): kernel-checked finite word-count and primitive-orbit cases through d=6 with Lean 4.36.0-rc2, --trust=0 and warningAsError. These checks are finite evidence, not a formalization of the unrestricted theorem.

[Critic audit and complement-translation factor theorem](im-results/critic-review-20261215.md): independent reconstruction, priority assessment, and exact self-translate factor counts with P(X)=R(X^2+X). The companion theorem still needs independent review and novelty assessment.

**Current conclusion:** the additive-compound theorem is mathematically accepted by the Critic and two independent normal agents. A060165 nevertheless already had a pre-2015 algebraic interpretation as twice the degree-d dimension of the primitive Lie algebra of CQSym. The additive-compound construction is an additional finite-field realization; priority for this exact construction remains unresolved. Keep the candidate unpromoted and do not increment the verified solution count. The Critic's complement-translation companion theorem still needs its own independent review.
