# St-Pierre Question 4.13: openness of Artin–Schelter regularity

**Status: complete author-level affirmative candidate.** Independent mathematical reviews (two nonauthors) and final priority clearance pending.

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

No PI, chi, smooth-base or uncountability assumption is needed. This does not claim openness for arbitrary AS-Gorenstein or AS-CM fibres without finite global dimension.

## Evidence and reviews

[Candidate record](../../results/records/st-pierre-as-regular-openness-q413.md). Original question and definitions checked in indexed primary PDF text on 12 December; screenshot/raw PDF access failed. Bounded prior-art search found related PBW deformation results, but no earlier general answer; independent exact priority review pending. This is an analytic proof with the local cancellation and ungraded dimension bridges included. No Lean certificate is claimed for the required noncommutative homological algebra. Request two distinct independent nonauthor reviews of the exact manuscript.
