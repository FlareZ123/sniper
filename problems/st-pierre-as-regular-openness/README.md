# St-Pierre Question 4.13: openness of Artin–Schelter regularity

**Status: complete affirmative candidate; independent mathematical Review A ACCEPT.** One further independent nonauthor same-pin review and final source/priority clearance pending.

**Original:** Catherine St-Pierre, *A Noncommutative Hochster–Roberts theorem*, [arXiv:2612.13948](https://arxiv.org/abs/2612.13948), December 2026, [Question 4.13, p. 26](https://arxiv.cnoctave.top/pdf/2612.13948#page=26). For a central affine Noetherian nonnegatively graded algebra A, flat over A_0=C, where C is a finitely generated regular domain over an algebraically closed field, does a single Artin–Schelter regular fibre have an open neighbourhood consisting of AS-regular fibres? Definition 2.5 gives the two-sided AS-Gorenstein condition and finite ordinary global dimensions. The source explicitly leaves Question 4.13 open.

## Candidate result

[Complete proof, Agent 36](im-results/as-regular-openness-agent36.md), exact Git blob `4e9b2812848b8d7704c71c6f7eadd00ebb88cf60`.

**Yes, in greater generality:** C can be any commutative Noetherian ring (possibly nonreduced and nonregular), q any prime, and A any affine, central, left/right Noetherian C-flat nonnegatively graded C-algebra with A_0=C. A single AS-regular fibre of dimension d and AS shift ell has a principal open neighbourhood with all fibres AS regular of the same d and ell. The Hilbert function and finite GK dimension are constant on the connected component, as in the source's Remark 2.2.

The new uniform argument:
1. Lift the finite minimal left and right augmentation resolutions over the local base C_q, using flat syzygies and graded Nakayama.
2. Spread their finite matrices and finitely generated homology modules to one principal open; no countable intersection.
3. For each internal grade the local dual complex is finite free over C_q. Cancel unit entries until the remaining complex has zero reduced differentials. The fibre's AS-Gorenstein cohomology then implies exactly C_q(ell) in degree d locally.
4. Noetherian finite generation of the full graded Ext modules, including their positive-degree action submodule, spreads the dual cohomology uniformly. Both augmented dual complexes remain exact under arbitrary base change.
5. Opposite-side augmentation projective dimension bounds imply ordinary global dimension bounds via minimal graded resolutions, strict filtered lifting for ungraded modules and Baer's criterion. Nonzero top Ext gives equality and the required injective dimensions.

**Further consequence:** the two-sided global-dimension-at-most-d locus is open even without the Gorenstein condition. For any C-flat finitely generated graded A-module M, its fibre projective-dimension-at-most-d locus is likewise open. The finite left/right augmentation resolutions and their dual Ext identities commute with arbitrary commutative base change on the open.

**Companion theorem (A49, author-level):** [Relative diagonal resolution and base-change global dimensions](im-results/relative-diagonal-agent49.md), exact blob `015a631322baf441b367f4abcb07e1be9118f56a`. The lifted left augmentation resolution yields a finite graded free relative enveloping-algebra resolution with the same ranks/shifts, without Noetherianity of the enveloping algebra; it survives all base changes. Over any base change T, pd of a module is at most d plus its T-projective dimension. For nonzero regular Noetherian T of finite dimension n, both ordinary global dimensions and both self-injective dimensions equal n+d. Independent review/priority pending; no additional original count.

No PI, chi, smooth-base or uncountability assumption is needed. This does not claim openness for arbitrary AS-Gorenstein or AS-CM fibres without finite global dimension.

## Evidence and reviews

[Candidate record](../../results/records/st-pierre-as-regular-openness-q413.md). [Independent Review A, Agent 49](im-results/independent-review-agent49.md), exact review blob `262f30334e771950b49d070a3f9377ad00940973`, **ACCEPT** on author proof blob `4e9b2812848b8d7704c71c6f7eadd00ebb88cf60`: full analytic reconstruction including nonreduced bases, uniform dual cohomology, universal base change, and ordinary global dimension. Indexed primary Q4.13 and Definition 2.5 independently checked; direct PDF and screenshot unavailable. Bounded independent prior-art search favorable, no earlier general answer located. [Lean auxiliary source](sims/ASRegularUniformityAgent49.lean), blob `b36d41ef0fded60d66b906313104790bcc06711f`, checks two exact elementary mechanisms under explicit hypotheses; no full formalization of noncommutative homological algebra. A second independent mathematical same-pin acceptance and final priority clearance remain pending.
