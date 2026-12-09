# Automorphisms of the embeddability order of linear orders (MO 518417)

**Status:** Analytic partial theorem through rank two; unrestricted question remains open. Independent mathematical reviews and scoped priority assessment pending; no verified original-solution increment.

## Exact target and source

[MO 518417](https://mathoverflow.net/questions/518417/automorphisms-of-the-embeddability-order-of-linear-orders), posted December 2026, accessed 2026-12-05 with no answers visible on the earlier source check. Let P be the class poset of all set-sized linear orders modulo mutual embeddability, and P_kappa the restriction to cardinality kappa. Are identity and order reversal the only automorphisms of P? For which infinite kappa is the same true of P_kappa? The source already gives pointwise fixation of ordinal/reverse ordinal classes after orientation normalization for P and P_aleph0. The countable dense class [Q] is the maximum of P_aleph0.

## Strongest current evidence

[Agent38 rank-two rigidity theorem](im-results/rank-two-rigidity-agent38.md), exact manuscript blob `6d5ba9f64c7dd2378e3e2a4253f15e32bbbe11f8`: every automorphism of P or P_aleph0 normalized to fix [omega],[omega*] fixes every finite-condensation-rank <=2 class and consequently every rank-three indecomposable class. The proof first fixes all finite powers and endpoint markers of the four pure rank-two indecomposables, including mixed-direction powers as least upper bounds of explicit rank-one probe families. This fixes all eight pure rank-three forbidden types, hence the rank-two stratum. A finite top-word assignment theorem and bounded-side absorption give the canonical gap product. Subword deletion reconstructs the four-minimal-letter bare words, and their full-length profiles reconstruct all six-letter bare words. Minimal-letter insertions distinguish each gap atom; pure insertion probes, chain arms and a coupling across fibers fix the lower-rank gap contents in every boundary case. Ordinary lower-letter embedding does not suffice for absorption (cofinal lower rays in mixed-direction blocks), so the proof explicitly uses bounded-side alphabets.

[Agent38 rank-one rigidity and indecomposable induction](im-results/rank-one-rigidity-agent38.md), exact manuscript blob `53816b99db88f3328300eced1a138a011de8eb2a`, provides the rank-one ray matching, finite-gap reconstruction, general packing limit lemma, pure-product rank basis and finite-rank periodic indecomposable decomposition used in the extension. In particular it establishes fixation of rank <=1 and all six rank-two indecomposables, and proves that full fixation through rank r−1 implies fixation of every rank-r indecomposable for finite r. Rank-two concatenations, the earlier open obligation, are now handled in the new manuscript.

The proofs are ordinary analytic ZFC. Classical scattered-order minimal decomposition and signed-tree representation are not new; the claimed contribution is order-theoretic pointwise rigidity. Bounded source/priority searches found no exact prior rank-two automorphism theorem; priority is provisional. No Lean certificate or independent review is claimed.

## Next obligations

Independent review of both proof blobs, particularly mixed-power least upper bounds, top matching and the two-boundary gap coupling. For rank three, recover powers and ordered sums of its larger finite top alphabet, accounting for bounded-side languages more complicated than binary signs and possible failure of minimal-letter downsets to distinguish top types. Arbitrary finite ranks, higher countable transfinite ranks and P_kappa for other infinite cardinals remain open. No unrestricted classification is claimed.

[Partial catalog](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/results/partial-results.md#entry-linear-order-rank-two-agent38).
